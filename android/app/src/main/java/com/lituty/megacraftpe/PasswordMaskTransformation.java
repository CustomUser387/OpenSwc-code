package com.lituty.megacraftpe;

import android.text.method.PasswordTransformationMethod;
import android.view.View;

/* JADX INFO: renamed from: com.lituty.megacraftpe.n0, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
class PasswordMaskTransformation extends PasswordTransformationMethod {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ MainActivity f63a;

    PasswordMaskTransformation(MainActivity mainActivity) {
        this.f63a = mainActivity;
    }

    @Override // android.text.method.PasswordTransformationMethod, android.text.method.TransformationMethod
    public CharSequence getTransformation(CharSequence charSequence, View view) {
        return new PasswordMaskSequence(charSequence);
    }
}
