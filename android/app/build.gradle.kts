plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android") // ✅ yeh latest DSL wala hai
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.sender"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"


    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11" // ✅ Direct string dena better hai
    }

    defaultConfig {
        applicationId = "com.example.sender"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false  // ⚡ optional, agar code shrinking nahi chahiye
            isShrinkResources = false // ⚡ disable karo, ya minify true karo
        }
    }

}

flutter {
    source = "../.."
}
