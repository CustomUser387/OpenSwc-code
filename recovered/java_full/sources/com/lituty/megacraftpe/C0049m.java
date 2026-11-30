package com.lituty.megacraftpe;

import android.hardware.display.DisplayManager;
import android.os.Build;
import android.view.Display;
import android.view.Surface;
import android.view.Window;
import android.view.WindowManager;
import java.util.Iterator;
import java.util.TreeSet;

/* JADX INFO: renamed from: com.lituty.megacraftpe.m, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
final class C0049m implements DisplayManager.DisplayListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Window f60a;
    private final DisplayManager b;
    private final InterfaceC0047l c;
    private Surface d;
    private boolean f;
    private Surface g;
    private int e = 120;
    private float h = Float.NaN;

    C0049m(Window window, DisplayManager displayManager, InterfaceC0047l interfaceC0047l) {
        this.f60a = window;
        this.b = displayManager;
        this.c = interfaceC0047l;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x005e  */
    static Display.Mode b(Display.Mode mode, Display.Mode[] modeArr, int i) {
        Display.Mode mode2 = null;
        for (Display.Mode mode3 : modeArr) {
            float refreshRate = mode3.getRefreshRate();
            if (mode3.getPhysicalWidth() == mode.getPhysicalWidth() && mode3.getPhysicalHeight() == mode.getPhysicalHeight() && !Float.isNaN(refreshRate) && !Float.isInfinite(refreshRate) && refreshRate > 0.0f) {
                if (mode2 == null) {
                    mode2 = mode3;
                } else {
                    float refreshRate2 = mode2.getRefreshRate();
                    float f = i;
                    boolean z = refreshRate + 0.5f >= f;
                    boolean z2 = 0.5f + refreshRate2 >= f;
                    if (z && !z2) {
                        mode2 = mode3;
                    } else if (z == z2) {
                        if (z) {
                            if (refreshRate < refreshRate2) {
                                mode2 = mode3;
                            }
                        } else if (refreshRate > refreshRate2) {
                            mode2 = mode3;
                        }
                    }
                }
            }
        }
        return mode2;
    }

    private Display d() {
        Display display = this.f60a.getDecorView().getDisplay();
        if (display != null) {
            return display;
        }
        DisplayManager displayManager = this.b;
        if (displayManager == null) {
            return null;
        }
        return displayManager.getDisplay(0);
    }

    private void e() {
        if (this.c == null) {
            return;
        }
        Display displayD = d();
        String string = "";
        if (displayD == null) {
            this.c.a(0.0f, 0.0f, "");
            return;
        }
        float refreshRate = displayD.getRefreshRate();
        if (Build.VERSION.SDK_INT >= 23) {
            Display.Mode mode = displayD.getMode();
            refreshRate = mode.getRefreshRate();
            TreeSet treeSet = new TreeSet();
            for (Display.Mode mode2 : displayD.getSupportedModes()) {
                if (mode2.getPhysicalWidth() == mode.getPhysicalWidth() && mode2.getPhysicalHeight() == mode.getPhysicalHeight() && !Float.isNaN(mode2.getRefreshRate()) && !Float.isInfinite(mode2.getRefreshRate()) && mode2.getRefreshRate() > 0.0f) {
                    treeSet.add(Integer.valueOf(Math.round(mode2.getRefreshRate())));
                }
            }
            StringBuilder sb = new StringBuilder();
            Iterator it = treeSet.iterator();
            while (it.hasNext()) {
                int iIntValue = ((Integer) it.next()).intValue();
                if (sb.length() > 0) {
                    sb.append('/');
                }
                sb.append(iIntValue);
            }
            string = sb.toString();
        }
        if (string.isEmpty()) {
            string = Integer.toString(Math.round(displayD.getRefreshRate()));
        }
        this.c.a(displayD.getRefreshRate(), refreshRate, string);
    }

    void a() {
        Surface surface;
        Display.Mode modeB;
        if (!this.f) {
            e();
            return;
        }
        float f = this.e;
        Display displayD = d();
        WindowManager.LayoutParams attributes = this.f60a.getAttributes();
        int modeId = (!this.f || Build.VERSION.SDK_INT < 23 || displayD == null || (modeB = b(displayD.getMode(), displayD.getSupportedModes(), this.e)) == null) ? 0 : modeB.getModeId();
        boolean z = attributes.preferredRefreshRate != f;
        attributes.preferredRefreshRate = f;
        int i = Build.VERSION.SDK_INT;
        if (i >= 23) {
            z |= attributes.preferredDisplayModeId != modeId;
            attributes.preferredDisplayModeId = modeId;
        }
        if (z) {
            this.f60a.setAttributes(attributes);
        }
        if (i >= 30 && (surface = this.d) != null && surface.isValid() && (this.d != this.g || Float.compare(f, this.h) != 0)) {
            try {
                this.d.setFrameRate(f, 0);
                this.g = this.d;
                this.h = f;
            } catch (IllegalStateException unused) {
            }
        }
        e();
    }

    void c(Surface surface) {
        if (this.d == surface) {
            this.d = null;
            this.g = null;
            this.h = Float.NaN;
        }
    }

    void f(boolean z) {
        if (this.f == z) {
            return;
        }
        this.f = z;
        DisplayManager displayManager = this.b;
        if (displayManager != null) {
            if (z) {
                displayManager.registerDisplayListener(this, null);
            } else {
                displayManager.unregisterDisplayListener(this);
            }
        }
        if (!this.f) {
            e();
        } else {
            h(this.e);
            a();
        }
    }

    void g(Surface surface) {
        this.d = surface;
        a();
    }

    void h(int i) {
        int iRound;
        Display.Mode mode;
        int i2;
        Display displayD = d();
        if (displayD != null) {
            iRound = Math.round(displayD.getRefreshRate());
            if (iRound < 20 || iRound > 500) {
                iRound = 60;
            }
            if (Build.VERSION.SDK_INT >= 23) {
                Display.Mode mode2 = displayD.getMode();
                Display.Mode[] supportedModes = displayD.getSupportedModes();
                int length = supportedModes.length;
                int i3 = 0;
                boolean z = false;
                while (i3 < length) {
                    Display.Mode mode3 = supportedModes[i3];
                    float refreshRate = mode3.getRefreshRate();
                    if (mode3.getPhysicalWidth() != mode2.getPhysicalWidth() || mode3.getPhysicalHeight() != mode2.getPhysicalHeight() || Float.isNaN(refreshRate) || Float.isInfinite(refreshRate) || refreshRate < 20.0f || refreshRate > 500.0f) {
                        mode = mode2;
                        i2 = length;
                    } else {
                        int iRound2 = Math.round(refreshRate);
                        if (z) {
                            long j = i;
                            long j2 = j - ((long) iRound2);
                            mode = mode2;
                            i2 = length;
                            long j3 = j - ((long) iRound);
                            if (Math.abs(j2) < Math.abs(j3) || (Math.abs(j2) == Math.abs(j3) && iRound2 > iRound)) {
                            }
                        } else {
                            mode = mode2;
                            i2 = length;
                        }
                        iRound = iRound2;
                        z = true;
                    }
                    i3++;
                    mode2 = mode;
                    length = i2;
                }
            }
        } else {
            iRound = i;
        }
        if (this.e != iRound) {
            this.e = iRound;
            a();
        }
    }

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public void onDisplayAdded(int i) {
        if (this.f) {
            e();
        }
    }

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public void onDisplayChanged(int i) {
        if (this.f) {
            e();
        }
    }

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public void onDisplayRemoved(int i) {
        if (this.f) {
            e();
        }
    }
}
