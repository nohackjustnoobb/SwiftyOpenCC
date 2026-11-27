// swift-tools-version:5.3

import PackageDescription

// Nightly CI refreshes these paths for the checked-out OpenCC release.
// BEGIN GENERATED OPENCC PATHS
let marisa = "deps/marisa-0.3.1"
let dartsHeaders = "deps/darts-clone-0.32h/include"
let marisaExclusions = [
    "deps/marisa-0.3.1/.clang-format",
    "deps/marisa-0.3.1/.clang-tidy",
    "deps/marisa-0.3.1/.github",
    "deps/marisa-0.3.1/.gitignore",
    "deps/marisa-0.3.1/AUTHORS",
    "deps/marisa-0.3.1/BUILD.bazel",
    "deps/marisa-0.3.1/CMakeLists.txt",
    "deps/marisa-0.3.1/CMakeLists.txt.upstream",
    "deps/marisa-0.3.1/COPYING.md",
    "deps/marisa-0.3.1/Marisa.cmake.in",
    "deps/marisa-0.3.1/README.md",
    "deps/marisa-0.3.1/VERSION",
    "deps/marisa-0.3.1/bindings",
    "deps/marisa-0.3.1/cmake",
    "deps/marisa-0.3.1/docs",
    "deps/marisa-0.3.1/marisa.pc.in",
    "deps/marisa-0.3.1/tests",
    "deps/marisa-0.3.1/tools"
]
let coreSources = [
    "src/BinaryDict.cpp",
    "src/Conversion.cpp",
    "src/ConversionAmbiguities.cpp",
    "src/ConversionCandidates.cpp",
    "src/ConversionChain.cpp",
    "src/Converter.cpp",
    "src/DartsDict.cpp",
    "src/Dict.cpp",
    "src/DictConverter.cpp",
    "src/DictEntry.cpp",
    "src/DictGroup.cpp",
    "src/Lexicon.cpp",
    "src/MarisaDict.cpp",
    "src/MaxMatchSegmentation.cpp",
    "src/PhraseExtract.cpp",
    "src/PipelineConverter.cpp",
    "src/PluginSegmentation.cpp",
    "src/PrefixMatch.cpp",
    "src/ResourceProvider.cpp",
    "src/Segmentation.cpp",
    "src/SerializableDict.cpp",
    "src/SerializedValues.cpp",
    "src/SingleStageConverter.cpp",
    "src/TextDict.cpp",
    "src/UTF8StringSlice.cpp",
    "src/UTF8Util.cpp"
]
// END GENERATED OPENCC PATHS

let package = Package(
    name: "SwiftyOpenCC",
    products: [
        .library(
            name: "OpenCC",
            targets: ["OpenCC"]),
    ],
    targets: [
        .target(
            name: "OpenCC",
            dependencies: ["copencc"],
            resources: [
                .copy("Dictionary")
            ]),
        .testTarget(
            name: "OpenCCTests",
            dependencies: ["OpenCC"],
            resources: [
                .copy("benchmark/zuozhuan.txt"),
                .copy("testcases"),
            ]),
        .target(
            name: "copencc",
            exclude: marisaExclusions,
            sources: ["source.cpp", marisa] + coreSources,
            cxxSettings: [
                .headerSearchPath("src"),
                .headerSearchPath(dartsHeaders),
                .headerSearchPath("\(marisa)/include"),
                .headerSearchPath("\(marisa)/lib"),
                .define("ENABLE_DARTS"),
            ]),
    ],
    cxxLanguageStandard: .cxx1z
)
