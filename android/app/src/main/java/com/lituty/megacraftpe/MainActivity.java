package com.lituty.megacraftpe;

import android.app.NativeActivity;

/**
 * Clean-room launcher bridge.
 *
 * The original launcher was recovered with JADX into `recovered/java`, but the
 * R8-obfuscated bytecode defeats reliable type inference (100 javac errors),
 * so that output is kept as a reference instead of being compiled verbatim.
 * This source keeps the same class name, native library load and the complete
 * nine-method JNI surface. Behaviour is supplied by `native/` and, for full
 * parity, by the smali rebuild in tools/rebuild_parity_apk.py.
 */
public class MainActivity extends NativeActivity {

    static {
        System.loadLibrary("megacraftpe");
    }

    public static native void nativeOnBackPressed(int mode);

    public static native void nativeOnButtonAudioFocus(boolean focused, boolean transientFocus);

    public static native void nativeOnDisplayInfo(float widthDp, float heightDp, String density);

    public static native void nativeOnHardwareKeyboard(boolean connected);

    public static native void nativeOnImeGeometry(int height, int offset, boolean visible);

    public static native void nativeOnInputDone(int action);

    public static native void nativeOnSkinPicked(String path);

    public static native void nativeOnSkinPixels(int[] pixels, int width, int height);

    public static native void nativeOnTextChanged(String text, int action);
}
