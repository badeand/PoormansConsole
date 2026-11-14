// editor_mac.mm — Cocoa window for a VST3 plug-in editor. Compiled with ARC.
#import <Cocoa/Cocoa.h>

#include "pluginterfaces/gui/iplugview.h"
#include "editor_mac.h"

#if !__has_feature(objc_arc)
#error "editor_mac.mm must be compiled with -fobjc-arc"
#endif

using namespace Steinberg;

class PlugFrame;
@class V3HEditorDelegate;

struct EditorWindow
{
	NSWindow* __strong window = nil;
	V3HEditorDelegate* __strong delegate = nil;
	IPlugView* view = nullptr; // not owned (host holds the reference)
	PlugFrame* frame = nullptr;
	void (*onClose) (void*) = nullptr;
	void* ctx = nullptr;
	bool closing = false;
	bool resizingFromPlugin = false;
};

//------------------------------------------------------------------------
class PlugFrame : public IPlugFrame
{
public:
	EditorWindow* ew = nullptr;

	tresult PLUGIN_API resizeView (IPlugView* view, ViewRect* r) override
	{
		if (!ew || !ew->window || !r)
			return kResultFalse;
		ew->resizingFromPlugin = true;
		NSRect cur = [ew->window frame];
		NSRect next = [ew->window frameRectForContentRect:NSMakeRect (0, 0, r->getWidth (), r->getHeight ())];
		next.origin.x = cur.origin.x;
		next.origin.y = cur.origin.y + cur.size.height - next.size.height; // keep top-left fixed
		[ew->window setFrame:next display:YES];
		ew->resizingFromPlugin = false;
		view->onSize (r);
		return kResultTrue;
	}

	tresult PLUGIN_API queryInterface (const TUID _iid, void** obj) override
	{
		QUERY_INTERFACE (_iid, obj, FUnknown::iid, IPlugFrame)
		QUERY_INTERFACE (_iid, obj, IPlugFrame::iid, IPlugFrame)
		*obj = nullptr;
		return kNoInterface;
	}
	uint32 PLUGIN_API addRef () override { return 1000; }
	uint32 PLUGIN_API release () override { return 1000; }
};

//------------------------------------------------------------------------
static void detachView (EditorWindow* ew)
{
	if (ew->view)
	{
		ew->view->removed ();
		ew->view->setFrame (nullptr);
		ew->view = nullptr;
	}
	[ew->window setDelegate:nil];
}

static void freeEditor (EditorWindow* ew)
{
	ew->window = nil;
	ew->delegate = nil;
	delete ew->frame;
	delete ew;
}

//------------------------------------------------------------------------
@interface V3HEditorDelegate : NSObject <NSWindowDelegate>
{
@public
	EditorWindow* ew;
}
@end

@implementation V3HEditorDelegate
- (void)windowWillClose:(NSNotification*)note
{
	if (!ew || ew->closing)
		return;
	EditorWindow* e = ew;
	e->closing = true;
	detachView (e);
	if (e->onClose)
		e->onClose (e->ctx); // host drops its pointer + releases the IPlugView
	ew = nullptr;
	dispatch_async (dispatch_get_main_queue (), ^{ freeEditor (e); });
}

- (void)windowDidResize:(NSNotification*)note
{
	if (!ew || ew->closing || ew->resizingFromPlugin || !ew->view)
		return;
	NSRect content = [ew->window contentRectForFrameRect:[ew->window frame]];
	ViewRect r (0, 0, (int32)content.size.width, (int32)content.size.height);
	if (ew->view->checkSizeConstraint (&r) == kResultTrue)
		ew->view->onSize (&r);
}
@end

//------------------------------------------------------------------------
EditorWindow* editorOpen (IPlugView* view, const char* title, void (*onClose) (void*), void* ctx)
{
	if (!view || view->isPlatformTypeSupported (kPlatformTypeNSView) != kResultTrue)
		return nullptr;

	ViewRect r;
	if (view->getSize (&r) != kResultTrue || r.getWidth () <= 0 || r.getHeight () <= 0)
		r = ViewRect (0, 0, 800, 400);

	NSWindowStyleMask style = NSWindowStyleMaskTitled | NSWindowStyleMaskClosable |
	                          NSWindowStyleMaskMiniaturizable;
	if (view->canResize () == kResultTrue)
		style |= NSWindowStyleMaskResizable;

	auto* ew = new EditorWindow;
	ew->view = view;
	ew->onClose = onClose;
	ew->ctx = ctx;
	ew->frame = new PlugFrame;
	ew->frame->ew = ew;

	ew->window = [[NSWindow alloc] initWithContentRect:NSMakeRect (200, 200, r.getWidth (), r.getHeight ())
	                                         styleMask:style
	                                           backing:NSBackingStoreBuffered
	                                             defer:NO];
	[ew->window setReleasedWhenClosed:NO];
	[ew->window setTitle:[NSString stringWithUTF8String:title ? title : "Plug-in"]];

	view->setFrame (ew->frame);
	if (view->attached ((__bridge void*)[ew->window contentView], kPlatformTypeNSView) != kResultTrue)
	{
		view->setFrame (nullptr);
		ew->view = nullptr;
		[ew->window close];
		freeEditor (ew);
		return nullptr;
	}

	ew->delegate = [V3HEditorDelegate new];
	ew->delegate->ew = ew;
	[ew->window setDelegate:ew->delegate];
	[ew->window makeKeyAndOrderFront:nil];
	return ew;
}

void editorClose (EditorWindow* ew)
{
	if (!ew || ew->closing)
		return;
	ew->closing = true;
	if (ew->delegate)
		ew->delegate->ew = nullptr;
	detachView (ew);
	[ew->window close];
	freeEditor (ew);
}

void editorFront (EditorWindow* ew)
{
	if (ew && ew->window)
		[ew->window makeKeyAndOrderFront:nil];
}
