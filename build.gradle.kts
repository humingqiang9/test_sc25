plugins {
    kotlin("jvm") version "2.0.0"
    application
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.8.1")
    implementation("com.squareup.okhttp3:okhttp:4.12.0")
    implementation("org.jetbrains.kotlin:kotlin-stdlib:2.0.0")
}

application {
    mainClass.set("RealNetworkRequestKt")
}

tasks.jar {
    manifest {
        attributes["Main-Class"] = "RealNetworkRequestKt"
    }
    configurations["compileClasspath"].forEach { file: java.io.File ->
        from(zipTree(file.absoluteFile))
    }
}