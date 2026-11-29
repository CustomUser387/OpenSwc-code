package com.lituty.megacraftpe;

import android.view.WindowInsets;
import android.view.WindowInsetsAnimation;
import java.util.List;

/* JADX INFO: renamed from: com.lituty.megacraftpe.o, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
class InsetAnimationCallback extends WindowInsetsAnimation.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ ImeGeometryWatcher f64a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    InsetAnimationCallback(ImeGeometryWatcher c0057r, int i) {
        super(i);
        this.f64a = c0057r;
    }

    @Override // android.view.WindowInsetsAnimation.Callback
    public WindowInsets onProgress(WindowInsets windowInsets, List list) {
        this.f64a.f(windowInsets);
        return windowInsets;
    }
}
