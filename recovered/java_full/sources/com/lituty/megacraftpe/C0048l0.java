package com.lituty.megacraftpe;

import android.content.Context;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.EditText;

/* JADX INFO: renamed from: com.lituty.megacraftpe.l0, reason: case insensitive filesystem */
/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
class C0048l0 extends EditText {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ MainActivity f59a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    C0048l0(MainActivity mainActivity, Context context) {
        super(context);
        this.f59a = mainActivity;
    }

    @Override // android.widget.TextView, android.view.View
    public InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
        if (inputConnectionOnCreateInputConnection != null && this.f59a.z != null) {
            this.f59a.z.q();
        }
        return inputConnectionOnCreateInputConnection;
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onKeyPreIme(int i, KeyEvent keyEvent) {
        return i == 4 ? this.f59a.I(keyEvent) : super.onKeyPreIme(i, keyEvent);
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    @Override // android.widget.TextView, android.view.View
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        this.f59a.i0();
        if (z) {
            if (this.f59a.z != null) {
                this.f59a.z.q();
            }
            this.f59a.j0();
        }
    }
}
