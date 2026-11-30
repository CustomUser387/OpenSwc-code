package com.lituty.megacraftpe;

import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class F {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Window f26a;
    private final boolean b;
    private WindowInsetsController c;
    private int d;
    private boolean e;
    private final WindowInsetsController.OnControllableInsetsChangedListener f;

    F(Window window, final Runnable runnable, boolean z) {
        this.f26a = window;
        this.b = z;
        this.f = new WindowInsetsController.OnControllableInsetsChangedListener() { // from class: com.lituty.megacraftpe.E
            @Override // android.view.WindowInsetsController.OnControllableInsetsChangedListener
            public final void onControllableInsetsChanged(WindowInsetsController windowInsetsController, int i) {
                this.f24a.f(runnable, windowInsetsController, i);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(Runnable runnable, WindowInsetsController windowInsetsController, int i) {
        int iSystemBars = WindowInsets.Type.systemBars() & i;
        boolean z = ((this.d ^ (-1)) & iSystemBars) != 0;
        this.d = iSystemBars;
        if (z) {
            runnable.run();
        }
    }

    static int h(WindowInsets windowInsets) {
        int iStatusBars = WindowInsets.Type.statusBars();
        int iNavigationBars = WindowInsets.Type.navigationBars();
        if (!windowInsets.isVisible(iStatusBars)) {
            iStatusBars = 0;
        }
        if (!windowInsets.isVisible(iNavigationBars)) {
            iNavigationBars = 0;
        }
        return iStatusBars | iNavigationBars;
    }

    void b() {
        WindowInsetsController windowInsetsController = this.c;
        if (windowInsetsController != null) {
            windowInsetsController.removeOnControllableInsetsChangedListener(this.f);
        }
        this.c = null;
        this.d = 0;
    }

    int c(int i) {
        if (this.c == null) {
            return 0;
        }
        return i & this.d;
    }

    void d() {
        WindowInsetsController insetsController = this.f26a.getInsetsController();
        if (insetsController == null) {
            return;
        }
        if (this.c != insetsController) {
            b();
            this.c = insetsController;
            this.e = false;
            insetsController.addOnControllableInsetsChangedListener(this.f);
        }
        if (this.e) {
            return;
        }
        insetsController.setSystemBarsBehavior(this.b ? 1 : 2);
        this.e = true;
        insetsController.hide(this.b ? WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars() : WindowInsets.Type.systemBars());
    }

    void e() {
        this.e = false;
    }

    void g(int i) {
        this.c.show(i);
    }
}
