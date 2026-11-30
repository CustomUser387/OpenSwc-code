package com.lituty.megacraftpe;

import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.widget.EditText;

/* JADX INFO: renamed from: com.lituty.megacraftpe.w, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
abstract class AbstractC0062w {
    static void a(Window window, EditText editText) {
        WindowInsetsController windowInsetsController = editText.getWindowInsetsController();
        if (windowInsetsController == null) {
            windowInsetsController = window.getInsetsController();
        }
        if (windowInsetsController != null) {
            windowInsetsController.show(WindowInsets.Type.ime());
        }
    }
}
