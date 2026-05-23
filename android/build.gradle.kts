// android/build.gradle.kts
plugins {
    // Apply Google Services plugin at project level (apply false = don't apply here, only in app module)
    id("com.google.gms.google-services") version "4.4.4" apply false
}

// Optional: Custom build directory (keep if you want, or remove)
val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.set(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.set(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}