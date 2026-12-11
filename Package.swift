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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/AppAuth.xcframework.zip",
            checksum: "7a28984fe61110b510d795b7c8541f4f457772dc182462dbf436da252a6c99c6"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/AppCheckCore.xcframework.zip",
            checksum: "25f310f5f0c87d0c8c6fe16e2bb68a723005fd617ccbc8c230eb54fc32ec779c"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/AppsFlyerLib.xcframework.zip",
            checksum: "208b3a8c0f1887d1e3b8279f035b33bd90106bf78f37962daffd52658a7dc018"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FBAEMKit.xcframework.zip",
            checksum: "3fb52057a06965215cdf24d074413ae9f1a5abd6b7b02af59c0b9db80dd7c10d"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FBLPromises.xcframework.zip",
            checksum: "f4371b83ade2241adc67003b8771c2fc0673230476103f9d37b081069fc28ae7"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "6cdaa118e8a58e20cfb94964838a808e91fa69cbf8007c36c94153902ae69b5f"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FBSDKCoreKit.xcframework.zip",
            checksum: "0c04fb99a9cccf752ac64af0b109641706bb5e5eaa4388c53cb309beb39633d5"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FBSDKLoginKit.xcframework.zip",
            checksum: "b89b6aa8243aba9850a4948d8111c34df56ee725a3c1ef6175ed997bd2b528c2"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FBSDKShareKit.xcframework.zip",
            checksum: "4e289054610a48b149e46960ff50d6c98053691d0fa1d5c3706a17b46e0bfe40"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FirebaseAnalytics.xcframework.zip",
            checksum: "7d9101345fa578545ff457884f4450157d3a92ad95a230f75712ee3da4432aad"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FirebaseCore.xcframework.zip",
            checksum: "3aee70e928816e63a2896af7080a4ee44cdd08878dfae9b7359d9276d61929fc"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FirebaseCoreInternal.xcframework.zip",
            checksum: "cceb69657690fa6a690bf4666699e7c236fdf14f9e0132f7904f00980412b73a"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FirebaseInstallations.xcframework.zip",
            checksum: "4324f61f14fa22478f2bdfc8688cedfaa14294fd828338f6d2756efa1ffd2b8c"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FirebaseMessaging.xcframework.zip",
            checksum: "1a801bce9186e13806ba001b033e38f0b52673553bbd71cb0d94caf0d031c688"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/FMDB.xcframework.zip",
            checksum: "cf3b8e7a288075adbbeaa89414eb64cf99381a030927a28f8aa4416882472bbf"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "770ee472ae9bca4928917166bc60de6b078378f02c2e1b57b8a85702e806ef95"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/GoogleAppMeasurement.xcframework.zip",
            checksum: "d29e9502c604f5e174637439efebe2879315c4e575ab382fee8467e08b8f0a9c"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "363b574fad39dfe673b173fa76154e57777adf4827bfa83253d3156ffe32218f"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/GoogleDataTransport.xcframework.zip",
            checksum: "eb18637ffc2ded395098fd56ec5099b41fe8b1778ac739cfc13ae74040804df2"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/GoogleSignIn.xcframework.zip",
            checksum: "072b7aa56341f28e90ea493b86d91d706d2607ff31e47501183b48291a54c50a"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/GoogleUtilities.xcframework.zip",
            checksum: "e195e8d572e8fd2768f1a92c1e4830f17f0e7b51a936f7364cea3e4202d4d920"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/GTMAppAuth.xcframework.zip",
            checksum: "a2de32717afbee7719d4c4ae8008ea28da55dde5d22f4d3ad5c3298c8f57263a"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/GTMSessionFetcher.xcframework.zip",
            checksum: "43a02a5d93c82f3e5bf13799dd054f636396c66ff461c19f69f8b09661f60475"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/KakaoCommon.xcframework.zip",
            checksum: "e192b0fb93299fbb7c6e98f29628bc9ce4b4af87a7eca653fc9c0f1e8a200a07"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/KakaoLink.xcframework.zip",
            checksum: "85890573c2a2f51435ff5137e73dab7c3a106de9fe473600da410b70843fb81c"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/KakaoMessageTemplate.xcframework.zip",
            checksum: "905da54c1a71c18eedfc26d70c9c1d79726baff772ff0360e3e6c527bfb988c4"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/KakaoOpenSDK.xcframework.zip",
            checksum: "02a9c0866e9f352cc007afdb44c9b82f4648b0b6c127748faa40f7fdd31e1e62"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/Masonry.xcframework.zip",
            checksum: "47f1f896204f1e4b4c03529e0486a88c98d8b3ec464b630536c4ef7af738a9ea"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/nanopb.xcframework.zip",
            checksum: "aa8798446a734aeb39e472e422671f121b9faa32be68df8ddd7bb19cd2f412c4"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/NaverThirdPartyLogin.xcframework.zip",
            checksum: "e9628aefa83949c8f9af75eca7700534815c4658c08b65586f9e575577158980"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/onesdk_ios_ubee.xcframework.zip",
            checksum: "d52066f1a68454a66a146a5770735ebcebfe8844fb190594cbb2c7a15b36b186"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "ee779e63c09dfb995bb158d3861ab575067256cbb5ccb9ed85aaf00fa6d4744e"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "8d8162e0bf7a05f051b839cd23c5b59354c168089a240fcf3afdb9327c1515ed"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/OnesdkBaitianFramework.xcframework.zip",
            checksum: "c5073598bc684e1311907525acd1ce9e1fcbda42f8ce26c60f64d8149a6879c4"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "cdd8bc4bb1eb8765d71ef35f81bb39947bcbe651a35103590cdaa4c58ed1018a"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "d8617204bb1f7e130d6c47e2b095aeb60856ed384ceba10e0ce0c7358ca7d626"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/OnesdkSeacommon.xcframework.zip",
            checksum: "45ad9b5e3a2f5affccb3d9b5948f2ed36183e94193dea6459b6e3d6af6759475"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/OtherPartySDKFramework.xcframework.zip",
            checksum: "5d0884d7ae2c11e0c13402a7b5de840a2b84593e200eaa3314ff6c97f0972e48"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/Promises.xcframework.zip",
            checksum: "c9657ef8c61cd665047733c8ee6c63db38ce0c3abf811c9fdf7aacf2993cdd53"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/RecaptchaInterop.xcframework.zip",
            checksum: "40602c0dced0d2a4c664373a7f91f79d1747b24d3067f5805d6bdb740c5a9a09"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1587030/UnityUbeejoyManager.xcframework.zip",
            checksum: "f77c91519d6e5f976e96860d498feb88d327aa9c26ab57b4691eebe4b8232090"
        )
    ]
)
