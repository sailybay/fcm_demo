plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.fcm_demo"
    compileSdk = 36              

    defaultConfig {
        applicationId = "com.example.fcm_demo"
        minSdk = flutter.minSdkVersion
        targetSdk = 36             
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = "1.8"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:32.2.2"))
    implementation("com.google.firebase:firebase-messaging")

    // 🔹 обновили до версии 2.1.4+
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
