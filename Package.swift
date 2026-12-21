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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/AppAuth.xcframework.zip",
            checksum: "582f733f39b0393e1f9957ec8c658a8e55d20321abc3e88e92dc53947869612c"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/AppCheckCore.xcframework.zip",
            checksum: "9f3c8e151fc6ef133924246e2c4999e5752b972147846994bf50329587fa9043"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/AppsFlyerLib.xcframework.zip",
            checksum: "64bccf4cbe79dc7a7aa2a589c615086be8a8dd680ec0832aae98b89131546dbe"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FBAEMKit.xcframework.zip",
            checksum: "2bdaa361d61d4680b721182b8df3d77b93264d7ffa73e474b8e2bd2567387632"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FBLPromises.xcframework.zip",
            checksum: "d0ffdfa67126584e289a517ad5b84d9e0b2bec75d0f5970f3b718561d11432d6"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "85d57c3b47509bedc0ab6c671a7e7d58d3b689f3caa851781ec5f5e7dbe90612"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FBSDKCoreKit.xcframework.zip",
            checksum: "0f5ed8c12579c72b42dacfd270a77869d13d91fab0f0e1fa684a17824c56c52b"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FBSDKLoginKit.xcframework.zip",
            checksum: "9dbff432d2e99f8161c1a2aff68613b7a6c70719f75bd3cb927464a69c3d098f"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FBSDKShareKit.xcframework.zip",
            checksum: "663a4361f58d095553ff48629a2f7a99acc53199ba661a954f62463bd5f0682b"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FirebaseAnalytics.xcframework.zip",
            checksum: "410264c0e9d910504d067730cafb65a513a939e4dc53bce6ec5345b7bb6eaa14"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FirebaseCore.xcframework.zip",
            checksum: "7c997ef6d5d48ffe8c6794a3f34f7999353bce5a5a41f43060e51dadf5f71072"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FirebaseCoreInternal.xcframework.zip",
            checksum: "c75deb28da3b4d58e3fd996742e6d72d9dde08eaa007374f9eb011dc934a6535"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FirebaseInstallations.xcframework.zip",
            checksum: "e3cb8f51c5a87a15baac7f65ef3549c720cb94bda5be0f94785573ffc8ff7191"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FirebaseMessaging.xcframework.zip",
            checksum: "b7bc4f7db25768f99ca8cb41ba25aeb2a05a7020a678da5e201f9ab21795562d"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/FMDB.xcframework.zip",
            checksum: "cd2ebfd4e009023a4b4338b601172797bdca75197acae8dd77b9ffeaf3635776"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "c40f41385b498cf82cd9d18d77d8d00a119fa3d00e3f17dd5c22121752347d04"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/GoogleAppMeasurement.xcframework.zip",
            checksum: "465ea5d2d624c1cfb8a086827f1fcd38f8e2ffba4fd64c1197822c026150928e"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "065819c13ae0c771346b9ffa11fad7086fc9805dad36ff274c5924348082b865"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/GoogleDataTransport.xcframework.zip",
            checksum: "31de381321281711ba3641e4368c587a857f911bdabc6cecccebffaeda1076f1"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/GoogleSignIn.xcframework.zip",
            checksum: "1a7e2e7628436c8c4b9600a5d01b7cf7505afd6fce36a9375adca7c193cbefc9"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/GoogleUtilities.xcframework.zip",
            checksum: "64cb886ceaf4a20d4f4a9a7884bb9e1577ecb5ccdc90beb6e36a70173dad3383"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/GTMAppAuth.xcframework.zip",
            checksum: "6a862015eafb57ffc2933c0e7922af4cea8c019cf65d05253fa8260b11bc372b"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/GTMSessionFetcher.xcframework.zip",
            checksum: "5c875436e5c7f8a07903814b3e58533fb4ff7d376fc5dfad8de9ec9eb772edc1"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/KakaoCommon.xcframework.zip",
            checksum: "f4f35e35b9de9a16839f838fd9329fdc2c629b89b3331c198ad87412e17ce23e"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/KakaoLink.xcframework.zip",
            checksum: "2bd4bd999a1254a709bba8b7055a3b81701f6af0305247d6b0b74b8213910cb4"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/KakaoMessageTemplate.xcframework.zip",
            checksum: "cee937b7e6cf77a4e40f78163bd2b97d8f1f7e569df71e119bb217ac1ec37851"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/KakaoOpenSDK.xcframework.zip",
            checksum: "3eb75aef9c61382b52daf005360bf0f122261291030934a3e879484b40243ca7"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/Masonry.xcframework.zip",
            checksum: "5c149b84f8640c025aa5acc1e342e3320ca858e9812dd60843b42a321e956dd2"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/nanopb.xcframework.zip",
            checksum: "c94b079fda5e7aa9f02d58300dd19b66df8e5f17fc8e385ce6d8bed19a7f0f04"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/NaverThirdPartyLogin.xcframework.zip",
            checksum: "ac78ec8f5166cd998c43d0b2063132846c95baa312d2c0b14b7a924caf8830e1"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/onesdk_ios_ubee.xcframework.zip",
            checksum: "9f0bc660cd24dfc7e4e27527834382422ce819dee947eff1ace8fa967a8c70f7"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "c90e1b1e5bd216dd4044d8e82f8b773df22426087b58ac6cc4a80c865e291c93"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "97b6c8aba7ae35e130fdaacf874c9408c03fd411ab20fcd03ff6d868ad4f7906"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/OnesdkBaitianFramework.xcframework.zip",
            checksum: "08e7eedfc543178ff3d25a2228e31e125f0b37cdb3a41e9bf474c5f3672aff9c"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "d8c3b384cb216407482944e1dec08774eb01466caeecf0fb5e1ffe764e56cc9e"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "d8176442e75c7d9f4d50d059705e82c2a57fdf313004a35a76e40173daa7cac1"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/OnesdkSeacommon.xcframework.zip",
            checksum: "dd689bda4274cb94ebcdb8f7cc8dc624bf6907e2cb2cc35ac6ead62fc8eddcb9"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/OtherPartySDKFramework.xcframework.zip",
            checksum: "d7711333bba671941f93a3516fadfc656a9654046e67e4bb868da1da82df8b35"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/Promises.xcframework.zip",
            checksum: "05545db22b57841b842f79029d337a16454765aecca29a1d23e7becffab40ac5"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/RecaptchaInterop.xcframework.zip",
            checksum: "3f3897316750b65ff737230e1be6c73646cfa63963d2d302205f99e3448b407a"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594308/UnityUbeejoyManager.xcframework.zip",
            checksum: "6c4bdfbb19d9337d91c03fd123d49caf8be355a9f64c86c33c7d8460dbdae5e2"
        )
    ]
)
