package com.lituty.megacraftpe;

import android.app.NativeActivity;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.hardware.display.DisplayManager;
import android.hardware.input.InputManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.LocaleList;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.text.InputFilter;
import android.text.Spanned;
import android.util.AtomicFile;
import android.util.Log;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.SurfaceHolder;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toast;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import com.lituty.megacraftpe.MainActivity;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.NoSuchAlgorithmException;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/* JADX INFO: compiled from: Source */
/* JADX INFO: loaded from: classes.dex */
public class MainActivity extends NativeActivity {
    private FloatingInputController A;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f37a;
    private InputManager b;
    private volatile CommunityClient e;
    private WorldArchiveManager f;
    private PickerHelper g;
    private volatile DownloadManager h;
    private LocalReportServer i;
    private volatile ResourcePackDownloader j;
    private volatile SkinDownloader k;
    private volatile AssetInstaller l;
    private MulticastLockHelper m;
    private EditText o;
    int p;
    boolean q;
    private OnBackInvokedCallback r;
    boolean s;
    boolean t;
    private boolean u;
    private boolean v;
    private DisplayListener w;
    private SystemUiController x;
    private ImeGeometryWatcher y;
    ImeController z;
    private final InputManager.InputDeviceListener c = new InputDeviceListener(this);
    private volatile String d = "en";
    private int n = 0;

    static {
        System.loadLibrary("megacraftpe");
    }

    private void InsetsMode() {
        ImeController c0063x = this.z;
        if (c0063x != null) {
            c0063x.n();
        }
    }

    private void SystemUiController(int i) {
        if (this.t || !this.u) {
            return;
        }
        nativeOnBackPressed(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean I(KeyEvent keyEvent) {
        if (keyEvent.getAction() == 0) {
            if (keyEvent.getRepeatCount() == 0) {
                this.v = true;
            }
        } else if (keyEvent.getAction() == 1) {
            boolean z = this.v && !keyEvent.isCanceled();
            this.v = false;
            if (z) {
                SystemUiController(1);
            }
        }
        return true;
    }

    private void J() {
        WindowInsetsController insetsController;
        InputMethodManager inputMethodManager;
        int i = Build.VERSION.SDK_INT;
        if (i >= 30) {
            FloatingInputController c0045k = this.A;
            insetsController = (c0045k == null || !c0045k.b()) ? getWindow().getInsetsController() : this.o.getWindowInsetsController();
        } else {
            insetsController = null;
        }
        if (insetsController != null) {
            if (i >= 30) {
                insetsController.hide(WindowInsets.Type.ime());
            }
        } else {
            if (this.o.getWindowToken() == null || (inputMethodManager = (InputMethodManager) getSystemService("input_method")) == null) {
                return;
            }
            inputMethodManager.hideSoftInputFromWindow(this.o.getWindowToken(), 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void K() {
        moveTaskToBack(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void L(String str, String str2) {
        if (this.t) {
            return;
        }
        if (this.f == null) {
            this.f = new WorldArchiveManager(this);
        }
        this.f.m(str, str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void TlsSocketFactory(String str) {
        if (this.t) {
            return;
        }
        if (this.g == null) {
            this.g = new PickerHelper(this);
        }
        this.g.o(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ResourcePackDownloader(CommunityClient c0041i, int i) {
        if (this.t || this.n != 0) {
            c0041i.h(i);
            return;
        }
        this.n = i;
        try {
            Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
            intent.addCategory("android.intent.category.OPENABLE");
            intent.setType("*/*");
            intent.putExtra("android.intent.extra.MIME_TYPES", new String[]{"application/zip", "application/x-zip-compressed", "application/octet-stream"});
            intent.addFlags(1);
            startActivityForResult(intent, 1002);
        } catch (Exception unused) {
            this.n = 0;
            c0041i.h(i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void O() {
        if (this.o == null || !this.s) {
            return;
        }
        InsetsMode();
        this.s = false;
        ImeGeometryWatcher c0057r = this.y;
        if (c0057r != null) {
            c0057r.e(false);
        }
        J();
        this.o.clearFocus();
        this.o.setVisibility(8);
        FloatingInputController c0045k = this.A;
        if (c0045k != null) {
            c0045k.a(true);
        }
        n0();
        p0();
        SystemUiController h = this.x;
        if (h != null) {
            h.w(false);
        }
        if ((this.o.getInputType() & 4080) == 128) {
            this.q = true;
            this.o.setText("");
            this.q = false;
        }
        j0();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ InputStream P(Uri uri) {
        try {
            return getContentResolver().openInputStream(uri);
        } catch (FileNotFoundException e) {
            throw new RuntimeException(e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ int Q() {
        if (Build.VERSION.SDK_INT >= 30) {
            return getWindowManager().getCurrentWindowMetrics().getBounds().bottom;
        }
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void R(int i, int i2, boolean z) {
        if (this.t) {
            return;
        }
        SystemUiController h = this.x;
        if (h != null) {
            h.k(z);
        }
        nativeOnImeGeometry(i, i2, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void S() {
        ImeGeometryWatcher c0057r = this.y;
        if (c0057r != null) {
            c0057r.e(true);
            this.y.f(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WindowInsets T(View view, WindowInsets windowInsets) {
        ImeGeometryWatcher c0057r = this.y;
        if (c0057r != null) {
            c0057r.f(windowInsets);
        }
        SystemUiController h = this.x;
        if (h != null) {
            h.l(windowInsets);
        }
        return view.onApplyWindowInsets(windowInsets);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean U(TextView textView, int i, KeyEvent keyEvent) {
        if (i != 4 && i != 6 && (keyEvent == null || keyEvent.getKeyCode() != 66 || keyEvent.getAction() != 0)) {
            return false;
        }
        if (!this.s || this.t) {
            return true;
        }
        nativeOnTextChanged(this.o.getText().toString(), this.p);
        nativeOnInputDone(this.p);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void SkinDecoderCallback(float f, float f2, String str) {
        if (this.t) {
            return;
        }
        nativeOnDisplayInfo(f, f2, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ CharSequence HttpsConnectionFactory(int i, int i2, CharSequence charSequence, int i3, int i4, Spanned spanned, int i5, int i6) {
        String str = spanned.subSequence(0, i5).toString() + ((Object) spanned.subSequence(i6, spanned.length()));
        int iMax = Math.max(0, i - str.codePointCount(0, str.length()));
        StringBuilder sb = new StringBuilder();
        int iCharCount = i3;
        while (iCharCount < i4 && iMax > 0) {
            int iCodePointAt = Character.codePointAt(charSequence, iCharCount);
            iCharCount += Character.charCount(iCodePointAt);
            if (iCharCount > i4) {
                break;
            }
            if (iCodePointAt >= 32 && iCodePointAt != 127 && (iCodePointAt < 55296 || iCodePointAt > 57343)) {
                if (i2 != 2 || (iCodePointAt >= 48 && iCodePointAt <= 57)) {
                    if (i2 != 1 || ((iCodePointAt >= 65 && iCodePointAt <= 90) || ((iCodePointAt >= 97 && iCodePointAt <= 122) || ((iCodePointAt >= 48 && iCodePointAt <= 57) || iCodePointAt == 95)))) {
                        sb.appendCodePoint(iCodePointAt);
                        iMax--;
                    }
                }
            }
        }
        String string = sb.toString();
        if (string.contentEquals(charSequence.subSequence(i3, i4))) {
            return null;
        }
        return string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void SkinDownloadState(int i, boolean z, int i2, final int i3, String str) {
        ImeController c0063x;
        if (isFinishing() || this.t || (c0063x = this.z) == null || !this.u) {
            return;
        }
        if (this.s && this.p == i) {
            l0(z);
            return;
        }
        c0063x.u();
        this.p = i;
        this.q = true;
        final int iMax = Math.max(0, i2);
        int i4 = 2;
        if (i3 != 2) {
            if (i3 == 1) {
                i4 = 524433;
            } else if (i3 == 3) {
                i4 = 524305;
            } else {
                i4 = i3 == 5 ? 524417 : 524289;
            }
        }
        this.o.setInputType(i4);
        this.o.setTransformationMethod(i3 == 5 ? new PasswordMaskTransformation(this) : null);
        this.o.setSingleLine(true);
        int i5 = i3 != 4 ? 6 : 4;
        int i6 = 301989888 | i5;
        if (i3 == 1) {
            i6 = (-1845493760) | i5;
        }
        if (i3 == 5 && Build.VERSION.SDK_INT >= 26) {
            i6 |= 16777216;
        }
        this.o.setImeOptions(i6);
        if (Build.VERSION.SDK_INT >= 24) {
            this.o.setImeHintLocales(i3 == 1 ? new LocaleList(Locale.ENGLISH) : null);
        }
        this.o.setFilters(new InputFilter[]{new InputFilter() { // from class: a.FileExchangeRequest
            @Override // android.text.InputFilter
            public final CharSequence filter(CharSequence charSequence, int i7, int i8, Spanned spanned, int i9, int i10) {
                return MainActivity.HttpsConnectionFactory(iMax, i3, charSequence, i7, i8, spanned, i9, i10);
            }
        }});
        EditText editText = this.o;
        if (str == null) {
            str = "";
        }
        editText.setText(str);
        EditText editText2 = this.o;
        editText2.setSelection(editText2.length());
        this.q = false;
        this.s = true;
        p0();
        SystemUiController h = this.x;
        if (h != null) {
            h.w(true);
        }
        this.o.setVisibility(0);
        l0(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void SkinDownloader(String str) {
        if (this.t || BrowserLauncher.a(this, str)) {
            return;
        }
        Toast.makeText(this, o0("Не удалось открыть отчёт", "Could not open report", "No se pudo abrir el informe", "Rapor açılamadı", "Nie udało się otworzyć raportu", "Impossible d’ouvrir le rapport"), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void SkinDecoder() {
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("image/*");
        intent.addFlags(1);
        startActivityForResult(intent, 1001);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a0() {
        SystemUiController(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b0(int i) {
        DisplayListener c0049m;
        if (this.t || (c0049m = this.w) == null) {
            return;
        }
        c0049m.h(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c0(boolean z) {
        this.f37a = z;
        p0();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d0(boolean z) {
        if (this.t) {
            return;
        }
        if (this.m == null) {
            this.m = new MulticastLockHelper(this);
        }
        this.m.c(z);
        this.m.b(this.u);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e0() {
        if (this.t) {
            return;
        }
        Toast.makeText(this, o0("Скин применён", "Skin applied", "Aspecto aplicado", "Görünüm uygulandı", "Zastosowano skórkę", "Apparence appliquée"), 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f0() {
        if (this.t) {
            return;
        }
        Toast.makeText(this, o0("Не удалось загрузить скин. Выберите изображение 64×32 или 64×64", "Could not load the skin. Choose a 64×32 or 64×64 image", "No se pudo cargar el aspecto. Elige una imagen de 64×32 o 64×64", "Görünüm yüklenemedi. 64×32 veya 64×64 bir görsel seçin", "Nie udało się wczytać skórki. Wybierz obraz 64×32 lub 64×64", "Impossible de charger l’apparence. Choisissez une image de 64×32 ou 64×64"), 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void g0() {
        Vibrator defaultVibrator;
        if (this.t || !this.u) {
            return;
        }
        try {
            int i = Build.VERSION.SDK_INT;
            if (i >= 31) {
                VibratorManager vibratorManagerA = a.SyntheticJ.a(getSystemService("vibrator_manager"));
                defaultVibrator = vibratorManagerA == null ? null : vibratorManagerA.getDefaultVibrator();
            } else {
                defaultVibrator = (Vibrator) getSystemService("vibrator");
            }
            if (defaultVibrator != null && defaultVibrator.hasVibrator()) {
                if (i >= 26) {
                    defaultVibrator.vibrate(VibrationEffect.createOneShot(35L, defaultVibrator.hasAmplitudeControl() ? 180 : -1));
                } else {
                    defaultVibrator.vibrate(35L);
                }
            }
        } catch (RuntimeException e) {
            Log.w("MegaCraft", "Block haptics unavailable", e);
        }
    }

    void h0(final String str, final int i, final int i2, final int i3, final boolean z) {
        runOnUiThread(new Runnable() { // from class: a.k0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.SkinDownloadState(i3, z, i, i2, str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i0() {
        FloatingInputController c0045k;
        boolean z = false;
        boolean z2 = this.u && !this.t;
        if (z2 && this.s && (c0045k = this.A) != null && c0045k.b() && this.o.hasWindowFocus()) {
            z = true;
        }
        nativeOnButtonAudioFocus(z2, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j0() {
        OnBackInvokedDispatcher onBackInvokedDispatcherFindOnBackInvokedDispatcher;
        if (Build.VERSION.SDK_INT < 33 || this.t || !this.u) {
            return;
        }
        if (this.r == null) {
            this.r = new OnBackInvokedCallback() { // from class: a.l0
                @Override // android.window.OnBackInvokedCallback
                public final void onBackInvoked() {
                    MainActivity.this.a0();
                }
            };
        }
        getOnBackInvokedDispatcher().registerOnBackInvokedCallback(1000000, this.r);
        FloatingInputController c0045k = this.A;
        if (c0045k == null || !c0045k.b() || (onBackInvokedDispatcherFindOnBackInvokedDispatcher = this.o.findOnBackInvokedDispatcher()) == null) {
            return;
        }
        onBackInvokedDispatcherFindOnBackInvokedDispatcher.registerOnBackInvokedCallback(1000000, this.r);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k0() {
        InputManager inputManager = this.b;
        if (inputManager == null) {
            return;
        }
        boolean z = false;
        for (int i : inputManager.getInputDeviceIds()) {
            InputDevice inputDevice = this.b.getInputDevice(i);
            if (inputDevice != null && !inputDevice.isVirtual() && (inputDevice.getSources() & 257) == 257 && inputDevice.getKeyboardType() == 2) {
                z = true;
                break;
            }
        }
        nativeOnHardwareKeyboard(z);
    }

    void l0(boolean z) {
        FloatingInputController c0045k = this.A;
        if (c0045k != null) {
            c0045k.c();
        }
        this.o.requestFocus();
        n0();
        j0();
        if (z) {
            this.z.s();
        } else {
            this.z.t();
        }
    }

    private void m0() {
        if (this.s && !this.t && this.u && this.y != null && getWindow().getDecorView().hasWindowFocus()) {
            this.y.e(true);
            this.y.f(null);
        }
        ImeController c0063x = this.z;
        if (c0063x != null) {
            c0063x.q();
        }
    }

    private void n0() {
        FloatingInputController c0045k;
        ImeController c0063x = this.z;
        if (c0063x != null) {
            c0063x.v(this.u && (getWindow().getDecorView().hasWindowFocus() || ((c0045k = this.A) != null && c0045k.b())));
            this.z.q();
        }
        i0();
    }

    public static native void nativeOnBackPressed(int i);

    public static native void nativeOnButtonAudioFocus(boolean z, boolean z2);

    public static native void nativeOnDisplayInfo(float f, float f2, String str);

    public static native void nativeOnHardwareKeyboard(boolean z);

    public static native void nativeOnImeGeometry(int i, int i2, boolean z);

    public static native void nativeOnInputDone(int i);

    public static native void nativeOnSkinPicked(String str);

    public static native void nativeOnSkinPixels(int[] iArr, int i, int i2);

    public static native void nativeOnTextChanged(String str, int i);

    private String o0(String str, String str2, String str3, String str4, String str5, String str6) {
        String str7 = this.d;
        str7.hashCode();
        switch (str7) {
            case "es":
                return str3;
            case "fr":
                return str6;
            case "pl":
                return str5;
            case "ru":
                return str;
            case "tr":
                return str4;
            default:
                return str2;
        }
    }

    private void p0() {
        if (Build.VERSION.SDK_INT < 26 || this.t) {
            return;
        }
        View decorView = getWindow().getDecorView();
        boolean z = this.f37a && this.u && !this.s && decorView.hasWindowFocus();
        if (z && !decorView.hasPointerCapture()) {
            decorView.requestPointerCapture();
        } else {
            if (z || !decorView.hasPointerCapture()) {
                return;
            }
            decorView.releasePointerCapture();
        }
    }

    public void backgroundGame() {
        runOnUiThread(new Runnable() { // from class: a.h0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.K();
            }
        });
    }

    public byte[] communityPoll() {
        CommunityClient c0041i = this.e;
        return (c0041i == null ? "" : c0041i.D()).getBytes(StandardCharsets.UTF_8);
    }

    public void communityRequest(final int i, String str, final String str2, final String str3) {
        if (WorldArchiveManager.p(str, str2)) {
            runOnUiThread(new Runnable() { // from class: a.n0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.L(str2, str3);
                }
            });
            return;
        }
        if (PickerHelper.r(str, str2)) {
            runOnUiThread(new Runnable() { // from class: a.o0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.TlsSocketFactory(str3);
                }
            });
            return;
        }
        final CommunityClient c0041i = this.e;
        if (c0041i != null && "POST".equals(str) && "/local/mods/import".equals(str2)) {
            runOnUiThread(new Runnable() { // from class: com.lituty.megacraftpe.e0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.ResourcePackDownloader(c0041i, i);
                }
            });
        } else if (c0041i != null) {
            c0041i.J(i, str, str2, str3);
        }
    }

    public synchronized String createModReport(byte[] bArr) {
        if (this.t) {
            return "";
        }
        try {
            if (this.i == null) {
                this.i = new LocalReportServer();
            }
            return this.i.f(bArr);
        } catch (Exception unused) {
            return "";
        }
    }

    public byte[] createProtocol015Login(byte[] bArr) {
        String str;
        String str2 = this.d;
        str2.hashCode();
        switch (str2) {
            case "es":
                str = "ES";
                break;
            case "fr":
                str = "FR";
                break;
            case "pl":
                str = "PL";
                break;
            case "ru":
                str = "RU";
                break;
            case "tr":
                str = "TR";
                break;
            default:
                str = "US";
                break;
        }
        try {
            return ProfileCodec.g(bArr, new Locale(str2, str));
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        return keyEvent.getKeyCode() == 4 ? I(keyEvent) : super.dispatchKeyEvent(keyEvent);
    }

    public String getGameLanguage() {
        Configuration configuration = Resources.getSystem().getConfiguration();
        Locale locale = Build.VERSION.SDK_INT >= 24 ? configuration.getLocales().get(0) : configuration.locale;
        return locale == null ? "" : locale.getLanguage();
    }

    public String getGameLocale() {
        String str;
        Configuration configuration = Resources.getSystem().getConfiguration();
        Locale locale = Build.VERSION.SDK_INT >= 24 ? configuration.getLocales().get(0) : configuration.locale;
        if (locale == null) {
            return "en";
        }
        StringBuilder sb = new StringBuilder();
        sb.append(locale.getLanguage());
        if (locale.getCountry().isEmpty()) {
            str = "";
        } else {
            str = "-" + locale.getCountry();
        }
        sb.append(str);
        return sb.toString();
    }

    public void hideGameKeyboard() {
        runOnUiThread(new Runnable() { // from class: a.d0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.O();
            }
        });
    }

    public byte[] javaPackPoll() {
        ResourcePackDownloader n = this.j;
        byte[] bArrO = n == null ? new byte[0] : n.o();
        if (bArrO.length > 0) {
            return bArrO;
        }
        SkinDownloader y = this.k;
        return y == null ? new byte[0] : y.q();
    }

    public boolean javaPackRequest(long j, long j2, String str, String str2) {
        SkinDownloader y = this.k;
        if (j2 < 0) {
            return y != null && y.s(j, j2, str, str2);
        }
        if (j2 == 0 && y != null) {
            y.s(j, 0L, "", "");
        }
        ResourcePackDownloader n = this.j;
        return n != null && n.q(j, j2, str, str2);
    }

    public byte[] legacyJavaCrypto(int i, byte[] bArr) {
        try {
            return LegacyCrypto.a(i, bArr);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public byte[] musicAssetPoll() {
        AssetInstaller c0 = this.l;
        return c0 == null ? new byte[0] : c0.u();
    }

    public boolean musicAssetRequest(long j, long j2, String str, int i, String str2) {
        AssetInstaller c0 = this.l;
        return c0 != null && c0.v(j, j2, str, i, str2);
    }

    /* JADX WARN: Code duplicated, block: B:122:0x01dc A[Catch: all -> 0x011d, TRY_ENTER, TryCatch #11 {all -> 0x011d, blocks: (B:83:0x0119, B:89:0x0126, B:90:0x012a, B:92:0x0134, B:93:0x0137, B:97:0x0179, B:98:0x0180, B:122:0x01dc, B:123:0x01df, B:99:0x0181, B:100:0x0188), top: B:150:0x0119 }] */
    /* JADX WARN: Code duplicated, block: B:159:? A[RETURN, SYNTHETIC] */
    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        Bitmap bitmapDecodeStream;
        int i3;
        super.onActivityResult(i, i2, intent);
        WorldArchiveManager o0 = this.f;
        if (o0 != null && o0.d(i, i2, intent)) {
            return;
        }
        PickerHelper u0Var = this.g;
        if (u0Var != null && u0Var.d(i, i2, intent)) {
            return;
        }
        Bitmap bitmap = null;
        FileOutputStream fileOutputStream = null;
        if (i == 1002) {
            int i4 = this.n;
            this.n = 0;
            CommunityClient c0041i = this.e;
            if (i4 == 0 || c0041i == null) {
                return;
            }
            final Uri data = intent != null ? intent.getData() : null;
            if (i2 != -1 || data == null) {
                c0041i.h(i4);
                return;
            }
            String string = "mod.zip";
            try {
                Cursor cursorQuery = getContentResolver().query(data, new String[]{"_display_name"}, null, null, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.moveToFirst()) {
                            string = cursorQuery.getString(0);
                        }
                    } catch (Throwable th) {
                        try {
                            cursorQuery.close();
                            throw th;
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                            throw th;
                        }
                    }
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            } catch (Exception unused) {
            }
            c0041i.q(i4, new InputStreamSource() { // from class: com.lituty.megacraftpe.j0
                @Override // com.lituty.megacraftpe.InputStreamSource
                public final InputStream a() {
                    return MainActivity.this.P(data);
                }
            }, string);
            return;
        }
        if (i != 1001 || i2 != -1) {
            return;
        }
        if (intent == null) {
            showSkinLoadError();
            return;
        }
        Uri data2 = intent.getData();
        if (data2 == null && intent.getClipData() != null && intent.getClipData().getItemCount() > 0) {
            data2 = intent.getClipData().getItemAt(0).getUri();
        }
        if (data2 == null) {
            showSkinLoadError();
            return;
        }
        try {
            getContentResolver().takePersistableUriPermission(data2, intent.getFlags() & 3);
        } catch (Exception unused2) {
        }
        AtomicFile atomicFile = new AtomicFile(new File(getFilesDir(), "player_skin.png"));
        try {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            InputStream inputStreamOpenInputStream = getContentResolver().openInputStream(data2);
            try {
                BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                if (inputStreamOpenInputStream != null) {
                    inputStreamOpenInputStream.close();
                }
                if (options.outWidth == 64 && ((i3 = options.outHeight) == 32 || i3 == 64)) {
                    BitmapFactory.Options options2 = new BitmapFactory.Options();
                    options2.inScaled = false;
                    InputStream inputStreamOpenInputStream2 = getContentResolver().openInputStream(data2);
                    try {
                        bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpenInputStream2, null, options2);
                        if (inputStreamOpenInputStream2 != null) {
                            try {
                                try {
                                    inputStreamOpenInputStream2.close();
                                } catch (Throwable th3) {
                                    Throwable th = th3;
                                    bitmap = bitmapDecodeStream;
                                    if (bitmap != null) {
                                        bitmap.recycle();
                                    }
                                    throw th;
                                }
                            } catch (Exception e) {
                                if (fileOutputStream != null) {
                                    atomicFile.failWrite(fileOutputStream);
                                }
                                Log.w("MegaCraft", "Skin import failed", e);
                                showSkinLoadError();
                                if (bitmapDecodeStream == null) {
                                    return;
                                }
                                bitmapDecodeStream.recycle();
                                return;
                            }
                        }
                        if (bitmapDecodeStream == null) {
                            throw new IOException("Cannot decode skin");
                        }
                        FileOutputStream fileOutputStreamStartWrite = atomicFile.startWrite();
                        try {
                            if (!bitmapDecodeStream.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStreamStartWrite)) {
                                throw new IOException("Cannot encode PNG skin");
                            }
                            atomicFile.finishWrite(fileOutputStreamStartWrite);
                            int width = bitmapDecodeStream.getWidth();
                            int height = bitmapDecodeStream.getHeight();
                            int[] iArr = new int[width * height];
                            bitmapDecodeStream.getPixels(iArr, 0, width, 0, 0, width, height);
                            nativeOnSkinPixels(iArr, width, height);
                            Log.i("MegaCraft", "Skin decoded and queued: " + width + "x" + height);
                            bitmapDecodeStream.recycle();
                            return;
                        } catch (Exception e2) {
                            fileOutputStream = fileOutputStreamStartWrite;
                            if (fileOutputStream != null) {
                                atomicFile.failWrite(fileOutputStream);
                            }
                            Log.w("MegaCraft", "Skin import failed", e2);
                            showSkinLoadError();
                            if (bitmapDecodeStream == null) {
                                return;
                            }
                        }
                    } catch (Throwable th4) {
                        if (inputStreamOpenInputStream2 == null) {
                            throw th4;
                        }
                        try {
                            inputStreamOpenInputStream2.close();
                            throw th4;
                        } catch (Throwable th5) {
                            th4.addSuppressed(th5);
                            throw th4;
                        }
                    }
                }
                Toast.makeText(this, o0("Нужен скин 64×32 или 64×64. Выбрано: ", "Use a 64×32 or 64×64 skin. Selected: ", "Usa un aspecto de 64×32 o 64×64. Seleccionado: ", "64×32 veya 64×64 görünüm kullanın. Seçilen: ", "Użyj skórki 64×32 lub 64×64. Wybrano: ", "Utilisez une apparence de 64×32 ou 64×64. Sélection : ") + options.outWidth + "×" + options.outHeight, 1).show();
            } catch (Throwable th6) {
                if (inputStreamOpenInputStream == null) {
                    throw th6;
                }
                try {
                    inputStreamOpenInputStream.close();
                    throw th6;
                } catch (Throwable th7) {
                    th6.addSuppressed(th7);
                    throw th6;
                }
            }
        } catch (Exception e3) {
            bitmapDecodeStream = null;
        } catch (Throwable th8) {
            Throwable th = th8;
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        SystemUiController(2);
    }

    @Override // android.app.NativeActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.t || !this.u) {
            return;
        }
        SystemUiController h = this.x;
        if (h != null) {
            h.j();
        }
        m0();
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null && bundle.containsKey("megacraft.worldFileId")) {
            WorldArchiveManager o0 = new WorldArchiveManager(this);
            this.f = o0;
            o0.n(bundle);
        }
        if (bundle != null && bundle.containsKey("megacraft.fileTransfer")) {
            PickerHelper u0Var = new PickerHelper(this);
            this.g = u0Var;
            u0Var.p(bundle);
        }
        boolean z = false;
        if (bundle != null) {
            this.n = bundle.getInt("megacraft.pendingModImport", 0);
        }
        this.e = new CommunityClient(this);
        this.h = new DownloadManager(getFilesDir());
        this.j = new ResourcePackDownloader(getFilesDir());
        this.k = new SkinDownloader(getFilesDir(), new SkinDecoderCallback() { // from class: com.lituty.megacraftpe.f0
            @Override // com.lituty.megacraftpe.SkinDecoderCallback
            public final byte[] a(byte[] bArr) {
                try {
                    return SkinDecoder.a(bArr);
                } catch (IOException e) {
                    throw new RuntimeException(e);
                }
            }
        });
        this.l = new AssetInstaller(getFilesDir());
        this.x = new SystemUiController(getWindow(), InsetsMode.FAST_OBSERVED_BARS);
        this.w = new DisplayListener(getWindow(), (DisplayManager) getSystemService("display"), new DisplayInfoCallback() { // from class: com.lituty.megacraftpe.g0
            @Override // com.lituty.megacraftpe.DisplayInfoCallback
            public final void a(float f, float f2, String str) {
                MainActivity.this.SkinDecoderCallback(f, f2, str);
            }
        });
        PasswordField c0048l0 = new PasswordField(this, this);
        this.o = c0048l0;
        c0048l0.setSingleLine(true);
        this.o.setFocusableInTouchMode(true);
        this.o.setCursorVisible(false);
        this.o.setTextColor(0);
        this.o.setHighlightColor(0);
        int i = Build.VERSION.SDK_INT;
        if (i >= 26) {
            this.o.setImportantForAutofill(2);
        }
        if (i >= 33) {
            this.o.setAutoHandwritingEnabled(false);
        }
        if (i >= 21) {
            this.o.setShowSoftInputOnFocus(true);
        }
        this.o.setBackgroundColor(0);
        this.o.setPadding(0, 0, 0, 0);
        this.o.setVisibility(8);
        this.o.setImeOptions(268435462);
        float f = getResources().getDisplayMetrics().density;
        int iMax = Math.max(1, Math.round(48.0f * f));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(iMax, iMax, 49);
        layoutParams.topMargin = Math.round(f * 32.0f);
        addContentView(this.o, layoutParams);
        View decorView = getWindow().getDecorView();
        this.A = new FloatingInputController(getWindowManager(), decorView, this.o, layoutParams);
        this.y = new ImeGeometryWatcher(decorView, new ScreenHeightProvider() { // from class: com.lituty.megacraftpe.h0
            @Override // com.lituty.megacraftpe.ScreenHeightProvider
            public final int a() {
                return MainActivity.this.Q();
            }
        }, new ImeGeometryCallback() { // from class: com.lituty.megacraftpe.i0
            @Override // com.lituty.megacraftpe.ImeGeometryCallback
            public final void a(int i2, int i3, boolean z2) {
                MainActivity.this.R(i2, i3, z2);
            }
        });
        ImeController c0063x = new ImeController(getWindow(), this.o, (InputMethodManager) getSystemService("input_method"), new Runnable() { // from class: a.LocalReportServer
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.S();
            }
        });
        this.z = c0063x;
        if (this.u && decorView.hasWindowFocus()) {
            z = true;
        }
        c0063x.v(z);
        if (i >= 20) {
            decorView.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: a.r0
                @Override // android.view.View.OnApplyWindowInsetsListener
                public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                    return MainActivity.this.T(view, windowInsets);
                }
            });
        }
        this.o.addTextChangedListener(new TextChangeForwarder(this));
        this.o.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: a.p0
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i2, KeyEvent keyEvent) {
                return MainActivity.this.U(textView, i2, keyEvent);
            }
        });
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onDestroy() {
        synchronized (this) {
            try {
                this.t = true;
                LocalReportServer q0Var = this.i;
                if (q0Var != null) {
                    q0Var.close();
                }
                this.i = null;
            } catch (Throwable th) {
                throw th;
            }
        }
        i0();
        MulticastLockHelper c0026a0 = this.m;
        if (c0026a0 != null) {
            c0026a0.a();
        }
        WorldArchiveManager o0 = this.f;
        if (o0 != null) {
            o0.close();
        }
        PickerHelper u0Var = this.g;
        if (u0Var != null) {
            u0Var.f();
        }
        DownloadManager k0 = this.h;
        this.h = null;
        if (k0 != null) {
            k0.close();
        }
        ResourcePackDownloader n = this.j;
        this.j = null;
        if (n != null) {
            n.close();
        }
        SkinDownloader y = this.k;
        this.k = null;
        if (y != null) {
            y.close();
        }
        AssetInstaller c0 = this.l;
        this.l = null;
        if (c0 != null) {
            c0.close();
        }
        CommunityClient c0041i = this.e;
        this.e = null;
        if (c0041i != null) {
            c0041i.close();
        }
        InsetsMode();
        FloatingInputController c0045k = this.A;
        if (c0045k != null) {
            c0045k.a(false);
        }
        ImeController c0063x = this.z;
        if (c0063x != null) {
            c0063x.o();
        }
        ImeGeometryWatcher c0057r = this.y;
        if (c0057r != null) {
            c0057r.b();
        }
        int i = Build.VERSION.SDK_INT;
        if (i >= 20) {
            getWindow().getDecorView().setOnApplyWindowInsetsListener(null);
        }
        this.t = true;
        SystemUiController h = this.x;
        if (h != null) {
            h.h();
        }
        DisplayListener c0049m = this.w;
        if (c0049m != null) {
            c0049m.f(false);
        }
        this.s = false;
        if (i >= 33 && this.r != null) {
            getOnBackInvokedDispatcher().unregisterOnBackInvokedCallback(this.r);
        }
        super.onDestroy();
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onPause() {
        this.u = false;
        InputManager inputManager = this.b;
        if (inputManager != null) {
            inputManager.unregisterInputDeviceListener(this.c);
        }
        this.b = null;
        p0();
        i0();
        MulticastLockHelper c0026a0 = this.m;
        if (c0026a0 != null) {
            c0026a0.b(false);
        }
        SystemUiController h = this.x;
        if (h != null) {
            h.v(false);
        }
        ImeController c0063x = this.z;
        if (c0063x != null) {
            c0063x.v(false);
        }
        FloatingInputController c0045k = this.A;
        if (c0045k != null) {
            c0045k.a(true);
        }
        ImeGeometryWatcher c0057r = this.y;
        if (c0057r != null) {
            c0057r.e(false);
        }
        DisplayListener c0049m = this.w;
        if (c0049m != null) {
            c0049m.f(false);
        }
        this.v = false;
        if (Build.VERSION.SDK_INT >= 33 && this.r != null) {
            getOnBackInvokedDispatcher().unregisterOnBackInvokedCallback(this.r);
        }
        super.onPause();
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.u = true;
        InputManager inputManager = (InputManager) getSystemService("input");
        this.b = inputManager;
        if (inputManager != null) {
            inputManager.registerInputDeviceListener(this.c, null);
            k0();
        } else {
            nativeOnHardwareKeyboard(false);
        }
        p0();
        MulticastLockHelper c0026a0 = this.m;
        if (c0026a0 != null) {
            c0026a0.b(true);
        }
        SystemUiController h = this.x;
        if (h != null) {
            h.v(getWindow().getDecorView().hasWindowFocus());
        }
        n0();
        DisplayListener c0049m = this.w;
        if (c0049m != null) {
            c0049m.f(true);
        }
        j0();
        m0();
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        bundle.putInt("megacraft.pendingModImport", this.n);
        WorldArchiveManager o0 = this.f;
        if (o0 != null) {
            o0.r(bundle);
        }
        PickerHelper u0Var = this.g;
        if (u0Var != null) {
            u0Var.s(bundle);
        }
        super.onSaveInstanceState(bundle);
    }

    @Override // android.app.NativeActivity, android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        p0();
        if (!z) {
            SystemUiController h = this.x;
            if (h != null) {
                h.v(false);
            }
            n0();
            return;
        }
        SystemUiController h2 = this.x;
        if (h2 != null) {
            h2.v(this.u);
        }
        n0();
        DisplayListener c0049m = this.w;
        if (c0049m != null) {
            c0049m.a();
        }
        j0();
        m0();
    }

    public void openModReport(final String str) {
        runOnUiThread(new Runnable() { // from class: a.c0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.SkinDownloader(str);
            }
        });
    }

    public void pickGameKeyboard(String str, int i, int i2, int i3) {
        h0(str, i, i2, i3, true);
    }

    public void pickSkinImage() {
        runOnUiThread(new Runnable() { // from class: a.m0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.SkinDecoder();
            }
        });
    }

    public byte[] protocol113Crypto(int i, byte[] bArr) {
        try {
            return Protocol113Handshake.b(i, bArr);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public byte[] serverModPoll() {
        DownloadManager k0 = this.h;
        return k0 == null ? new byte[0] : k0.j();
    }

    public boolean serverModRequest(long j, String str) {
        DownloadManager k0 = this.h;
        return k0 != null && k0.m(j, str);
    }

    public void setGameFrameRate(final int i) {
        runOnUiThread(new Runnable() { // from class: a.j0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.b0(i);
            }
        });
    }

    public void setGamePointerCapture(final boolean z) {
        if (Build.VERSION.SDK_INT < 26) {
            return;
        }
        runOnUiThread(new Runnable() { // from class: a.e0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.c0(z);
            }
        });
    }

    public void setGameUiLanguage(String str) {
        if (str == null) {
            str = "en";
        }
        this.d = str;
    }

    public void setLanDiscovery(final boolean z) {
        runOnUiThread(new Runnable() { // from class: a.i0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.d0(z);
            }
        });
    }

    public void showGameKeyboard(String str, int i, int i2, int i3) {
        h0(str, i, i2, i3, false);
    }

    public void showSkinApplied() {
        runOnUiThread(new Runnable() { // from class: a.s0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.e0();
            }
        });
    }

    public void showSkinLoadError() {
        runOnUiThread(new Runnable() { // from class: a.g0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.f0();
            }
        });
    }

    @Override // android.app.NativeActivity, android.view.SurfaceHolder.Callback
    public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
        super.surfaceChanged(surfaceHolder, i, i2, i3);
        DisplayListener c0049m = this.w;
        if (c0049m != null) {
            c0049m.g(surfaceHolder.getSurface());
        }
    }

    @Override // android.app.NativeActivity, android.view.SurfaceHolder.Callback
    public void surfaceCreated(SurfaceHolder surfaceHolder) {
        super.surfaceCreated(surfaceHolder);
        DisplayListener c0049m = this.w;
        if (c0049m != null) {
            c0049m.g(surfaceHolder.getSurface());
        }
    }

    @Override // android.app.NativeActivity, android.view.SurfaceHolder.Callback
    public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        DisplayListener c0049m = this.w;
        if (c0049m != null) {
            c0049m.c(surfaceHolder.getSurface());
        }
        super.surfaceDestroyed(surfaceHolder);
    }

    public void vibrateBlockBreak() {
        runOnUiThread(new Runnable() { // from class: a.f0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.g0();
            }
        });
    }
}
