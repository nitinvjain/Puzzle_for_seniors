import java.util.Properties

plugins {
    id("com.android.application")
    // Kotlin compilation is handled by AGP's built-in support
    // (android.builtInKotlin=true); the standalone org.jetbrains.kotlin.android
    // plugin is not compatible with AGP 9's new DSL.
    // The Flutter Gradle Plugin must be applied after the Android plugin.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(keystorePropertiesFile.inputStream())
}

android {
    namespace = "com.sidhant.puzzle"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    dependenciesInfo {
        // Disables dependency metadata when building APKs.
        includeInApk = false
        // Disables dependency metadata when building Android App Bundles.
        includeInBundle = false
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties.getProperty("keyAlias")
            keyPassword = keystoreProperties.getProperty("keyPassword")
            storeFile = keystoreProperties.getProperty("storeFile")?.let { prop -> file(prop) }
            storePassword = keystoreProperties.getProperty("storePassword")
        }
    }

    defaultConfig {
        // Moved out of upstream's namespace: two apps cannot share an id,
        // and this one identifies the install on every device that gets it.
        //
        // io.github.<user> rather than a reverse domain, because that is a
        // namespace NJ demonstrably controls -- in.nitinjain.* would be
        // claiming a domain. Change it if you own one.
        //
        // `namespace` above is deliberately left as upstream's: it is only
        // the package of the generated R class and MainActivity, invisible to
        // anyone using the app, and changing it means moving
        // kotlin/com/sidhant/puzzle/MainActivity.kt to match or the build
        // breaks. Not worth the risk for something no user ever sees.
        applicationId = "io.github.nitinvjain.fursatganj"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }

    packaging {
        dex.useLegacyPackaging = true
        jniLibs.useLegacyPackaging = true
    }
}

flutter {
    source = "../.."
}