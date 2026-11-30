package com.lituty.megacraftpe;

import android.os.Build;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class H {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Window f29a;
    private final boolean b;
    private final boolean c;
    private final boolean d;
    private final boolean e;
    private boolean f;
    private boolean g;
    private boolean h;
    private boolean i;
    private boolean j;
    private boolean k;
    private boolean l;
    private int n;
    private boolean o;
    private boolean p;
    private boolean q;
    private F r;
    private int m = -1;
    private final Runnable s = new Runnable() { // from class: com.lituty.megacraftpe.z
        @Override // java.lang.Runnable
        public final void run() {
            this.f80a.p();
        }
    };
    private final Runnable t = new Runnable() { // from class: com.lituty.megacraftpe.A
        @Override // java.lang.Runnable
        public final void run() {
            this.f19a.x();
        }
    };
    private final Runnable u = new Runnable() { // from class: com.lituty.megacraftpe.B
        @Override // java.lang.Runnable
        public final void run() {
            this.f20a.i();
        }
    };

    H(Window window, G g) {
        this.f29a = window;
        this.b = g != G.STANDARD;
        boolean z = g == G.LEGACY_IMMERSIVE;
        this.c = z;
        boolean z2 = g == G.FAST_OBSERVED_BARS;
        this.e = z2;
        boolean z3 = g == G.OBSERVED_BARS || z2;
        this.d = z3;
        window.clearFlags(!z ? 132104 : 131080);
        window.setSoftInputMode(16);
        int i = Build.VERSION.SDK_INT;
        if (i >= 28) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.layoutInDisplayCutoutMode = i >= 30 ? 3 : 1;
            window.setAttributes(attributes);
        }
        this.f = true;
        if (i < 30 || z) {
            window.getDecorView().setOnSystemUiVisibilityChangeListener(new View.OnSystemUiVisibilityChangeListener() { // from class: com.lituty.megacraftpe.D
                @Override // android.view.View.OnSystemUiVisibilityChangeListener
                public final void onSystemUiVisibilityChange(int i2) {
                    this.f23a.m(i2);
                }
            });
        } else {
            window.setDecorFitsSystemWindows(false);
            this.r = new F(window, new Runnable() { // from class: com.lituty.megacraftpe.C
                @Override // java.lang.Runnable
                public final void run() {
                    this.f21a.q();
                }
            }, z3);
        }
        n();
    }

    private boolean f() {
        return (this.g || !this.f || (this.b && this.j) || (this.d && this.k)) ? false : true;
    }

    private void g() {
        View decorView = this.f29a.getDecorView();
        if (this.i) {
            decorView.removeCallbacks(this.s);
        }
        if (this.o) {
            decorView.removeCallbacks(this.t);
        }
        if (this.p) {
            decorView.removeCallbacks(this.u);
        }
        this.p = false;
        this.o = false;
        this.i = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        this.p = false;
        if (f()) {
            this.r.e();
            n();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void m(int i) {
        int i2 = i & 6;
        if ((this.c || this.d) && i2 == this.m) {
            return;
        }
        this.m = i2;
        if (i2 == 6 || this.h) {
            return;
        }
        u();
    }

    private void o(boolean z) {
        if (!f() || this.h || this.i || this.o || this.p) {
            return;
        }
        this.h = true;
        try {
            F f = this.r;
            if (f != null) {
                f.d();
            } else {
                if (this.c && !this.k && !this.l) {
                    this.f29a.addFlags(1024);
                    this.l = true;
                }
                View decorView = this.f29a.getDecorView();
                int i = (this.d ? 2048 : 4096) | 1798;
                if (z || decorView.getSystemUiVisibility() != i) {
                    decorView.setSystemUiVisibility(i);
                }
            }
        } finally {
            this.h = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void p() {
        this.i = false;
        if (this.b) {
            r();
        } else {
            n();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void q() {
        if (!this.b) {
            r();
        } else {
            if (this.h) {
                return;
            }
            s();
        }
    }

    private void r() {
        if (f()) {
            F f = this.r;
            if (f != null) {
                f.e();
            }
            o(this.c);
            if (!this.d || this.r == null || this.q) {
                return;
            }
            this.o = true;
            this.f29a.getDecorView().postDelayed(this.t, this.e ? 350L : 400L);
        }
    }

    private void s() {
        long j;
        if (this.e) {
            j = 100;
        } else {
            j = this.b ? 500L : 0L;
        }
        t(j);
    }

    private void t(long j) {
        if (!f() || this.i || this.o || this.p) {
            return;
        }
        this.i = true;
        this.f29a.getDecorView().postDelayed(this.s, j);
    }

    private void u() {
        if (this.d) {
            t(this.e ? 750L : 1500L);
        } else {
            s();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void x() {
        this.o = false;
        if (!f() || this.q) {
            return;
        }
        WindowInsets rootWindowInsets = this.f29a.getDecorView().getRootWindowInsets();
        int iC = this.r.c(rootWindowInsets == null ? this.n : F.h(rootWindowInsets));
        if (iC == 0) {
            return;
        }
        this.p = true;
        this.q = true;
        this.r.g(iC);
        if (this.p) {
            this.f29a.getDecorView().postDelayed(this.u, this.e ? 40L : 80L);
        }
    }

    void h() {
        this.g = true;
        g();
        if (this.r == null) {
            this.f29a.getDecorView().setOnSystemUiVisibilityChangeListener(null);
        }
        F f = this.r;
        if (f != null) {
            f.b();
        }
    }

    void j() {
        if (this.b) {
            s();
        } else {
            n();
        }
    }

    void k(boolean z) {
        boolean z2 = this.j && !z;
        this.j = z;
        if (z && this.b) {
            g();
        }
        if (z2) {
            q();
        }
    }

    void l(WindowInsets windowInsets) {
        int iH;
        if (!this.b || Build.VERSION.SDK_INT < 30 || (iH = F.h(windowInsets)) == this.n) {
            return;
        }
        this.n = iH;
        if (this.d && iH == 0 && !this.p) {
            this.q = false;
            if (this.o) {
                this.f29a.getDecorView().removeCallbacks(this.t);
            }
            this.o = false;
        }
        if (iH == 0 || this.h) {
            return;
        }
        u();
    }

    void n() {
        o(false);
    }

    void v(boolean z) {
        if (this.g) {
            return;
        }
        boolean z2 = this.f != z;
        this.f = z;
        if (!z) {
            g();
            this.q = false;
        } else if (z2) {
            q();
        } else {
            if (this.i) {
                return;
            }
            n();
        }
    }

    void w(boolean z) {
        if (this.g) {
            return;
        }
        if ((this.c || this.d) && this.k != z) {
            this.k = z;
            if (!z) {
                q();
                return;
            }
            g();
            if (this.c) {
                this.f29a.clearFlags(1024);
                this.l = false;
            }
        }
    }
}
