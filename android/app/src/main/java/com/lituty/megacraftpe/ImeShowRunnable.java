package com.lituty.megacraftpe;

import android.os.Build;
import android.os.SystemClock;

/* JADX INFO: renamed from: com.lituty.megacraftpe.u, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
class ImeShowRunnable implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ ImeController f73a;

    ImeShowRunnable(ImeController c0063x) {
        this.f73a = c0063x;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.f73a.j != this) {
            return;
        }
        this.f73a.j = null;
        if (this.f73a.m()) {
            if (!this.f73a.b.hasFocus()) {
                if (this.f73a.b.requestFocus()) {
                    this.f73a.q();
                    return;
                }
                return;
            }
            ImeRequestType enumC0061v = this.f73a.g;
            this.f73a.g = null;
            this.f73a.d.run();
            long jUptimeMillis = SystemClock.uptimeMillis() + 400;
            if (enumC0061v == ImeRequestType.PICK) {
                ImeController c0063x = this.f73a;
                c0063x.i = c0063x.h = jUptimeMillis;
                this.f73a.c.isActive(this.f73a.b);
                this.f73a.c.showInputMethodPicker();
                return;
            }
            this.f73a.h = jUptimeMillis;
            if (this.f73a.c != null) {
                if (!this.f73a.c.isActive(this.f73a.b)) {
                    this.f73a.c.restartInput(this.f73a.b);
                }
                if (this.f73a.c.showSoftInput(this.f73a.b, 0)) {
                    return;
                }
            }
            if (Build.VERSION.SDK_INT >= 30) {
                ImeFocusHelper.a(this.f73a.f77a, this.f73a.b);
            }
        }
    }
}
