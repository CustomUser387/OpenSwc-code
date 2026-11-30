package com.lituty.megacraftpe;

import android.content.Context;
import android.net.wifi.WifiManager;

/* JADX INFO: renamed from: com.lituty.megacraftpe.a0, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class C0026a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f44a;
    private WifiManager.MulticastLock b;
    private boolean c;
    private boolean d;

    C0026a0(Context context) {
        this.f44a = context.getApplicationContext();
    }

    private void d() {
        try {
            if (!this.c || !this.d) {
                WifiManager.MulticastLock multicastLock = this.b;
                if (multicastLock == null || !multicastLock.isHeld()) {
                    return;
                }
                this.b.release();
                return;
            }
            if (this.b == null) {
                WifiManager wifiManager = (WifiManager) this.f44a.getSystemService("wifi");
                if (wifiManager == null) {
                    return;
                }
                WifiManager.MulticastLock multicastLockCreateMulticastLock = wifiManager.createMulticastLock("MegaCraft LAN");
                this.b = multicastLockCreateMulticastLock;
                multicastLockCreateMulticastLock.setReferenceCounted(false);
            }
            if (this.b.isHeld()) {
                return;
            }
            this.b.acquire();
        } catch (SecurityException | UnsupportedOperationException unused) {
        }
    }

    void a() {
        this.c = false;
        this.d = false;
        d();
        this.b = null;
    }

    void b(boolean z) {
        this.d = z;
        d();
    }

    void c(boolean z) {
        this.c = z;
        d();
    }
}
