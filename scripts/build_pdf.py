#!/usr/bin/env python3
"""
Builds the user documentation as one PDF:

  dist/PoormansConsole-UserDocumentation.pdf

with, in this order:
  1. README.md                       what PoormansConsole is
  2. docs/manual/README.md           the user manual
  3. docs/devices/README.md          the device catalogue, then each device's page, in the
                                     order the catalogue lists them

The documentation inside wrappers/ (and PoormansConsole/README.md) is for developers and is
left out. Links between included pages jump within the PDF; links to files that aren't
included keep their text and lose the link.

Each Markdown file is converted to HTML with pandoc, the pages are joined into one HTML
document, and headless Chrome prints it to PDF. Run after the catalogue and manual builds:
  python3 scripts/build_pdf.py
Needs pandoc (brew install pandoc) and Google Chrome or Chromium. Set CHROME to the browser's
executable to use another one.
"""
import base64, html, os, re, shutil, struct, subprocess, sys, tempfile
from urllib.parse import unquote, urlsplit
from urllib.request import pathname2url

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
OUT = os.path.join(REPO, "dist", "PoormansConsole-UserDocumentation.pdf")
README = "README.md"
MANUAL = "docs/manual/README.md"
CATALOGUE = "docs/devices/README.md"
TITLE = "PoormansConsole user documentation"
# The frameless logo (light on transparent, for the dark pages): big on the cover, at a quarter
# of the page's width, and small in the top right corner of every page after it.
LOGO = os.path.join(REPO, "docs", "assets", "poormansconsole-logo-bare.svg")
LOGO_URL = "file://" + pathname2url(LOGO)
CORNER_LOGO_W = 32    # mm: the small logo's width


def corner_logo():
    """The logo for the pages' top-right margin box, as a data URI. A margin box shows an
    image at its own size, which CSS can't change, so this copy of the SVG says the size."""
    if not os.path.isfile(LOGO):
        fail("%s doesn't exist" % os.path.relpath(LOGO, REPO))
    with open(LOGO, encoding="utf-8") as f:
        svg = f.read()
    m = re.search(r'viewBox="[\d.\s-]*?([\d.]+)\s+([\d.]+)"', svg)
    w, h = float(m.group(1)), float(m.group(2))
    svg, n = re.subn(r'\swidth="[^"]*"\s+height="[^"]*"',
                     ' width="%gmm" height="%.2fmm"' % (CORNER_LOGO_W, CORNER_LOGO_W * h / w), svg, count=1)
    if not n:
        fail("%s: no width and height to set" % os.path.relpath(LOGO, REPO))
    return "data:image/svg+xml;base64," + base64.b64encode(svg.encode("utf-8")).decode("ascii")
# Pages whose first heading reads differently in the PDF than on their own.
PDF_TITLES = {README: "Features", MANUAL: "How to use PoormansConsole"}
PX_PER_CSS = 2        # the pictures' pixels per Max pixel (build_catalogue.SCALE)
MAX_W = 670           # CSS px: the width of an A4 page inside the margins (178 mm)
MAX_H = 830           # CSS px: most of its height (220 mm), leaving room for a heading

CHROME_CANDIDATES = [
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
    "/Applications/Chromium.app/Contents/MacOS/Chromium",
    "google-chrome", "chromium", "chromium-browser",
]

CSS = """
@page { size: A4; margin: 18mm 16mm; background: #1c1c1e;
        @top-right { content: url("{LOGO}"); vertical-align: middle; } }
@page :first { @top-right { content: none; } }
html { font-family: -apple-system, "Helvetica Neue", Helvetica, Arial, sans-serif;
       font-size: 10pt; line-height: 1.45; color: #e3e3e6;
       background: #1c1c1e; print-color-adjust: exact; -webkit-print-color-adjust: exact; }
body { margin: 0; }
section.doc { break-before: page; }
h1, h2, h3, h4 { line-height: 1.2; break-after: avoid; color: #f5f5f7; }
h1 { font-size: 22pt; margin: 0 0 10pt; }
h2 { font-size: 15pt; margin: 18pt 0 6pt; border-bottom: 1px solid #3a3a3e; padding-bottom: 3pt; }
h3 { font-size: 12pt; margin: 14pt 0 4pt; }
h4 { font-size: 10.5pt; margin: 12pt 0 4pt; }
p, li { orphans: 3; widows: 3; }
a { color: #8ab4f8; text-decoration: none; }
img { max-width: 100%; height: auto; }
p > img:only-child, figure img { display: block; margin: 6pt 0; break-inside: avoid; }
figure { margin: 6pt 0; break-inside: avoid; }
figcaption { display: none; }
img[align="right"] { float: right; margin: 0 0 8pt 12pt; }
code { font-family: Menlo, Monaco, monospace; font-size: 0.88em; background: #2c2c30;
       padding: 0 2px; border-radius: 2px; overflow-wrap: anywhere; }
pre { background: #2c2c30; padding: 6pt 8pt; border-radius: 3px; white-space: pre-wrap;
      break-inside: avoid; }
pre code { background: none; padding: 0; }
table { border-collapse: collapse; margin: 6pt 0 10pt; width: 100%; font-size: 9pt; }
th, td { border: 1px solid #3a3a3e; padding: 3pt 5pt; text-align: left; vertical-align: top; }
th { background: #2a2a2e; }
tr { break-inside: avoid; }
hr { border: none; border-top: 1px solid #3a3a3e; margin: 14pt 0; }
.cover { height: 240mm; display: flex; flex-direction: column; justify-content: center; }
.cover img.logo { width: 52.5mm; margin: 0 0 14pt; }   /* a quarter of the A4 width */
.cover h1 { font-size: 30pt; border: none; }
.cover p { font-size: 12pt; color: #a1a1a6; }
nav.toc ol { padding-left: 18pt; }
nav.toc li { margin: 2pt 0; }
nav.toc > ol > li { margin-top: 8pt; font-weight: 600; }
nav.toc > ol > li li { font-weight: normal; }
"""


def fail(msg):
    sys.exit("build_pdf: " + msg)


def read(rel):
    path = os.path.join(REPO, rel)
    if not os.path.isfile(path):
        fail("%s doesn't exist" % rel)
    with open(path, encoding="utf-8") as f:
        return f.read()


def doc_id(rel):
    """An HTML id for a page: docs/devices/ssl4kg/README.md -> devices-ssl4kg."""
    if rel == README:
        return "readme"
    parts = rel.split("/")[1:-1] if rel.startswith("docs/") else rel.split("/")[:-1]
    return "-".join(parts)


def device_pages():
    """The device pages, in the order docs/devices/README.md links them."""
    pages = []
    for target in re.findall(r"\]\(([^)#\s]+/README\.md)\)", read(CATALOGUE)):
        rel = os.path.normpath(os.path.join(os.path.dirname(CATALOGUE), target))
        if rel.startswith("docs/devices/") and rel not in pages:
            read(rel)  # fails if missing
            pages.append(rel)
    if not pages:
        fail("%s links no device pages" % CATALOGUE)
    return pages


def find_chrome():
    for c in ([os.environ["CHROME"]] if os.environ.get("CHROME") else CHROME_CANDIDATES):
        path = c if os.path.isabs(c) else shutil.which(c)
        if path and os.path.isfile(path):
            return path
    fail("no Chrome or Chromium found; install one or set CHROME to its executable")


def to_html(rel, shift):
    """Converts one Markdown page to an HTML fragment with ids prefixed by its page id."""
    if not shutil.which("pandoc"):
        fail("pandoc not found (brew install pandoc)")
    pid = doc_id(rel)
    cmd = ["pandoc", "--from=gfm", "--to=html5", "--id-prefix=%s-" % pid,
           "--shift-heading-level-by=%d" % shift, "--wrap=none"]
    res = subprocess.run(cmd, input=read(rel), capture_output=True, text=True)
    if res.returncode:
        fail("pandoc failed on %s:\n%s" % (rel, res.stderr))
    out = res.stdout
    if rel in PDF_TITLES:
        out, n = re.subn(r"(<h1\b[^>]*>).*?(</h1>)",
                         lambda m: m.group(1) + html.escape(PDF_TITLES[rel]) + m.group(2),
                         out, count=1, flags=re.S)
        if not n:
            fail("%s has no heading to rename" % rel)
    return out


def png_size(path):
    """(width, height) of a PNG in pixels, or None for other files."""
    with open(path, "rb") as f:
        head = f.read(24)
    if head[:8] != b"\x89PNG\r\n\x1a\n" or head[12:16] != b"IHDR":
        return None
    return struct.unpack(">II", head[16:24])


def print_width(px_w, px_h, width=None):
    """The width in CSS px to print a picture at. The pictures are rendered at PX_PER_CSS
    pixels per Max pixel, so they print at Max's size, or at the width the page asks for,
    shrunk to fit the page."""
    w = width or px_w / PX_PER_CSS
    h = w * px_h / px_w
    return int(w * min(1.0, MAX_W / w, MAX_H / h))


def rewrite(fragment, rel, included):
    """Points images at the files on disk, and links at places in the PDF."""
    base = os.path.dirname(rel)

    def resolve(url):
        parts = urlsplit(url)
        if parts.scheme or parts.netloc or not parts.path:
            return None, parts.fragment
        return os.path.normpath(os.path.join(base, unquote(parts.path))), parts.fragment

    def img(m):
        tag = m.group(0)
        s = re.search(r'\bsrc="([^"]*)"', tag)
        path, _ = resolve(html.unescape(s.group(1))) if s else (None, None)
        if path is None:
            return tag
        full = os.path.join(REPO, path)
        if not os.path.isfile(full):
            fail("%s: image %s doesn't exist" % (rel, path))
        tag = tag.replace(s.group(0), 'src="file://%s"' % pathname2url(full))
        size = png_size(full)
        if size:
            w = re.search(r'\bwidth="(\d+)"', tag)
            tag = re.sub(r'\s(width|height)="[^"]*"', "", tag)
            tag = tag.replace("<img", '<img style="width:%dpx"' % print_width(
                *size, width=int(w.group(1)) if w else None), 1)
        return tag

    def link(m):
        url = html.unescape(m.group(2))
        if url.startswith("#"):
            return m.group(0)  # pandoc has already prefixed in-page links
        path, frag = resolve(url)
        if path is None:
            return m.group(0)  # external link
        if path in included:
            pid = doc_id(path)
            return '<a%shref="#%s"' % (m.group(1), "%s-%s" % (pid, frag) if frag else pid)
        return '<a%sdata-dropped="1"' % m.group(1)

    fragment = re.sub(r"<img\b[^>]*>", img, fragment)
    fragment = re.sub(r'<a\b([^>]*?)\bhref="([^"]*)"', link, fragment)
    # A link to a file outside the PDF keeps its text only.
    return re.sub(r'<a[^>]*\bdata-dropped="1"[^>]*>(.*?)</a>', r"\1", fragment, flags=re.S)


def title_of(rel):
    if rel in PDF_TITLES:
        return PDF_TITLES[rel]
    m = re.search(r"^# (.+)$", read(rel), re.M)
    return m.group(1).strip() if m else rel


def contents(devices):
    def item(rel):
        return '<a href="#%s">%s</a>' % (doc_id(rel), html.escape(title_of(rel)))
    subs = "".join("<li>%s</li>" % item(r) for r in devices)
    return ('<nav class="toc"><h2>Contents</h2><ol>'
            "<li>%s</li><li>%s</li><li>%s<ol>%s</ol></li></ol></nav>"
            % (item(README), item(MANUAL), item(CATALOGUE), subs))


def main():
    devices = device_pages()
    # (page, heading shift): device pages sit one level below the catalogue in the outline
    pages = [(README, 0), (MANUAL, 0), (CATALOGUE, 0)] + [(d, 1) for d in devices]
    included = {p for p, _ in pages}

    # The date the included pages last changed in git, so a rebuild of unchanged docs
    # gives the same cover.
    dated = subprocess.run(["git", "-C", REPO, "log", "-1", "--format=%cs", "--"]
                           + [os.path.dirname(p) or p for p, _ in pages[:2]] + ["docs/devices"],
                           capture_output=True, text=True).stdout.strip()
    body = ['<section class="cover"><img class="logo" src="%s" alt="">'
            '<h1>PoormansConsole</h1><p>User documentation</p>'
            '<p>%s</p>%s</section>'
            % (LOGO_URL, "%s" % dated if dated else "", contents(devices))]
    for rel, shift in pages:
        frag = rewrite(to_html(rel, shift), rel, included)
        body.append('<section class="doc" id="%s">%s</section>' % (doc_id(rel), frag))

    page = ('<!doctype html><html lang="en"><head><meta charset="utf-8"><title>%s</title>'
            "<style>%s</style></head><body>%s</body></html>"
            % (TITLE, CSS.replace("{LOGO}", corner_logo()), "\n".join(body)))
    ids = set(re.findall(r'\bid="([^"]+)"', page))
    broken = sorted({h for h in re.findall(r'href="#([^"]+)"', page) if h not in ids})
    if broken:
        fail("links to places that don't exist in the PDF: %s" % ", ".join(broken))

    chrome = find_chrome()
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        src = os.path.join(tmp, "docs.html")
        with open(src, "w", encoding="utf-8") as f:
            f.write(page)
        res = subprocess.run(
            [chrome, "--headless", "--disable-gpu", "--no-pdf-header-footer",
             "--generate-pdf-document-outline", "--allow-file-access-from-files",
             "--user-data-dir=%s" % os.path.join(tmp, "profile"),
             "--print-to-pdf=%s" % OUT, "file://" + pathname2url(src)],
            capture_output=True, text=True, timeout=180)
    if res.returncode or not os.path.isfile(OUT):
        fail("Chrome failed to print the PDF:\n%s" % res.stderr)
    print("%s: %d documents (README, manual, catalogue and %d device pages)"
          % (os.path.relpath(OUT, REPO), len(pages), len(devices)))


if __name__ == "__main__":
    main()
