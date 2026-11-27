// swift-tools-version:5.3

import PackageDescription

// Nightly CI refreshes these paths for the checked-out OpenCC release.
// BEGIN GENERATED OPENCC PATHS
let marisa = "deps/marisa-0.2.6"
let dartsHeaders = "deps/darts-clone"
let marisaExclusions = [
    "deps/marisa-0.2.6/AUTHORS",
    "deps/marisa-0.2.6/CMakeLists.txt",
    "deps/marisa-0.2.6/COPYING.md",
    "deps/marisa-0.2.6/README.md"
]
let coreSources = [
    "src/BinaryDict.cpp",
    "src/Conversion.cpp",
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
    "src/Segmentation.cpp",
    "src/SerializedValues.cpp",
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
