package com.lituty.megacraftpe;

import android.text.Editable;
import android.text.TextWatcher;

/* JADX INFO: renamed from: com.lituty.megacraftpe.m0, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
class C0050m0 implements TextWatcher {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ MainActivity f61a;

    C0050m0(MainActivity mainActivity) {
        this.f61a = mainActivity;
    }

    @Override // android.text.TextWatcher
    public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        if (this.f61a.q || !this.f61a.s || this.f61a.t) {
            return;
        }
        MainActivity.nativeOnTextChanged(charSequence.toString(), this.f61a.p);
    }

    @Override // android.text.TextWatcher
    public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    @Override // android.text.TextWatcher
    public void afterTextChanged(Editable editable) {
    }
}
