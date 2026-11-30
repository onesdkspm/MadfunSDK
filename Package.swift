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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/AppAuth.xcframework.zip",
            checksum: "e3e3b29ebe74c4e7533fbdad6b6d33621a13cbcb4aec93ae807150b8aac66521"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/AppCheckCore.xcframework.zip",
            checksum: "3e5709f55cad443584ec80e40a2e44e2efff549be8c9125cdb7860e937ffc9ec"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/AppsFlyerLib.xcframework.zip",
            checksum: "f0cb160dc6e85c95d571edfee36fe6f092612c852060dac78f01dbc34832ca73"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FBAEMKit.xcframework.zip",
            checksum: "24cb89bfdbaaa23b3a8330546e9f6145861960713161a0cfee0e0458dc8df784"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FBLPromises.xcframework.zip",
            checksum: "733794d06f21787398c9aa30a8bccdab68dffaecb8e905d7444a1e049f2d05fd"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "fb86496a8310aa136457358ca11e64e5956bc9d1477b7633537211f5637fcb4c"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FBSDKCoreKit.xcframework.zip",
            checksum: "55af85775ae3ccbacd0d34349a60e0f73b2df85194948826a69b70fc82424a20"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FBSDKLoginKit.xcframework.zip",
            checksum: "fedeed61481ef27bb1767b6159cc56fcfc688a6f52416679fb59c7793c36cadf"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FBSDKShareKit.xcframework.zip",
            checksum: "e71617841218de5b55a6320b0fef916ea220c8f404073d7c406aca6bfdb4c8b3"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FirebaseAnalytics.xcframework.zip",
            checksum: "2d285095a4c89e784804f015798774e82e5db56f3ba2b0183891a2a98c4b3238"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FirebaseCore.xcframework.zip",
            checksum: "c2a3bc3c742443937379ce0b24228bbc5569f008004a59bcb72b348f07afc3c4"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FirebaseCoreInternal.xcframework.zip",
            checksum: "251a767f41ea49080d1012e4a8c675b08959ddbde528ea61ef647f1def816074"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FirebaseInstallations.xcframework.zip",
            checksum: "07afdaffd5356ffa9e026f56dfa42ea28c4c12693fe3740745eee3e80d3e5b63"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FirebaseMessaging.xcframework.zip",
            checksum: "92dfaad5377c208837a31b8eb3a372b36f71ee8e275e5ea185b4a761baba1507"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/FMDB.xcframework.zip",
            checksum: "0adb665790298d575cb53aa70fcb286b86f0f1c706135cce0a9a7c672df87ffe"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "92b4e1ec076780cd071b6876c83ac9e3d908dfd0679ce7cb9de5429da5aa8cde"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/GoogleAppMeasurement.xcframework.zip",
            checksum: "ebefe304bca918d9923ba8a1a83b5df922c11e37bf42161f1471496e214df92d"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "5f587c951e395735a385f099f66e8d9c059e4f9311a27bc155adddfe3b95af1b"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/GoogleDataTransport.xcframework.zip",
            checksum: "80e13db9177a796e7078a5d8e817ac388118390fd12b96646fb1804676f7850c"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/GoogleSignIn.xcframework.zip",
            checksum: "7ea23b0dd54c1aee3a2154ef83871f40828dfc270c372926e1ae9323b9574629"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/GoogleUtilities.xcframework.zip",
            checksum: "1d5092f924e0075e4169653b08897030ca6736e386b4a06b31d80df2df972926"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/GTMAppAuth.xcframework.zip",
            checksum: "7e805fd0f3bb3cf22e6d9e682b94bbb4185e17997b9d703984a5f9b3aa494795"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/GTMSessionFetcher.xcframework.zip",
            checksum: "af42306fb73def77ed045cf741e1d154e6d8a39b1ab54106327326f4ecea0dbd"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/KakaoCommon.xcframework.zip",
            checksum: "6d87770072dc62d4c15a6d765998eafde7daed933d5a0ea29381750d69f78eb3"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/KakaoLink.xcframework.zip",
            checksum: "354a5548c4a527230976573ec8958b8ec51e5f0322cd5634056cfcb92933387e"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/KakaoMessageTemplate.xcframework.zip",
            checksum: "be032a768f61ee262de7d82b69f57a9d634d69e7c90e0844d7a737d65e22290e"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/KakaoOpenSDK.xcframework.zip",
            checksum: "d49fa071f596a4d10eba7201711cb58e25e6073036b82eaab377add531439f5d"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/Masonry.xcframework.zip",
            checksum: "bd36b35aeea68361e9a8950461bd41953cc3f9ad90f229c76d06931fdf914e31"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/nanopb.xcframework.zip",
            checksum: "e362d182d596faa04ec39b2a06ea1dad31c3f971ae19877d030e04b1b08321fb"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/NaverThirdPartyLogin.xcframework.zip",
            checksum: "ca7935ee5bfb62fea74db582333b94479b33186c561a437e18ec2974221ae20a"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/onesdk_ios_ubee.xcframework.zip",
            checksum: "fe8dd1a31bc5e23f3c4554b42cad4e92eebd32eb65dc56e7c7cb481905762639"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "dd18b8a5bc96bbe4ad10619d90afdb41cc3fc14ff46c69a5096c01404a9ea606"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "d3809cf67167673b1f5194a30775191810652a60a39e2e76cf6f596963c8c0c1"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/OnesdkBaitianFramework.xcframework.zip",
            checksum: "3016e8256d94170590bca7216c79b53b64f4f320fb60a6adc3e1815e3fc7eb5d"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "818bb4f5148ab7e1c0f7edd9a40566cfd43cacaea6f08296c2b4a1079fb69357"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "193475e7de852bb16e9f36ccd1ecd5c0a169262cc2f5ef5d8d73dde2d689e589"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/OnesdkSeacommon.xcframework.zip",
            checksum: "a0399b338d51c9eb860c5fb01721d569186e48705961cc0075c19cfc39df8862"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/OtherPartySDKFramework.xcframework.zip",
            checksum: "fde25752bad3e506b7c606db0a6beca4aba4784bd542ddf3b4edbfaea722055f"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/Promises.xcframework.zip",
            checksum: "4662f337905c6918fa483670fe358e14426c0222feebb3c2fd1732380cec5ed5"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/RecaptchaInterop.xcframework.zip",
            checksum: "83b51a7d6bbcf5077022e17d388df8926dce89c4a21c76c4b841c7615a584628"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6/UnityUbeejoyManager.xcframework.zip",
            checksum: "0645489b299d123849b85dd96749f1d515388da9260b86a89d4fbf385ca1c323"
        )
    ]
)
