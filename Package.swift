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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/AppAuth.xcframework.zip",
            checksum: "48614f5d09e4e49e40d0a70cdce2b3cbe50cf099a2f71a0336789bda5fb89e0b"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/AppCheckCore.xcframework.zip",
            checksum: "886f337623098621541c974ee8fb3388d423d1468b4b84f2c3a47813c5eab2a2"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/AppsFlyerLib.xcframework.zip",
            checksum: "9264ef095e3c55e347863c5936ce9d14e83cdf7e5e21e081abdce4bf6bf86144"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FBAEMKit.xcframework.zip",
            checksum: "32100ff8098b7d0c9b43e4b4b2ead4901418b4348e4bc0558104063bd822922c"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FBLPromises.xcframework.zip",
            checksum: "03d63cd73f815aaa04f5fddd4fec955dabef4f0b417dd4f5166a9552cfa24a49"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "c534f7a96540a9e8228ed399bb9dd770a37df262323265b42fe4781588167582"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FBSDKCoreKit.xcframework.zip",
            checksum: "15b9f81af1dd0b7d58f089c7cc43c54df013b351f3c0f6edda27b5418165dc99"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FBSDKLoginKit.xcframework.zip",
            checksum: "5fffd321c3e79f397a9075d3a4e379ab5090384324c289b7e055f8503fb683fb"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FBSDKShareKit.xcframework.zip",
            checksum: "6ecea0b2a653d5c309f8ab332dc00ce73c93454015839c309d240e205de3a5a9"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FirebaseAnalytics.xcframework.zip",
            checksum: "1c0960413fad5e200d9c0883ab4f57f9d1c0be08d19886a4888e302ebb3af4d5"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FirebaseCore.xcframework.zip",
            checksum: "6a2a5da754d9335475d2b6689b8460838005928c4824c9e0261a5a03c282a8f3"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FirebaseCoreInternal.xcframework.zip",
            checksum: "0b730ea710903e52f7bc19b98288441e1a9a80a4c9484c7316d66fd98439108e"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FirebaseInstallations.xcframework.zip",
            checksum: "28a2e8d6fb7ef8d6660fd245ac91faad84451565c0bcac7bd81a753d9b5b82f6"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FirebaseMessaging.xcframework.zip",
            checksum: "8bb3ee2dd4dd00a9ba1377fb8018e79d9c3789f26d6fa4b3a7f3ffb4c9631ecb"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/FMDB.xcframework.zip",
            checksum: "b45d6477267b9b171b14fa7b9fe0eda6187b4d59158e49bfe6ea9b0bb2fbae73"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "2bf7114ef051748ff0fe397bdb54e39cb048e7b2c2f3d95ee6bc1cae4bbada69"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/GoogleAppMeasurement.xcframework.zip",
            checksum: "aa65caa9eb03cf3d2ec0879d9e498679914376eb04537c2feff35bea4f812768"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "6eb7aa2e64a4bbf34609f63cddaa9855ee30f0fd802b16eeb3cc47b86ec82247"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/GoogleDataTransport.xcframework.zip",
            checksum: "ff3550fa5e85f96350a895d7008d894f533766279ade5e3f462e10d851a50780"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/GoogleSignIn.xcframework.zip",
            checksum: "38698d08f264a536c6082ce3db23f72d537b14bd0ce456891d769fb7b8c08239"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/GoogleUtilities.xcframework.zip",
            checksum: "66dbd9dcbc32faaaf04e7498b47baf15dceda0938e2c0f20e0330e4ab24660fd"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/GTMAppAuth.xcframework.zip",
            checksum: "28f60e49252f8934be7c5bfd7ad711ac9e919c2c7b522d379bf0fefa7a39edde"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/GTMSessionFetcher.xcframework.zip",
            checksum: "3905e63c0f4aff6c3c6b23d213ec7bfc403cee0dd02638ad4b364d43d16b5ea2"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/KakaoCommon.xcframework.zip",
            checksum: "40f392f5346e20d9c097485dac49a646625b35c49c8ea6cf7f9a1a944d22a6d9"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/KakaoLink.xcframework.zip",
            checksum: "96b5579af35c834871cae2860724897717fd5cb56d4bded69eb02368f135ac3e"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/KakaoMessageTemplate.xcframework.zip",
            checksum: "a1b4b4aa083f3f969f232fad3348783b10a3536d1ed545430c90db050583136d"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/KakaoOpenSDK.xcframework.zip",
            checksum: "d5428e3793a953b2e09270db28dc00a5dd3fb8b855f6e14f923cb6a4a50bb837"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/Masonry.xcframework.zip",
            checksum: "89d95d79a068480d5da93b7ef4443cd0f36ea74b4bf1471db17001c0624f1d01"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/nanopb.xcframework.zip",
            checksum: "a955cd2c384baf7d454fa8716c2c11c18723f707d5da6a44a84452b0a557bf47"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/NaverThirdPartyLogin.xcframework.zip",
            checksum: "ceb89e6652e962b31d9785849f0a47d3811915974feca03b6c6958a0d5df8bf3"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/onesdk_ios_ubee.xcframework.zip",
            checksum: "2ca649da745ab1e3c8459018a2c5da77f3678d29df7d8bae27816e43332ffa93"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "b42a61481d66ab162fc48feac658eba2fa2d2f8a1e46fb3498e0ab3878162322"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "d115cb51afcb09598a2fe31e606561f6ad01f740968cf4a6efb769d95762b475"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/OnesdkBaitianFramework.xcframework.zip",
            checksum: "b0ad752b9f0cdfb4774185a69ad91c743d81053aecb62cb7ce4c93e0dc7b5b27"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "8d5a12f1de732dda201d3135508ad6cee637500291170f7c02ef4f30cd76d555"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "684edac9955b2d31fce38ad1a81138ccaf6fce3affef5716fe5608371ef1fc9b"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/OnesdkSeacommon.xcframework.zip",
            checksum: "b6e825407f580836b500c9811828abc32d4a33164c05b81367af9d78e289d6e7"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/OtherPartySDKFramework.xcframework.zip",
            checksum: "5a479d33ee525ffa42037cc62723859e16418706dd8560b7ff6e4606d9a8332f"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/Promises.xcframework.zip",
            checksum: "d5f1da37a02c0ebd13dd8d1f31991f2d7b6594dc34893c8c5b60b3be533b017b"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/RecaptchaInterop.xcframework.zip",
            checksum: "3a4a06d381855dab848a586422b110d4a8bd434fab8982a4d5752cb02dcb8861"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7/UnityUbeejoyManager.xcframework.zip",
            checksum: "ce718ba91c5c451c947bea2d6f64d6cdaa4417dd42f9c509fe1af6404e663113"
        )
    ]
)
