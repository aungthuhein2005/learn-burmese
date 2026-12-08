// swift-tools-version:5.6
//
// Local copy of the ONNX Runtime Swift package (MIT), made because
// github.com/microsoft/onnxruntime-swift-package-manager was removed in Nov 2026
// and download.onnxruntime.ai stopped serving files.
//
// - objectivec/   Microsoft's Objective-C bindings, unmodified, from
//                 github.com/microsoft/onnxruntime at tag v1.20.0
//                 (commit c4fb724e810bb496165b9015c77f402727392933).
// - onnxruntime.xcframework   Microsoft's prebuilt runtime from the NuGet package
//                 Microsoft.ML.OnnxRuntime 1.20.0 (nuget.org, owner Microsoft),
//                 downloaded and checksum-verified by scripts/fetch_onnxruntime.sh.
//
// Package layout follows Microsoft's original Package.swift for 1.20.0.
import PackageDescription

let package = Package(
    name: "OnnxRuntime",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "onnxruntime",
                 type: .static,
                 targets: ["OnnxRuntimeBindings"]),
    ],
    targets: [
        .target(name: "OnnxRuntimeBindings",
                dependencies: ["onnxruntime"],
                path: "objectivec",
                exclude: ["ReadMe.md", "format_objc.sh",
                          "ort_checkpoint.mm",
                          "ort_checkpoint_internal.h",
                          "ort_training_session_internal.h",
                          "ort_training_session.mm",
                          "include/ort_checkpoint.h",
                          "include/ort_training_session.h",
                          "include/onnxruntime_training.h"],
                cxxSettings: [
                    .define("SPM_BUILD"),
                ]),
        .binaryTarget(name: "onnxruntime",
                      path: "onnxruntime.xcframework"),
    ],
    cxxLanguageStandard: .cxx17
)
