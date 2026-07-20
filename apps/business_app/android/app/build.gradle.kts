plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

fun requiredEnvironment(name: String): String = System.getenv(name)
    ?.takeIf { it.isNotBlank() }
    ?: throw GradleException("Environment variable $name must be set and non-empty.")

val auth0Domain = requiredEnvironment("AUTH0_DOMAIN")
val auth0ClientId = requiredEnvironment("AUTH0_CLIENT_ID")
val apiBaseUrl = requiredEnvironment("API_BASE_URL")

android {
    namespace = "jp.example.fieldflow"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "jp.example.fieldflow"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    flavorDimensions += "environment"
    productFlavors {
        create("dev") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
            resValue("string", "app_name", "FieldFlow Dev")
            manifestPlaceholders["appIcon"] = "@drawable/ic_launcher_dev"
            buildConfigField("String", "APP_FLAVOR", "\"dev\"")
        }
        create("stg") {
            dimension = "environment"
            applicationIdSuffix = ".stg"
            resValue("string", "app_name", "FieldFlow Staging")
            manifestPlaceholders["appIcon"] = "@drawable/ic_launcher_stg"
            buildConfigField("String", "APP_FLAVOR", "\"stg\"")
        }
        create("prod") {
            dimension = "environment"
            resValue("string", "app_name", "FieldFlow")
            manifestPlaceholders["appIcon"] = "@drawable/ic_launcher_prod"
            buildConfigField("String", "APP_FLAVOR", "\"prod\"")
        }
    }

    buildFeatures {
        buildConfig = true
        resValues = true
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    defaultConfig {
        // Add the following line
        manifestPlaceholders += mapOf(
            "auth0Domain" to auth0Domain,
            "auth0Scheme" to "https"
        )
        buildConfigField("String", "AUTH0_DOMAIN", "\"$auth0Domain\"")
        buildConfigField("String", "AUTH0_CLIENT_ID", "\"$auth0ClientId\"")
        buildConfigField("String", "API_BASE_URL", "\"$apiBaseUrl\"")
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
