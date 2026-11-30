/*
 * Entry shim between Rust, Android's native_app_glue and raylib.
 *
 * Rust owns the exported ANativeActivity_onCreate symbol so the linker cannot
 * drop the static archive. The glue itself is compiled with its export renamed
 * to megacraft_glue_onCreate (see build.rs); it spawns the thread that calls
 * android_main(), which raylib implements and which calls main() below.
 *
 * main() is compiled with hidden visibility, so the final library keeps the
 * original ten-symbol export table instead of gaining an extra `main` export.
 */
#include <android/asset_manager.h>
#include <android/native_activity.h>
#include <jni.h>
#include <stddef.h>
#include <string.h>

void megacraft_glue_onCreate(ANativeActivity *activity, void *saved_state, size_t saved_state_size);
void megacraft_audio_set_asset_manager(AAssetManager *manager);

typedef int (*megacraft_engine_main_fn)(void);
static megacraft_engine_main_fn megacraft_engine_main = 0;

void megacraft_set_engine_main(megacraft_engine_main_fn callback) {
    megacraft_engine_main = callback;
}

int main(int argc, char **argv) {
    (void)argc;
    (void)argv;
    return megacraft_engine_main ? megacraft_engine_main() : 0;
}

/* Copy a Java String into a Rust-owned buffer without adding a JNI export.
 * The IME callback is the only place that needs to decode one of its arguments. */
size_t megacraft_jstring_utf8(JNIEnv *env, jstring value, char *out, size_t capacity) {
    if (!env || !value || !out || capacity == 0) return 0;
    const char *chars = (*env)->GetStringUTFChars(env, value, NULL);
    if (!chars) return 0;
    size_t length = strlen(chars);
    if (length >= capacity) length = capacity - 1;
    memcpy(out, chars, length);
    out[length] = '\0';
    (*env)->ReleaseStringUTFChars(env, value, chars);
    return length;
}

void megacraft_native_activity_on_create(ANativeActivity *activity, void *saved_state, size_t saved_state_size) {
    // Give the hidden audio bridge access to assets/sound/** before the glue
    // thread can start the renderer and load any sounds.
    megacraft_audio_set_asset_manager(activity->assetManager);
    megacraft_glue_onCreate(activity, saved_state, saved_state_size);
}
