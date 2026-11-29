# Java recovery notes (MegaCraft 0.4.2)

## Scope and guarantees

This document records the repair of the JADX-derived Java layer under
`android/app/src/main/java`. The pristine JADX output in `recovered/java` was
**not modified**; all Java changes described here live only in the derived
tree. No files were changed under `native/**`, `original/**`,
`android/app/src/main/assets/**`, `android/app/src/main/jniLibs/**`, or the
pre-existing coverage/engine/nightly docs.

The Android identity is unchanged:

- `namespace = "com.lituty.megacraftpe"`
- `applicationId = "com.lituty.megacraftpe"`
- `versionCode = 403`
- `versionName = "0.4.2"`

`MainActivity` remains `public class MainActivity extends NativeActivity`,
keeps `System.loadLibrary("megacraftpe")`, and keeps the source-verified JNI
surface exactly:

```java
public static native void nativeOnBackPressed(int i);
public static native void nativeOnButtonAudioFocus(boolean z, boolean z2);
public static native void nativeOnDisplayInfo(float f, float f2, String str);
public static native void nativeOnHardwareKeyboard(boolean z);
public static native void nativeOnImeGeometry(int i, int i2, boolean z);
public static native void nativeOnInputDone(int i);
public static native void nativeOnSkinPicked(String str);
public static native void nativeOnSkinPixels(int[] iArr, int i, int i2);
public static native void nativeOnTextChanged(String str, int i);
```

> The supplied JNI list in the task brief used a different skin callback name.
> The names above are the nine `nativeOn*` declarations actually present in the
> recovered `MainActivity.java` and were preserved verbatim.

All 102 JADX sources from `recovered/java/sources` were copied into the derived
tree, including the generated `a` package. The derived tree still contains 102
Java files and no `??` placeholders remain.

## Baseline

The untouched JADX sources did not compile. Compiling them with the same javac
setup used below produced **33 syntax errors caused by 11 `??` placeholder
tokens**. JADX also emitted many warnings about duplicated blocks, broken
`finally` regions, and synthetic bridge classes.

`tools/repair_java.py` was run once against the derived tree:

```text
python tools/repair_java.py
repaired 33 JADX placeholder(s)
```

The script is idempotent; a second run reports zero repairs. Placeholder types
were inferred from call sites rather than guessed. Representative verified
mappings:

| Placeholder group | Inferred type | Evidence |
|---|---|---|
| `C0041i` `r2`, `r4`–`r8` | `HttpURLConnection` / `HttpsURLConnection` | assigned from `url.openConnection()`, passed to request-header helpers |
| `C0041i` `r13`–`r16` | `File` | `isFile()`, `length()`, temp-file/cache paths |
| `C0032d0` `r2` | `File` | mod ZIP/archive path handling |

## Repair workflow and exact commands

Because the workspace path contains Cyrillic characters and javac argument
files were unreliable on that path, iterative compilation used an ASCII mirror
at `C:\Temp\opencode\work-java`. Scripts used during iteration
(`repair_pass1.py` … `repair_pass11.py`) were scratch helpers in
`C:\Temp\opencode`; only `tools/repair_java.py` was kept in the repository.

Final javac invocation (encoded in `C:\Temp\opencode\run_javac.cmd`):

```bat
"C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot\bin\javac.exe" ^
  -source 8 -target 8 -nowarn -proc:none -Xmaxerrs 1000 ^
  -classpath C:\Temp\opencode\tools\android-sdk\platforms\android-35\android.jar ^
  -d C:\Temp\opencode\javac-app-out ^
  @C:\Temp\opencode\javac-app-args.txt
```

Helper loop:

```bat
cmd /c C:\Temp\opencode\run_javac.cmd
python C:\Temp\opencode\parse_errors.py
```

Error counts during the repair (compact log produced by `parse_errors.py`):

| Stage | javac errors |
|---|---:|
| Pristine JADX sources | 33 syntax errors |
| After `tools/repair_java.py` | 181 |
| After pass 1 (inner-class/exception/visibility repairs) | 20 |
| After passes 2–11 | 1–9 at a time, decreasing |
| Final repaired tree | **0** |

The final `C:\Temp\opencode\errors_compact.txt` was empty, confirming a clean
javac compile. The repaired tree was then copied back to
`android/app/src/main/java`.

### What the mechanical repairs changed

- Rewrote broken JADX inner-class references such as `this.fNN.` to
  `Outer.this.` where the field belonged to the enclosing instance.
- Added missing declarations for leaked `th` / `e` temporaries and renamed
  shadowed exception locals so cleanup blocks remained valid.
- Corrected inferred primitive types (`c3` → `boolean`; two `char` flags in the
  community client → `boolean`) and raw generics (`Map<Long, X>`,
  `SortedMap<String, String>`).
- Widened package-private visibility for named members referenced from other
  recovered classes; `MainActivity`, the JNI methods, and Android identity were
  left alone.
- Added `throws NoSuchAlgorithmException` to the request signer and widened a
  few internal helpers to `GeneralSecurityException` / `IOException` where the
  caller could handle them.
- Repaired duplicated JADX `finally` blocks: removed dead rethrows and cleanup
  assignments, restored missing local initializers and fall-through returns.
- Wrapped checked exceptions thrown from `Runnable` / `Callable` bodies in
  `RuntimeException` so the original Java/JNI-facing signatures stayed intact.
- Declared `IOException` on the `SSLSocketFactory.createSocket` overrides and
  on the local connection factory paths where JDK signatures require it.

None of these edits change native code, assets, manifest identity, or library
loading.

## Meaningful class names

A lexer-aware rename pass was applied to the repaired tree. String and
character literals were explicitly excluded, so protocol headers such as
`"X-MegaCraft-Signature"` and regex ranges such as `[a-fA-F0-9]` remained
byte-for-byte unchanged. The first naive regex pass was discarded after it was
observed to corrupt those literals.

Requested example names are present:

- `AssetInstaller` (music-asset download/install queue)
- `DownloadManager` (community mod chunk downloader)
- `ModStorage` (local community-mods store)
- `DisplayListener` (`DisplayManager.DisplayListener`)
- `InputDeviceListener` (`InputManager.InputDeviceListener`)
- `PasswordField` (game input `EditText` with custom `InputConnection`)
- `PickerHelper` (SAF mod-file import/export helper)

### Application class rename map

| JADX name | New name | Inferred behavior |
|---|---|---|
| `AbstractC0043j` | `RequestSigner` | SHA-256/HMAC request headers (`X-MegaCraft-Time`, `Nonce`, `Signature`) |
| `AbstractC0054o0` | `BrowserLauncher` | Opens browsable URLs, prefers Chrome |
| `AbstractC0062w` | `ImeFocusHelper` | Requests IME focus for an `EditText` |
| `B0` | `MusicConnectionFactory` | Injectable HTTPS connection source for music downloads |
| `C0` | `AssetInstaller` | Downloads/verifies/installs vanilla music assets |
| `C0026a0` | `MulticastLockHelper` | Acquires/releases Wi-Fi multicast lock |
| `C0028b0` | `LegacyCrypto` | Legacy AES/RSA protocol codec |
| `C0032d0` | `ModStorage` | Validates, stores, lists, and imports community mod archives |
| `C0041i` | `CommunityClient` | Community API/forum/mod metadata client and upload queue |
| `C0045k` | `FloatingInputController` | Moves the input field into/exit from a `WindowManager` overlay |
| `C0046k0` | `InputDeviceListener` | Forwards hardware keyboard/input-device changes |
| `C0048l0` | `PasswordField` | Custom `EditText` / `InputConnection` for game text entry |
| `C0049m` | `DisplayListener` | Tracks display size/refresh-rate changes |
| `C0050m0` | `TextChangeForwarder` | `TextWatcher` bridge for text updates |
| `C0052n0` | `PasswordMaskTransformation` | Masks entered characters |
| `C0053o` | `InsetAnimationCallback` | Window-inset animation callback |
| `C0057r` | `ImeGeometryWatcher` | Computes visible IME height/geometry |
| `C0063x` | `ImeController` | Schedules IME show/pick/restart behavior |
| `C0064y` | `PasswordMaskSequence` | `CharSequence` view that renders bullets |
| `D0` | `RuntimeVerifier` | Matches trusted runtime IDs/hashes |
| `E0` | `Protocol113LoginChain` | Builds the protocol 113 JWT-style login chain |
| `EnumC0061v` | `ImeRequestType` | `SHOW` / `PICK` IME request states |
| `F` | `InsetsControllerListener` | Adapts legacy/new insets-controller behavior |
| `F0` | `ProfileCodec` | Base64/URL-safe codec, device identity, ES384 login signing |
| `G` | `InsetsMode` | Fullscreen/insets implementation mode enum |
| `G0` | `AesCipher` | AES/CFB8 and AES/ECB block cipher wrapper |
| `H` | `SystemUiController` | Fullscreen/system-UI visibility controller |
| `H0` | `Protocol113Handshake` | ECDH handshake and encrypted protocol 113 packets |
| `InterfaceC0039h` | `InputStreamSource` | Supplies an `InputStream` to the community client |
| `InterfaceC0047l` | `DisplayInfoCallback` | Receives `(width, height, refreshRate)` |
| `InterfaceC0055p` | `ImeGeometryCallback` | Receives `(height, visibleHeight, visible)` |
| `InterfaceC0056q` | `ScreenHeightProvider` | Supplies screen height for geometry math |
| `K0` | `DownloadManager` | Handshake, chunked download, verification, and install of community mods |
| `M` | `TlsSocketFactory` | Restricts sockets to TLS 1.3/1.2 |
| `N` | `ResourcePackDownloader` | Downloads and installs Java-server resource packs |
| `O0` | `WorldArchiveManager` | Imports/exports McRegion/Anvil world ZIPs via SAF |
| `q0` | `LocalReportServer` | Loopback HTTP server for mod error reports |
| `RunnableC0060u` | `ImeShowRunnable` | Delayed IME show/pick runnable |
| `t0` | `FileExchangeRequest` | Parsed local mod-file import/export request |
| `u0` | `PickerHelper` | SAF picker, MediaStore copy, and result reporting for mod files |
| `V` | `SkinDecoderCallback` | Decodes skin bytes into native pixels |
| `ViewOnAttachStateChangeListenerC0059t` | `ViewAttachStateListener` | View attach/detach bridge |
| `W` | `HttpsConnectionFactory` | Injectable HTTPS connection source for skins |
| `X` | `SkinDownloadState` | Mutable skin request state holder |
| `Y` | `SkinDownloader` | Mojang profile/skin lookup, download, cache |
| `Z` | `SkinDecoder` | Bitmap → RGBA byte[] decoder |

`MainActivity` was deliberately not renamed. The Android-generated `R` class
was also kept as `R`.

The 54 generated classes in package `a` are empty synthetic bridge stubs (only
`J` contains a single bridge cast). They were renamed mechanically to
`Synthetic<OriginalName>` (for example, `a.J` → `a.SyntheticJ`,
`a.AbstractC0000a` → `a.SyntheticAbstractC0000a`). No behavior was inferred or
invented for them.

## Verification

### javac

```text
javac 17.0.21.1, -source 8 -target 8, android.jar API 35
result: 0 errors
```

### Gradle: release Java compile (authoritative)

Environment:

```powershell
$env:ANDROID_HOME='C:\Temp\opencode\tools\android-sdk'
$env:ANDROID_SDK_ROOT=$env:ANDROID_HOME
```

Command and result:

```bat
cmd /c "C:\Temp\opencode\tools\gradle\gradle-8.9\bin\gradle.bat --offline --no-daemon --console=plain --rerun-tasks :app:compileReleaseJavaWithJavac > C:\Temp\opencode\gradle_compile_cmd.log 2>&1"
EXIT=0
```

Relevant output:

```text
> Task :app:compileReleaseJavaWithJavac
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

BUILD SUCCESSFUL in 27s
13 actionable tasks: 13 executed
```

A prior non-forced invocation reported `UP-TO-DATE`; `--rerun-tasks` was used
so the result above reflects a real compile of the final sources.

### Gradle: `assembleRelease` (unrelated failure)

```bat
cmd /c "C:\Temp\opencode\tools\gradle\gradle-8.9\bin\gradle.bat --offline --no-daemon --console=plain assembleRelease > C:\Temp\opencode\gradle_assemble.log 2>&1"
EXIT=1
```

Failure:

```text
> Task :app:lintVitalAnalyzeRelease FAILED

Could not resolve all files for configuration ':app:detachedConfiguration1'.
   > Could not resolve com.android.tools.lint:lint-gradle:31.7.3.
     > No cached version of com.android.tools.lint:lint-gradle:31.7.3
       available for offline mode.
```

This is a missing offline lint dependency, not a Java compilation failure.
`:app:compileReleaseJavaWithJavac` completed successfully immediately before
`lintVitalAnalyzeRelease`. The build also reports the pre-existing
`android.overridePathCheck` experimental warning and an AGP warning about
`android:extractNativeLibs` in `AndroidManifest.xml`; neither was introduced by
this repair.

No assemble was run online, and no native, manifest, asset, or library changes
were made to work around the lint dependency gap.

## Limitations and honesty notes

- These are decompiled sources, not reconstructed original sources. Names and
  behavior descriptions are inferred from JADX output, call sites, constants,
  and Android APIs. This is **not** a claim of 1:1 source equivalence with the
  original upstream project.
- Several JADX `try`/`finally` regions were structurally invalid. Where control
  flow could not be recovered faithfully, dead cleanup was removed and checked
  throwables were wrapped or narrowed so the surrounding Java contracts
  remained stable. Runtime edge-case behavior in those few paths should be
  rechecked against native integration tests.
- Some raw collections remain raw where JADX erased the type and no call site
  made the generic argument unambiguous. These compile but are not fully
  typed.
- Public/JNI-facing signatures were preserved; a handful of internal helpers
  now declare broader checked exceptions or wrap them in `RuntimeException`.
- The package-`a` bridge stubs were renamed but have no recoverable behavior;
  their new names are descriptive only.
- Git was not available on the repair agent's `PATH`, so status verification and
  the P6 commit were performed by the main session after the full build pipeline
  succeeded.
