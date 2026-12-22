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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/AppAuth.xcframework.zip",
            checksum: "5cdcded5a3ad63f30d797182e9323ff2a77b4a26b2430f43ac7dc67f3d7143a8"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/AppCheckCore.xcframework.zip",
            checksum: "c9b0b4f04437764dea2ab274ddf69ab1b482e79cf73f579d1501da8221cdf8de"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/AppsFlyerLib.xcframework.zip",
            checksum: "bf97e131928a860738cd51bf66772ceab3f01937cb135643ba562c34ec3e82b8"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FBAEMKit.xcframework.zip",
            checksum: "50078c09b33c19d956d7ca94246c0e740104604d16026bd0ca6cf0ccb3136ff8"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FBLPromises.xcframework.zip",
            checksum: "5089be3764683a67296bb9387d0c4af284f0fda59b3991fed2255f7a89b5ea3d"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "731e109f8c33b831906e1f7388a76329bfbe656d8e53e71615cf32ff9e5275a4"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FBSDKCoreKit.xcframework.zip",
            checksum: "412f7aef812c22a9db4e9850d1a85d546061eed79fe3a7841a321f266021f585"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FBSDKLoginKit.xcframework.zip",
            checksum: "30955537c3e5ea7b3f5c0f261c80434de523e0b3c526004688409ee01983ce79"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FBSDKShareKit.xcframework.zip",
            checksum: "28f89fe556a771621c2df65bfc8be52397db12e32e28748d4971c02ab3fcc627"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FirebaseAnalytics.xcframework.zip",
            checksum: "b3ebcc48f832e00adeec3586f6317f564abf20e4a377104493d721269b67da98"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FirebaseCore.xcframework.zip",
            checksum: "ff1df52e1d89e96583d956c48c89104c0e7a12f5e4a1a4c9f30a8e85603114c2"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FirebaseCoreInternal.xcframework.zip",
            checksum: "e40eaf7525f3309b6f69dcaeb361da8ee1280dbef27670c10acf2238ce46534c"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FirebaseInstallations.xcframework.zip",
            checksum: "660a6577aa7e614ded7500900ee6e3d69d949fb1e54cabdf0f18e5aa087e6c2d"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FirebaseMessaging.xcframework.zip",
            checksum: "c728c063c00fd1b3d3cd502310403f6903e10858eec49157f29fc2d1fa4c1e53"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/FMDB.xcframework.zip",
            checksum: "fd473d9adfbd38954aa1b0a1a3ca6d90186ec3b60fd4666a7bcbd2e521a11f9f"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "6a30b3f475c021e159119c079ffe8750dafd244f287604401c0f9c8ef6bc9949"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/GoogleAppMeasurement.xcframework.zip",
            checksum: "7109ae2fdc3974c2f7c2ff6b59526888e3185f66fab0dd0c84eb7ee40d9a6eb9"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "a531cbf183fa75c282619eb12440994efc242f4b0f6e24154f54e66c5ab801f6"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/GoogleDataTransport.xcframework.zip",
            checksum: "6e6b73db8a3cf86ab0f22d4303518a0eab149de25ea2a7f771dfeb0c6318869f"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/GoogleSignIn.xcframework.zip",
            checksum: "a811035cea46ede95d86b96a726b30f46b83729da758d859d4715d20da96559e"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/GoogleUtilities.xcframework.zip",
            checksum: "990b2ec14eafcc063fd7a6ac7cc4fb9e9153a8d54d01bcee1436b530394f485f"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/GTMAppAuth.xcframework.zip",
            checksum: "587517caa96194295e9493b863d2f3d2ab46634f3622ef02cb65f6eedf3b82bc"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/GTMSessionFetcher.xcframework.zip",
            checksum: "a1eb1467cffb4d6400ef088c47d02fad8be6d881d8b05ecbdbcb0a6e267d9622"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/KakaoCommon.xcframework.zip",
            checksum: "936f103d4734655843d00e9051bd3272974957a7e889d1bd6982888f6ae821ec"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/KakaoLink.xcframework.zip",
            checksum: "807494669206f7126b41eae9335f4ce7dda663635af9c7093ada5c16ca7e0eff"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/KakaoMessageTemplate.xcframework.zip",
            checksum: "8b6105d0714f79f69c32ac6604be5fb7caadc05608792e80140e314e3678dd85"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/KakaoOpenSDK.xcframework.zip",
            checksum: "cfb5437499acecbe8cfcc0cd723b456651eeeed3c7c1aca2f765cef806ebe7dd"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/Masonry.xcframework.zip",
            checksum: "61f56506a0d6e684c651abd196132d41e3f3ab8690337678a18f3438bcdda9da"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/nanopb.xcframework.zip",
            checksum: "dcb2d60d45c9c14cb332eb4a584a62cb0df32d19a5418440973dd95eaa54cb63"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/NaverThirdPartyLogin.xcframework.zip",
            checksum: "98a9573f103b85febba1a685bd9c47d2dc1b92709e1150ff1d3e48580d0de74f"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/onesdk_ios_ubee.xcframework.zip",
            checksum: "b2ed0767d884034791a23a2e451f7afe757a53518c53fe65f89d8ce691c9c5d1"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "763949781643b15dc8fa554fa56dd6e76b9752a0cf7f23faa91444df6501c987"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "26e6420363378fd5549b2e22c5c7be2aecd25454536048df85c879e34f001e3a"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/OnesdkBaitianFramework.xcframework.zip",
            checksum: "f63c99332a4cc24a67fcef2b6d58e9237e5ef36a4f690a1877c308e98baae5f0"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "b8e5b6d0792b0c82f9c3ef5df63797874b316c3dac98f94b1f677edc50d73a0e"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "d58ae4ed8d3b4ed0d12dfc45e745f470bf6cfb91b9cf2e964782a6aa59c0c94e"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/OnesdkSeacommon.xcframework.zip",
            checksum: "af4ba77a2a03f6420352822f3aff8d3bc3c3b7e0d24d9f52f88661062ccde57a"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/OtherPartySDKFramework.xcframework.zip",
            checksum: "0fef66e2ecc06b95fa0212808740e511fc73e3351c85eb45258206bed66895ed"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/Promises.xcframework.zip",
            checksum: "c49f077c730d46f6aebffb5d13b6d473183db687389d659327e19c67ca4385fb"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/RecaptchaInterop.xcframework.zip",
            checksum: "156810207c68a55ac4072422b4c6f3ffe9ccf56409c165ac60249e2a8fdec754"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1594949/UnityUbeejoyManager.xcframework.zip",
            checksum: "f1f8deddf7491dcc956d7b9d65592ed0acf12035015f32603a9148f5931e80a8"
        )
    ]
)
