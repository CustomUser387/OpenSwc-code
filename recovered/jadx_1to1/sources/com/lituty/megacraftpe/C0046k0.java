package com.lituty.megacraftpe;

import android.hardware.input.InputManager;

/* JADX INFO: renamed from: com.lituty.megacraftpe.k0, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
class C0046k0 implements InputManager.InputDeviceListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ MainActivity f58a;

    C0046k0(MainActivity mainActivity) {
        this.f58a = mainActivity;
    }

    @Override // android.hardware.input.InputManager.InputDeviceListener
    public void onInputDeviceAdded(int i) {
        this.f58a.k0();
    }

    @Override // android.hardware.input.InputManager.InputDeviceListener
    public void onInputDeviceChanged(int i) {
        this.f58a.k0();
    }

    @Override // android.hardware.input.InputManager.InputDeviceListener
    public void onInputDeviceRemoved(int i) {
        this.f58a.k0();
    }
}
