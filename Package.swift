// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "MadfunSDK",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "MadfunSDK",
            targets: ["MadfunSDKWrapper"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.3"),
        .package(url: "https://github.com/onesdkspm/BTLoganManager.git", from: "2.0.4"),
        .package(url: "https://github.com/onesdkspm/BTWebViewKit.git", from: "2.0.3"),
        .package(url: "https://github.com/onesdkspm/BTSDKUIKitCore.git", from: "2.0.3"),
    ],
    targets: [
        // ========== Wrapper Target（统一管理系统依赖）==========
        .target(
            name: "MadfunSDKWrapper",
            dependencies: [
                .byName(name: "AppAuth"),
                .byName(name: "AppCheckCore"),
                .byName(name: "AppsFlyerLib"),
                .byName(name: "FBAEMKit"),
                .byName(name: "FBLPromises"),
                .byName(name: "FBSDKCoreKit_Basics"),
                .byName(name: "FBSDKCoreKit"),
                .byName(name: "FBSDKLoginKit"),
                .byName(name: "FBSDKShareKit"),
                .byName(name: "FirebaseAnalytics"),
                .byName(name: "FirebaseCore"),
                .byName(name: "FirebaseCoreInternal"),
                .byName(name: "FirebaseInstallations"),
                .byName(name: "FirebaseMessaging"),
                .byName(name: "FMDB"),
                .byName(name: "GoogleAdsOnDeviceConversion"),
                .byName(name: "GoogleAppMeasurement"),
                .byName(name: "GoogleAppMeasurementIdentitySupport"),
                .byName(name: "GoogleDataTransport"),
                .byName(name: "GoogleSignIn"),
                .byName(name: "GoogleUtilities"),
                .byName(name: "GTMAppAuth"),
                .byName(name: "GTMSessionFetcher"),
                .byName(name: "KakaoCommon"),
                .byName(name: "KakaoLink"),
                .byName(name: "KakaoMessageTemplate"),
                .byName(name: "KakaoOpenSDK"),
                .byName(name: "Masonry"),
                .byName(name: "nanopb"),
                .byName(name: "NaverThirdPartyLogin"),
                .byName(name: "onesdk_ios_ubee"),
                .byName(name: "onesdk_ios_ubkakao"),
                .byName(name: "onesdk_ios_ubwechat"),
                .byName(name: "OnesdkBaitianFramework"),
                .byName(name: "OnesdkFireBaseCloudMessage"),
                .byName(name: "OneSDKIAPHelperFramework"),
                .byName(name: "OnesdkSeacommon"),
                .byName(name: "OtherPartySDKFramework"),
                .byName(name: "Promises"),
                .byName(name: "RecaptchaInterop"),
                .byName(name: "UnityUbeejoyManager"),
                .product(name: "UnityBridge", package: "UnityBridge"),
                .product(name: "BTLoganManager", package: "BTLoganManager"),
                .product(name: "BTWebViewKit", package: "BTWebViewKit"),
                .product(name: "BTSDKUIKitCore", package: "BTSDKUIKitCore"),
            ],
            path: "MadfunSDKWrapper",
            linkerSettings: [
                // iOS 系统框架
                .linkedFramework("UIKit"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("OpenGLES"),
                .linkedFramework("OpenAL"),
                .linkedFramework("MediaPlayer"),
                .linkedFramework("Foundation"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CFNetwork"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreText"),
                .linkedFramework("MediaToolbox"),
                .linkedFramework("AdSupport"),
                .linkedFramework("JavaScriptCore"),
                .linkedFramework("ImageIO"),
                .linkedFramework("Security"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("Photos"),
                .linkedFramework("StoreKit"),
                .linkedFramework("WebKit"),
                .linkedFramework("SafariServices"),
                .linkedFramework("GameKit"),
                .linkedFramework("Accelerate"),
                .linkedFramework("Network"),
                .linkedFramework("AdServices"),
                
                // 系统库
                .linkedLibrary("sqlite3"),
                .linkedLibrary("c++"),
                .linkedLibrary("icucore"),
                .linkedLibrary("resolv"),
                .linkedLibrary("z"),
            ]
        ),
        
        // ========== Binary Frameworks ==========
        .binaryTarget(
            name: "AppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/AppAuth.xcframework.zip",
            checksum: "d7e425f4cd20f5c037dd0b4b0445467bcfc9dac56dc5f4c6bcc12393aef8c901"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/AppCheckCore.xcframework.zip",
            checksum: "602dfc156db6f84969123fb1e64da5b379ce68e23273d98753ffdd27acc05218"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/AppsFlyerLib.xcframework.zip",
            checksum: "2cb1fa32b5b6e6f32825a20ec2f48444f64c8f494c4eb68db488e1a409fdd141"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FBAEMKit.xcframework.zip",
            checksum: "03db72f04c11c5cf4a8066f322b25cae893b18bd16ef4c13f1baea82e8e72853"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FBLPromises.xcframework.zip",
            checksum: "75074ab2940d2853d2f1c3c2ed4fd9ee788737759a101be2efba16a1a7246dc9"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "cfaf0de16ec2f87fea5f8719f17dbeeb09e6826be733a0abf6cd941372019338"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FBSDKCoreKit.xcframework.zip",
            checksum: "606d2ae6c39cd0f9447cd2cf7f741c21da23e09baf0e9cac8cfde788fc1b11ba"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FBSDKLoginKit.xcframework.zip",
            checksum: "28f2e1b0a133ee154744d98c05fb54e6bc4dd29358802d69237e0b28d115201a"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FBSDKShareKit.xcframework.zip",
            checksum: "bac8cc1fa40f15100a48f01070df1053c1e84bd740fdcf4870aa7ebc01414efb"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FirebaseAnalytics.xcframework.zip",
            checksum: "1142abcbde1a8e46790657c506215d6bb838d8e416e74835a7d59a1431b39a2d"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FirebaseCore.xcframework.zip",
            checksum: "ea0d97944ebcfbeb98ad770443bc99d342dadd0365041fcb1a8e1c58e4c91e62"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FirebaseCoreInternal.xcframework.zip",
            checksum: "edb20b1067384702ccedc40fed7b39e342153d5b050bd82dfd5a148a31b851ca"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FirebaseInstallations.xcframework.zip",
            checksum: "7e85dd71858d9897b3a8279a7022d36aefe113a65c31d803e360c2cb019f8d1d"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FirebaseMessaging.xcframework.zip",
            checksum: "9d348775a73afd0aaabc3a87319c02728cd497fc883e6b28fc54ae250680ce48"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/FMDB.xcframework.zip",
            checksum: "f950e8cfcc1efdd5f217b81394471b15a55e5f135e4a345ac77721d217445c07"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "4a6894a8ff33ec89503ede82dd59bd77ad234631ca9fcb09601362a854abccf8"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/GoogleAppMeasurement.xcframework.zip",
            checksum: "e9aa37c74b18b6cb822a18ae0893a5e388967dd5b133c5d0e96cc076793474d2"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "21f0e69f4c89ba1f2570068c974a750493577904e940d60b71ac6bc4c73dd4ea"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/GoogleDataTransport.xcframework.zip",
            checksum: "8d1d275c66a0adada91216ece36565b93c991328ab33ed2aeb651745fdaed774"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/GoogleSignIn.xcframework.zip",
            checksum: "5f9ef0cfa3ef13a40506bcc4a5baa50dea864a48f3316fb08ef37ebc0bbcc646"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/GoogleUtilities.xcframework.zip",
            checksum: "6123c199eea9e9b576ae7eb13c7e30af8c93138a57f520bd43c89d23101df115"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/GTMAppAuth.xcframework.zip",
            checksum: "914a5bbb762d034cfc95887754cf79d4a89b0bf0e26519fe5f126397a29cecfb"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/GTMSessionFetcher.xcframework.zip",
            checksum: "f1f37bc82e3c3c4702917f401fb3400878bdf065d88430f13d4b2731235450a0"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/KakaoCommon.xcframework.zip",
            checksum: "0b0e90e81eb0242865067655cac5652d5c6c66c81cb2e0b409d7eb380d1e442f"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/KakaoLink.xcframework.zip",
            checksum: "8105cb3a96dfadd6542b014f350a4968830ef53bb516fc6b075dfd2336e2cc60"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/KakaoMessageTemplate.xcframework.zip",
            checksum: "6bb0e4262ecd21ff1ba031aa0b20db604c17a27f8ee4d178e551605f7972838e"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/KakaoOpenSDK.xcframework.zip",
            checksum: "ea1b4c75f6a9645e7966c6c16ead6aed94b83dc0fa7049faa71ee58e324137a3"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/Masonry.xcframework.zip",
            checksum: "fba6d602ba0a83afec81a092262fdb1b3593501ec01d11240f9e29a093288743"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/nanopb.xcframework.zip",
            checksum: "772d41a8bc1add9b4a1551264e75dc38f8a10dfe7b630af16d6f2e7d85d438bf"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/NaverThirdPartyLogin.xcframework.zip",
            checksum: "58f558ec562622a30b5ec52e5742d24ce13ec20a62ed3ddcce19a96bf1d52fe3"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/onesdk_ios_ubee.xcframework.zip",
            checksum: "c75b86fe51f246229130a7685cce5cbdce7ae1935f4d24523fa1ec40382c0efb"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "21616d28c154a7206149c70aa80bcb059031c3e8dcdf9326e45de64a52c6259a"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "eb768c7bf10308115f03a077bfe477bd296f5b1248b9db82df0f02af87ade752"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/OnesdkBaitianFramework.xcframework.zip",
            checksum: "6f2993fc22a47ec6d60bf879fa8bab46fe896cce5b93b4574dd05289fa60a13e"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "ccd05f8e15f53adc49a01d5dfee3d614684faa2a076f67ff3788151860dc394d"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "3ac4ab89cd5208c06c36b6a15efcc95d59fdee5b87205e09c045e5206ceec443"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/OnesdkSeacommon.xcframework.zip",
            checksum: "c733432ab014dd4fb6ca05d7b92aedf71263e7214fc66fd38483e8177d2ea813"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/OtherPartySDKFramework.xcframework.zip",
            checksum: "7cc13a041ee1a62fee58eb6cc9458cdce93bc0b0a3a6db5b8661c95fda417b64"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/Promises.xcframework.zip",
            checksum: "667d27b90fc3b08565bf18fcfa7594cf9c9fc00e6a522159979c5e2b73d36a49"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/RecaptchaInterop.xcframework.zip",
            checksum: "c092b2050943ed3380c420560e61f3ea56e5400bae40b06aef0f0f99b6e09de6"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594438/UnityUbeejoyManager.xcframework.zip",
            checksum: "b9e1a08083c9f8b8af1629c5207c536f310e6a5f07c07271541f55da3cd771a7"
        )
    ]
)
