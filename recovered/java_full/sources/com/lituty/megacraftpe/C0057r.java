package com.lituty.megacraftpe;

import android.graphics.Rect;
import android.os.Build;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;

/* JADX INFO: renamed from: com.lituty.megacraftpe.r, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class C0057r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final View f67a;
    private final InterfaceC0056q b;
    private final InterfaceC0055p c;
    private final Rect d = new Rect();
    private final int[] e = new int[2];
    private final ViewTreeObserver.OnGlobalLayoutListener f;
    private int g;
    private int h;
    private boolean i;
    private boolean j;
    private int k;
    private int l;
    private boolean m;

    C0057r(View view, InterfaceC0056q interfaceC0056q, InterfaceC0055p interfaceC0055p) {
        ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.lituty.megacraftpe.n
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public final void onGlobalLayout() {
                this.f62a.c();
            }
        };
        this.f = onGlobalLayoutListener;
        this.k = Integer.MIN_VALUE;
        this.f67a = view;
        this.b = interfaceC0056q;
        this.c = interfaceC0055p;
        this.g = view.getWidth();
        this.h = view.getHeight();
        view.getViewTreeObserver().addOnGlobalLayoutListener(onGlobalLayoutListener);
        if (Build.VERSION.SDK_INT >= 30) {
            view.setWindowInsetsAnimationCallback(new C0053o(this, 1));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c() {
        f(null);
    }

    private void d(int i, int i2, boolean z) {
        if (i == this.k && i2 == this.l && z == this.m) {
            return;
        }
        this.k = i;
        this.l = i2;
        this.m = z;
        this.c.a(i, i2, z);
    }

    void b() {
        if (this.j) {
            return;
        }
        e(false);
        this.j = true;
        if (this.f67a.getViewTreeObserver().isAlive()) {
            this.f67a.getViewTreeObserver().removeOnGlobalLayoutListener(this.f);
        }
        if (Build.VERSION.SDK_INT >= 30) {
            this.f67a.setWindowInsetsAnimationCallback(null);
        }
    }

    void e(boolean z) {
        if (this.j || this.i == z) {
            return;
        }
        this.i = z;
        if (z && Build.VERSION.SDK_INT >= 20) {
            this.f67a.requestApplyInsets();
        }
        f(null);
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00db  */
    void f(WindowInsets windowInsets) {
        if (this.j) {
            return;
        }
        View view = this.f67a;
        int height = view.getHeight();
        if (this.g != view.getWidth()) {
            this.g = view.getWidth();
            this.h = height;
        } else {
            this.h = Math.max(this.h, height);
        }
        if (!this.i || height <= 0) {
            d(0, height, false);
            return;
        }
        view.getLocationOnScreen(this.e);
        int[] iArr = this.e;
        boolean z = true;
        int i = iArr[1];
        this.f67a.getLocationOnScreen(iArr);
        int iMax = Math.max(Math.max(this.e[1] + this.f67a.getHeight(), this.h + i), this.b.a());
        this.f67a.getWindowVisibleDisplayFrame(this.d);
        Rect rect = this.d;
        int iMin = rect.bottom;
        if (iMin <= rect.top) {
            iMin = iMax;
        }
        if (windowInsets == null && Build.VERSION.SDK_INT >= 23) {
            windowInsets = this.f67a.getRootWindowInsets();
        }
        int i2 = i + height;
        int stableInsetBottom = ((windowInsets == null || Build.VERSION.SDK_INT < 21) ? 0 : windowInsets.getStableInsetBottom()) + Math.max((int) (this.f67a.getResources().getDisplayMetrics().density * 48.0f), this.f67a.getHeight() / 12);
        boolean z2 = Math.max(iMax, i2) - iMin > stableInsetBottom;
        if (!z2) {
            iMin = i2;
        }
        if (Build.VERSION.SDK_INT < 30 || windowInsets == null) {
            z = z2;
        } else {
            int i3 = windowInsets.getInsets(WindowInsets.Type.ime()).bottom;
            if (!windowInsets.isVisible(WindowInsets.Type.ime()) && i3 <= stableInsetBottom) {
                z = z2;
            } else if (i3 > 0) {
                iMin = Math.min(iMin, iMax - i3);
            }
        }
        d(Math.max(0, Math.min(height, iMin - i)), height, z);
    }
}
