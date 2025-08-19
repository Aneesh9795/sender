// Top-level build.gradle.kts (Project level)

plugins {
    // ⚡ Version specify mat karo, Flutter/Gradle apne hisaab se correct version lega
    id("com.android.application") apply false
    id("org.jetbrains.kotlin.android") apply false
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// ✅ Flutter ke build directory ko customize karna
val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
    evaluationDependsOn(":app")
}

// ✅ clean task DSL compliant
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
