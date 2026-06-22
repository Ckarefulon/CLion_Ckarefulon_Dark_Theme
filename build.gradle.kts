plugins {
    id("java")
    id("org.jetbrains.intellij") version "1.17.4"
}
group = "com.ckarefulon"
version = "2.7.0"
repositories { mavenCentral() }
java { toolchain { languageVersion.set(JavaLanguageVersion.of(17)) } }
intellij {
    version.set("2024.3")
    type.set("CL")
    plugins.set(emptyList())
}
tasks {
    patchPluginXml { sinceBuild.set("243") }
    buildSearchableOptions { enabled = false }
}
