package com.lituty.megacraftpe;

import android.os.SystemClock;
import android.view.View;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;

/* JADX INFO: renamed from: com.lituty.megacraftpe.x, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class C0063x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Window f77a;
    private final EditText b;
    private final InputMethodManager c;
    private final Runnable d;
    private boolean e;
    private boolean f;
    private EnumC0061v g;
    private long h;
    private long i;
    private Runnable j;
    private final View.OnAttachStateChangeListener k;
    private final View.OnLayoutChangeListener l;

    C0063x(Window window, EditText editText, InputMethodManager inputMethodManager, Runnable runnable) {
        ViewOnAttachStateChangeListenerC0059t viewOnAttachStateChangeListenerC0059t = new ViewOnAttachStateChangeListenerC0059t(this);
        this.k = viewOnAttachStateChangeListenerC0059t;
        View.OnLayoutChangeListener onLayoutChangeListener = new View.OnLayoutChangeListener() { // from class: com.lituty.megacraftpe.s
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                this.f69a.p(view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        };
        this.l = onLayoutChangeListener;
        this.f77a = window;
        this.b = editText;
        this.c = inputMethodManager;
        this.d = runnable;
        editText.addOnAttachStateChangeListener(viewOnAttachStateChangeListenerC0059t);
        editText.addOnLayoutChangeListener(onLayoutChangeListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean m() {
        return this.e && this.b.getWindowToken() != null && this.b.hasWindowFocus() && this.b.isShown() && this.b.getWidth() > 0 && this.b.getHeight() > 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void p(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        q();
    }

    private void r(EnumC0061v enumC0061v) {
        if (this.f) {
            return;
        }
        EnumC0061v enumC0061v2 = EnumC0061v.PICK;
        if (enumC0061v == enumC0061v2 && this.c == null) {
            return;
        }
        long jUptimeMillis = SystemClock.uptimeMillis();
        if (enumC0061v != EnumC0061v.SHOW || (this.g != enumC0061v2 && jUptimeMillis >= this.h)) {
            if (enumC0061v != enumC0061v2 || jUptimeMillis >= this.i) {
                this.g = enumC0061v;
                q();
            }
        }
    }

    void n() {
        this.g = null;
        Runnable runnable = this.j;
        if (runnable != null) {
            this.b.removeCallbacks(runnable);
        }
        this.j = null;
    }

    void o() {
        if (this.f) {
            return;
        }
        n();
        this.f = true;
        this.b.removeOnAttachStateChangeListener(this.k);
        this.b.removeOnLayoutChangeListener(this.l);
    }

    void q() {
        if (this.f || this.g == null || this.j != null || !m()) {
            return;
        }
        RunnableC0060u runnableC0060u = new RunnableC0060u(this);
        this.j = runnableC0060u;
        this.b.post(runnableC0060u);
    }

    void s() {
        r(EnumC0061v.PICK);
    }

    void t() {
        r(EnumC0061v.SHOW);
    }

    void u() {
        n();
        this.i = 0L;
        this.h = 0L;
    }

    void v(boolean z) {
        if (this.f || this.e == z) {
            return;
        }
        this.e = z;
        if (z) {
            q();
        } else {
            n();
        }
    }
}
