// swift-tools-version:6.2
import PackageDescription

let package = Package(
    name: "identikyc_ios_sdk",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        // Il prodotto che il cliente vedrà in Xcode
        .library(
            name: "IdentikycIOSSDK",
            targets: ["Flutter", "ios_sdk_wrapper"]
        )
    ],
    targets: [
        // Flutter binario da S3
        .binaryTarget(
            name: "Flutter",
            url:
                "https://cyberneid-repos.s3.us-east-2.amazonaws.com/swift-package-manager/Flutter.xcframework.zip",
            checksum: "5b40c4e88bc8a7d8b2edcb1db712e4a55f7e3e023444dd6229f1c89d4e4f0d86"
        ),
        // Il tuo wrapper binario da S3
        .binaryTarget(
            name: "ios_sdk_wrapper",
            url:
                "https://cyberneid-repos.s3.us-east-2.amazonaws.com/swift-package-manager/ios_sdk_wrapper-1.0.0.zip",
            checksum: "11c8c09560be2464b6b52fb623057cccab04b62a57262ad98340e9204193d763"
        ),
    ]
)
