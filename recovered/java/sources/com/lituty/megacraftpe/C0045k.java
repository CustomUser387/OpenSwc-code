package com.lituty.megacraftpe;

import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.FrameLayout;

/* JADX INFO: renamed from: com.lituty.megacraftpe.k, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class C0045k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final WindowManager f57a;
    private final View b;
    private final EditText c;
    private final FrameLayout.LayoutParams d;
    private ViewGroup e;

    C0045k(WindowManager windowManager, View view, EditText editText, FrameLayout.LayoutParams layoutParams) {
        this.f57a = windowManager;
        this.b = view;
        this.c = editText;
        this.d = new FrameLayout.LayoutParams(layoutParams);
    }

    void a(boolean z) {
        if (b()) {
            ViewGroup viewGroup = this.e;
            this.e = null;
            this.f57a.removeViewImmediate(this.c);
            if (z) {
                viewGroup.addView(this.c, new FrameLayout.LayoutParams(this.d));
            }
        }
    }

    boolean b() {
        return this.e != null;
    }

    void c() {
        if (b() || this.b.getWindowToken() == null) {
            return;
        }
        FrameLayout.LayoutParams layoutParams = this.d;
        WindowManager.LayoutParams layoutParams2 = new WindowManager.LayoutParams(layoutParams.width, layoutParams.height, 1000, 48, -3);
        layoutParams2.token = this.b.getWindowToken();
        layoutParams2.gravity = 49;
        layoutParams2.y = this.d.topMargin;
        layoutParams2.softInputMode = 16;
        ViewGroup viewGroup = (ViewGroup) this.c.getParent();
        viewGroup.removeView(this.c);
        try {
            this.f57a.addView(this.c, layoutParams2);
            this.e = viewGroup;
        } catch (WindowManager.BadTokenException unused) {
            viewGroup.addView(this.c, new FrameLayout.LayoutParams(this.d));
        }
    }
}
