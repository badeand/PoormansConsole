// editor_mac.h — minimal Cocoa window that hosts a VST3 IPlugView.
// Kept free of Max headers so it can be compiled as Objective-C++ on its own.
#pragma once

namespace Steinberg { class IPlugView; }

struct EditorWindow;

// Opens a window and attaches the view. Returns nullptr on failure.
// onClose is called (on the main thread) when the user closes the window;
// after it returns, the EditorWindow is freed automatically and the host
// should release its IPlugView reference.
EditorWindow* editorOpen (Steinberg::IPlugView* view, const char* title,
                          void (*onClose) (void* ctx), void* ctx);

// Host-initiated close: detaches the view and frees the window.
void editorClose (EditorWindow* w);

// Bring an open editor to the front.
void editorFront (EditorWindow* w);
