allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
// Some plugins (image_cropper 9) still compile against an older Android SDK,
// which the AndroidX libraries that Flutter 3.50 uses no longer accept. Only the
// SDK they compile against is raised; minSdk and targetSdk stay as they are.
subprojects {
    afterEvaluate {
        extensions.findByType(com.android.build.gradle.LibraryExtension::class.java)?.let { android ->
            val current = android.compileSdk ?: 0
            if (current < 36) {
                android.compileSdk = 36
            }
        }
    }
}
// file_picker 11 skips the Kotlin plugin under AGP 9, expecting built-in Kotlin,
// which this app turns off (android.builtInKotlin=false). Flutter does not add
// the plugin either, because file_picker's build file names it. Without this
// its Kotlin sources are not compiled and GeneratedPluginRegistrant fails.
subprojects {
    if (name == "file_picker") {
        pluginManager.withPlugin("com.android.library") {
            if (!pluginManager.hasPlugin("org.jetbrains.kotlin.android")) {
                pluginManager.apply("org.jetbrains.kotlin.android")
                extensions.configure<org.jetbrains.kotlin.gradle.dsl.KotlinAndroidProjectExtension> {
                    compilerOptions.jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
                }
            }
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
