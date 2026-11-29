package com.lituty.megacraftpe;

import android.view.View;

/* JADX INFO: renamed from: com.lituty.megacraftpe.t, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
class ViewAttachStateListener implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ ImeController f71a;

    ViewAttachStateListener(ImeController c0063x) {
        this.f71a = c0063x;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(View view) {
        this.f71a.q();
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(View view) {
        this.f71a.n();
    }
}
