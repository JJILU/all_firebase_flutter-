plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.firebase_all_services"

    // Required by your plugins
    compileSdk = 36

    defaultConfig {
        applicationId = "com.example.firebase_all_services"

        // Flutter minimum supported SDK
        minSdk = flutter.minSdkVersion

        // Required by google_sign_in, image_picker, notifications
        targetSdk = 36

        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

repositories {
    google()
    mavenCentral()
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // Google Sign-In (required by google_sign_in Flutter plugin)
    implementation("com.google.android.gms:play-services-auth:20.7.0")
}
