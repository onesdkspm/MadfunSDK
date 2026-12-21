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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/AppAuth.xcframework.zip",
            checksum: "fc541cd342fbe099c8b885c1575a3163c615e146896cd28483e740b56f06abb8"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/AppCheckCore.xcframework.zip",
            checksum: "2bfd88b6cbfa81ae921f63c66e44d591028186dc8a0ecda50a41bdd3dd6c2741"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/AppsFlyerLib.xcframework.zip",
            checksum: "27a973522b67eb5c05d2044e67fe713a333fe327dc846d8b960b0661ed2ab918"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FBAEMKit.xcframework.zip",
            checksum: "e11194f2e54f8907c73808fd9d0ef62b4d7632f8694d6f029fb4aeeb06cbce32"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FBLPromises.xcframework.zip",
            checksum: "5a60e12df73049c017a4ec9d6d2ef5300ab59a656c0b46c4731af5fd4d37871e"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "6b1010982511c9087470bd40cedf724f589acb013d3e4134ba1407f92c732600"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FBSDKCoreKit.xcframework.zip",
            checksum: "cee97a1cbd368bdce2770d78ffbaf79ec305c01c9e53eec20f03cee68d26c83a"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FBSDKLoginKit.xcframework.zip",
            checksum: "0786572b448c4af34dfaede43117d12d68181a2ec80555dc3c230ef5875edc70"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FBSDKShareKit.xcframework.zip",
            checksum: "55812c8b743e7c46713511348e273cd2e55d90690acbe8a4e39ef1bbf2712847"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FirebaseAnalytics.xcframework.zip",
            checksum: "2085780672eec5ae12ee568907576785b1b1b05bed9f49c3ecd375fad0faf86b"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FirebaseCore.xcframework.zip",
            checksum: "cda84ce5b0770acb11cfe399dd9569de0326a5fa48cfbfecd85a51db12d18528"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FirebaseCoreInternal.xcframework.zip",
            checksum: "6d674983af5cd885660b209a5c60c9d6b7c5d1ae5e7088011d8a796a222b3573"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FirebaseInstallations.xcframework.zip",
            checksum: "07e6f730e137762719125e7af561b279493a14dab08d6d7b472c20dd91c752fe"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FirebaseMessaging.xcframework.zip",
            checksum: "511e82bd3756e0f642d9091ea5a751fd34eeab1c055cbeb4b98fbeac7a530044"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/FMDB.xcframework.zip",
            checksum: "d5ce2546907b9be161917e0859b2a483be1b93ed420522045564daa4fb29e7bc"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "45b2f4f77029986d3516435d80e0b1d5bd3fd6af7b7e3a95ef27465107b3870a"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/GoogleAppMeasurement.xcframework.zip",
            checksum: "c9fdbbdcfb4b15c6da68329edcaa93a5a7f32165a30eaf1eaeeec4f789fd82a3"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "e6c3d99f7dda5527b73ea30f4878b2f048afa249314e0280c0c87ed2191a2072"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/GoogleDataTransport.xcframework.zip",
            checksum: "bc7967e61003d02addbb62445de28685358e3b8e017e52dae0aa91c87190fa5e"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/GoogleSignIn.xcframework.zip",
            checksum: "ff52c1d28572fa834b4f134e04cb4f20aca8fd1b34447572a217c1e67d97e3fc"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/GoogleUtilities.xcframework.zip",
            checksum: "610b527d1eb9fd35c4b2704bab20e22af1c90323710779336c2d73434d41385c"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/GTMAppAuth.xcframework.zip",
            checksum: "1cc0001494d8837769dc74d0c99d46b0a28818af910654af5e5a1c2cef7e50dc"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/GTMSessionFetcher.xcframework.zip",
            checksum: "7990ae1ada04f8886b7a88b9a7f129bea1e051531e6c5873aa8ef0c294350472"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/KakaoCommon.xcframework.zip",
            checksum: "343574d59aa3e6cdd846e5db2d5999f5eca64504bd717703e98ae6d67633fd04"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/KakaoLink.xcframework.zip",
            checksum: "c5cf61f6bf95369e57707442ade26ddf1b7cff28edf30a42845c7acba97f6d8f"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/KakaoMessageTemplate.xcframework.zip",
            checksum: "80eedee230d34a8224ec8a19af7d75e549c90d13dbd67574f0342aeb8111e43c"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/KakaoOpenSDK.xcframework.zip",
            checksum: "3445e1f9d6ca92ead8e7d181858d9a17120b739fc997420a61d511b60b61de76"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/Masonry.xcframework.zip",
            checksum: "8273e615def59dcb2aa97bf7eb835f3c6a330f1bab5b6058c89cfffd49c8cb6e"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/nanopb.xcframework.zip",
            checksum: "17e2383890475a16500506ba68dd0e935fe39717ecb10026232cd822e653646e"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/NaverThirdPartyLogin.xcframework.zip",
            checksum: "d4e525a23605aa460210fe2a0932b2da071ff0c56d541481917b9f7d3d65b2d4"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/onesdk_ios_ubee.xcframework.zip",
            checksum: "8f223f41f2fe0d857c7642bfc908e7cd77dcbdea827fa36975739fea2fe09817"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "18eb63d20c9d7cded8add2b5e745783b95d37bd31aeb2780017048d4aee27cbb"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "5bd8563e21c3e7d9d4667dc8031ddccc75a3cd1ed3e68115ab833142a7f24019"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/OnesdkBaitianFramework.xcframework.zip",
            checksum: "3fd810a81061a779d6b39ac935ea558016ff71c0ba609c8d8a322f7ffd14cf2d"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "fdb0f29c4bb8100271999997c2dfda54d315126925a458ae9165b62f651b1c9f"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "52aa757d9a898113c9bbf52aa775f635df464ab8120965b229c2f1cef008e0a4"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/OnesdkSeacommon.xcframework.zip",
            checksum: "b080086c2bdc60e2e1e0fe8f3045792cab316839e16d3c3c4c28e4f35cd813a5"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/OtherPartySDKFramework.xcframework.zip",
            checksum: "e9e1534dc554d84c0910d0e101c048a787e7950b1f7049f8c64d0e6a20568ac0"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/Promises.xcframework.zip",
            checksum: "1aec21d83f6edd55e09e4b5d2b4fdcb99bb443e934d759ed27e743c569633c9c"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/RecaptchaInterop.xcframework.zip",
            checksum: "835569c02868a33fca8949d12de8d2c5166f43917017959c4e748c0830868971"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594390/UnityUbeejoyManager.xcframework.zip",
            checksum: "975529f37066273a19d43e86e04aedd596218b9a09ea0876364693c429ad2df3"
        )
    ]
)
