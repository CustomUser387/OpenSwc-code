plugins {
    id("com.android.application")
}

android {
    namespace = "com.lituty.megacraftpe"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.lituty.megacraftpe"
        minSdk = 24
        targetSdk = 35
        versionCode = 403
        versionName = "0.4.2"
    }

    // Assets are read from the verbatim APK extraction so parity checks stay
    // exact. Native libraries come from src/main/jniLibs, built by
    // tools/build_native.ps1 from the Rust crate in native/.
    sourceSets {
        getByName("main") {
            assets.srcDir("../../original/assets")
        }
    }

    packagingOptions {
        jniLibs {
            useLegacyPackaging = true
        }
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = false
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}
