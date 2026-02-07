plugins {
    id("com.android.application") version "8.11.1" apply false
    // Hata 1 Çözümü: 1.8.22 -> 2.2.20 yaptık
    id("org.jetbrains.kotlin.android") version "2.2.20" apply false
    
    // Hata 2 Çözümü: version "1.0.0" kısmını sildik
    id("dev.flutter.flutter-gradle-plugin") apply false
    
    id("com.google.gms.google-services") version "4.4.1" apply false
}
// Dosyanın alt kısımlarına dokunma...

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
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}