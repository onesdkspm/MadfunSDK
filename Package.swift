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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/AppAuth.xcframework.zip",
            checksum: "5b3f78448c6a6a7252083a5ae8bd23a979064834271fbfc33dcaf9fcfc4cd065"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/AppCheckCore.xcframework.zip",
            checksum: "3020a8797aac4fdbe284cf068094e03a241827090ea1638d97c88d3e36d930f1"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/AppsFlyerLib.xcframework.zip",
            checksum: "d4a52fadeeeaf6efff12913afe09c0e5b2f0371caaf55a3615b52d4c9acb67fd"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FBAEMKit.xcframework.zip",
            checksum: "83c7fd6bdcded64b08913878d91d7c071e1971a9ee2618eabe3fcf53db421200"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FBLPromises.xcframework.zip",
            checksum: "0c31ceb9d537f4a707261996a92d40f6f93554592c4a2f0076f9cf4c63033de3"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "11bebaf3a046ad70b7084b9405d60e1556c28ff03ab622af496c5bb040a1dae9"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FBSDKCoreKit.xcframework.zip",
            checksum: "ca92d7717c288f10e7ce5003f77123d1e1f6996f9e05c045d4dd3ffa995a8b98"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FBSDKLoginKit.xcframework.zip",
            checksum: "ba14f59f44376bc54a53ca3108cb811684da11450c7364dc43e813048f7b7ed0"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FBSDKShareKit.xcframework.zip",
            checksum: "e5e812ff46697c4e6d6f44ba70417fb9b255c83a7d03556e7d741b7913500bb8"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FirebaseAnalytics.xcframework.zip",
            checksum: "77c384768ddd57b83517442c1d4ad744ab621e28dd8b2e8bb83b38b2c719f10b"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FirebaseCore.xcframework.zip",
            checksum: "49d0e20332f6580404f2111a2a998999f6228272dcfcd14a1aa525877361214e"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FirebaseCoreInternal.xcframework.zip",
            checksum: "6ecabdfe461e13b5032cfa646c79df0432965ea1ce9642901bedbc17dc1ccd55"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FirebaseInstallations.xcframework.zip",
            checksum: "3db1d025726d38b552fc5ab13e81f3d5ecd855d795ff4548d44a235b1c1ac27d"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FirebaseMessaging.xcframework.zip",
            checksum: "ebc0f3cff8d1b7182de616ff87f28bfa1d6caedfc51ca9922745aa60b55d7cd8"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/FMDB.xcframework.zip",
            checksum: "a6726fbd2b6f92aac9779385a28421314883db222209cfd6bc95727b4e4f88cd"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "8dca60535849d6012bc37f1ebd27ee2e192aec0bb260e3bbbdcf5b306c066f96"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/GoogleAppMeasurement.xcframework.zip",
            checksum: "d22685e393f817e452569ff34767f5ff139e1867f38b8d8a824e13a175362af4"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "aa96ec2e223bbda1b1bd081d99d183ea3905078fc92246634a622b6a89473640"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/GoogleDataTransport.xcframework.zip",
            checksum: "6d66cc851eb28bb2cea451ee3a0b1cb36a7a9688ea5d4a1cf6a4212dba2f544e"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/GoogleSignIn.xcframework.zip",
            checksum: "09d8751092ca46257f23d9f90297baea8f982ecdb87ab299351bbbf52de0112c"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/GoogleUtilities.xcframework.zip",
            checksum: "57de70557ee602d1b04e371f3d0198bb9bedf930f58bbe114a9e383c40935e0a"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/GTMAppAuth.xcframework.zip",
            checksum: "595c40bbe9a41d90be7782f35c1cc311ea8191eebfec0e9b450094d7c61c05a4"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/GTMSessionFetcher.xcframework.zip",
            checksum: "97a77f43748a6f3a1376527b52d0534c790c74d55b5e3a960f8d60a515741f5f"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/KakaoCommon.xcframework.zip",
            checksum: "2513c68bf82982c90968da3532efb2865d356eb31ddfe1273caab064a095c1f6"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/KakaoLink.xcframework.zip",
            checksum: "2b1aacef098d4e649ac9f6ccfbd065b3d2be14ceec4ed0bb3cc534a9cd6a00b8"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/KakaoMessageTemplate.xcframework.zip",
            checksum: "1645d90147a625c4550ec6d870a24cb079bd6fb502768a1c909575c6c1273ac0"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/KakaoOpenSDK.xcframework.zip",
            checksum: "cbbd34702a296b9b98c26f83b2b871520df11a681a1529580487c1a1e66f1b66"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/Masonry.xcframework.zip",
            checksum: "bd4bad910b3363dd3112af0688941365a564b4ceb15d3468e15aa94d23ca802b"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/nanopb.xcframework.zip",
            checksum: "6ec338ba5b59132687e830149520d47fe736c030eecdb38315bbcddfb5efef22"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/NaverThirdPartyLogin.xcframework.zip",
            checksum: "5c9f1ded111316f419537ea635bae9245f1f082559903cc3746963caf8c1286a"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/onesdk_ios_ubee.xcframework.zip",
            checksum: "5dbe7aab9c8482eb9158b8e0c3de783370a3a5082299084553b96e82198f6276"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "56562a61e29cd768f006eacaec3d44f1eb960d35c174534e80428a49438ee7d0"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "513c4b6122118cccbe1dfa4b0fd5d0e5a1eb447e087241b1d0456d9b1cc0e6b9"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/OnesdkBaitianFramework.xcframework.zip",
            checksum: "326c8d22f2bf7a63e871890ca1be44e12be12aa526bb7fa823907cd08bf50672"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "2cca83b9044dda070b28338d853d474a64421512aac5b2a58fe4f3878940504e"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "457749ab5fd1f4f315e64a9616c1548003909aae63764afcdcef1666acef718f"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/OnesdkSeacommon.xcframework.zip",
            checksum: "c1985bfaec01e4274105bbc3b3d72dde9fc76b9a68ba6def0ae00340505b1c79"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/OtherPartySDKFramework.xcframework.zip",
            checksum: "07607ad3f876f05706b35e88aeb2db242cd02fc64dc152f5eefdb75dc1a378c4"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/Promises.xcframework.zip",
            checksum: "46d263327aa7624c82707aca99f64c5759cf52e4d874ebd137f3c755735f531e"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/RecaptchaInterop.xcframework.zip",
            checksum: "50e2881a558efc737431de45a8ecf74b576e981683ab69d1f9bc9907160c9fa8"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590610/UnityUbeejoyManager.xcframework.zip",
            checksum: "71117cf780a19fe95ed7dd4f4ba4772d81ed1aa9e059dcdc00b0d401835cb437"
        )
    ]
)
