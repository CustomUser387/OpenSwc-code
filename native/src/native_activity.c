/*
 * Minimal android_native_app_glue entry point.
 *
 * The recovered MainActivity extends android.app.NativeActivity, which loads
 * libmegacraftpe and looks up ANativeActivity_onCreate. The original library
 * exports it. Until the engine is ported, this shim keeps the lifecycle valid
 * so the APK can actually launch; all callbacks are harmless no-ops.
 */
#include <android/native_activity.h>
#include <stddef.h>

static void on_destroy(ANativeActivity *activity) { (void)activity; }
static void on_start(ANativeActivity *activity) { (void)activity; }
static void on_resume(ANativeActivity *activity) { (void)activity; }
static void on_pause(ANativeActivity *activity) { (void)activity; }
static void on_stop(ANativeActivity *activity) { (void)activity; }
static void on_focus_changed(ANativeActivity *activity, int has_focus) {
    (void)activity; (void)has_focus;
}
static void on_configuration_changed(ANativeActivity *activity) { (void)activity; }
static void on_low_memory(ANativeActivity *activity) { (void)activity; }
static void on_native_window_created(ANativeActivity *activity, ANativeWindow *window) {
    (void)activity; (void)window;
}
static void on_native_window_destroyed(ANativeActivity *activity, ANativeWindow *window) {
    (void)activity; (void)window;
}
static void on_native_window_resized(ANativeActivity *activity, ANativeWindow *window) {
    (void)activity; (void)window;
}
static void on_native_window_redraw_needed(ANativeActivity *activity, ANativeWindow *window) {
    (void)activity; (void)window;
}
static void on_input_queue_created(ANativeActivity *activity, AInputQueue *queue) {
    (void)activity; (void)queue;
}
static void on_input_queue_destroyed(ANativeActivity *activity, AInputQueue *queue) {
    (void)activity; (void)queue;
}
static void on_content_rect_changed(ANativeActivity *activity, const ARect *rect) {
    (void)activity; (void)rect;
}

void megacraft_native_activity_on_create(ANativeActivity *activity, void *saved_state, size_t saved_state_size) {
    (void)saved_state;
    (void)saved_state_size;
    if (!activity || !activity->callbacks) return;

    activity->callbacks->onDestroy = on_destroy;
    activity->callbacks->onStart = on_start;
    activity->callbacks->onResume = on_resume;
    activity->callbacks->onPause = on_pause;
    activity->callbacks->onStop = on_stop;
    activity->callbacks->onWindowFocusChanged = on_focus_changed;
    activity->callbacks->onConfigurationChanged = on_configuration_changed;
    activity->callbacks->onLowMemory = on_low_memory;
    activity->callbacks->onNativeWindowCreated = on_native_window_created;
    activity->callbacks->onNativeWindowDestroyed = on_native_window_destroyed;
    activity->callbacks->onNativeWindowResized = on_native_window_resized;
    activity->callbacks->onNativeWindowRedrawNeeded = on_native_window_redraw_needed;
    activity->callbacks->onInputQueueCreated = on_input_queue_created;
    activity->callbacks->onInputQueueDestroyed = on_input_queue_destroyed;
    activity->callbacks->onContentRectChanged = on_content_rect_changed;
}
