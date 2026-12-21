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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/AppAuth.xcframework.zip",
            checksum: "2d59bb86ae6c9bb3789af6bc05090f71adc862c55de8317726ad9cf3962628e1"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/AppCheckCore.xcframework.zip",
            checksum: "aeebf853c6ec1df9abe7823bec33c97e3f64d8680e95c3dbb671ea24f813d126"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/AppsFlyerLib.xcframework.zip",
            checksum: "a6e191599f8d172596ae967079df3efbffe8f10a9b8f38546f209b6a804e8447"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FBAEMKit.xcframework.zip",
            checksum: "8b2c4b28585721c05d10ae4da67b83bb271b3ba36ede14ab64acca96dc3cb579"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FBLPromises.xcframework.zip",
            checksum: "55a5e82e30e9a636e1a4c355bd3171a62650df713ac8df2b31c2b5c6a4accf29"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "74b7689fc5b45fb62e554115332650d9c2b3753ac97e27cce1622fb6b71d7202"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FBSDKCoreKit.xcframework.zip",
            checksum: "0028fd3e07b21d74d363759c32786ea05e2bfe5775d1836ad519f957ca95b6ad"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FBSDKLoginKit.xcframework.zip",
            checksum: "98f78d2d0e8122d23b1402678223f6a462dd907ad2da8a54df9bf9c49b207bd0"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FBSDKShareKit.xcframework.zip",
            checksum: "ab301a272fa563f3a35382d224d96d81219c38290c8b6f4447739023c33ce6ef"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FirebaseAnalytics.xcframework.zip",
            checksum: "12d93279a1ddb34ee7b3050811aea307554a20d33b538366a33ebb7b15f2edae"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FirebaseCore.xcframework.zip",
            checksum: "830a9686249d5558a47a2c9e2b6e7d440e946d499f8dd00cd110e17d034cb06e"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FirebaseCoreInternal.xcframework.zip",
            checksum: "2369e2e228cc57114c0c632cc4b27279a53172d76696aea7b87fac7357f8e4b7"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FirebaseInstallations.xcframework.zip",
            checksum: "44722f1adfe9dd4d5134760fa8f9b92fcfca9f3736a99171d2ac578604d0b64c"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FirebaseMessaging.xcframework.zip",
            checksum: "b3a26f818b882cf0820b854e1da669912a2b833a42ea43f7dd10c6cdd8f6570d"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/FMDB.xcframework.zip",
            checksum: "07cd5a45216009036d09eee67bedd596e5ba710159f30d8361c257afb6a8655b"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "ae329b5bc35e815b86a8fc43d7f3cfa67ae4cb21add7b4a00213300320722586"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/GoogleAppMeasurement.xcframework.zip",
            checksum: "617c8302941ec24562c74f58e293294aa620417153acc11a67f9bcf230688802"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "74f3b08b473c44f6a401e66b061de037273cd45a4f1bd0edea785598a34fded0"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/GoogleDataTransport.xcframework.zip",
            checksum: "865843baa5bc6d0628c4aa10fd1f115e4abbd167a3093f17256412aff0da5418"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/GoogleSignIn.xcframework.zip",
            checksum: "74bbbffbb9153e623817a5c3b42ff966fbad235496a0139a3c22eecf55d31997"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/GoogleUtilities.xcframework.zip",
            checksum: "395afe5edfb0217f77b2762de4fe15cc7ee0ebb149d8b943408ebff3f5db03c1"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/GTMAppAuth.xcframework.zip",
            checksum: "74adcf37447602b9227cb7a0e737ccdf62ff33b37c3adae12c9d489999288920"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/GTMSessionFetcher.xcframework.zip",
            checksum: "320ae1fce2fb288bad6e23d81e79950e51a6f0cd5f893bfca5f778b8437cda87"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/KakaoCommon.xcframework.zip",
            checksum: "a77c69b9daefdb2f6fdf4242c57db46abd3ef0d9acba56cfec07a8b10bf9270b"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/KakaoLink.xcframework.zip",
            checksum: "843adcde08a5aa5848ce12ec55db6f75bb53fff526c4aa89412e98fefd1dec9d"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/KakaoMessageTemplate.xcframework.zip",
            checksum: "46397cb96f73d9ad17f65a2e3ce0a0af38a5b980669119a5e81167bff6c80b7f"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/KakaoOpenSDK.xcframework.zip",
            checksum: "c3780fdf12da56fad580a886c126729bb63642bb46262a7d502345cb5f021338"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/Masonry.xcframework.zip",
            checksum: "195ce1406fb821e2d0e89e898eab0f05bd9b18dcc87f0e05e21e4c0ba8be9458"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/nanopb.xcframework.zip",
            checksum: "78cc51ba1d67456e7d3cb11f89b98751d875fe2f1cc62e9c488267d244899054"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/NaverThirdPartyLogin.xcframework.zip",
            checksum: "37c0d4722e49d934af4f5bfe00aecc7e97fe294ac078384cdf566a4c7f85823d"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/onesdk_ios_ubee.xcframework.zip",
            checksum: "f0ed0e11fef70f88f1e7efec552059ed3f97220a050e3aa73efe954cde16200a"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "4728b15a543c8fbec82436c5a6a1d7b860b74ef2e02b624bed32baefdd7256b0"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "305faf58f5315fe231c619faa7383690c78a1a78359c216b19d9225b050fa598"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/OnesdkBaitianFramework.xcframework.zip",
            checksum: "ab94483b8a6b2feb889e3c84cca27d9e96efa977f9b33d4a38a504819d2d045b"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "d0227ebd9a93eb3e255581e6a3f893dad28a36a4967a9549b7c894b487f5268b"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "5662c6dba5330598dbf0de661cbeb99c88673d4bf67cecc7d02ce82eb99a7b80"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/OnesdkSeacommon.xcframework.zip",
            checksum: "0666f0978e60c3833941652bde9e4281f3384fb0f9e0fbfb391c341b4b3c724d"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/OtherPartySDKFramework.xcframework.zip",
            checksum: "86c65f995c3c5762296b9d11dd93e2f0cf3b0c9693b595d7833b99dd3826ddeb"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/Promises.xcframework.zip",
            checksum: "565b3a3464284909e4f12a3d3653f9d804dc6c6c7005ac60d74192a106e89209"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/RecaptchaInterop.xcframework.zip",
            checksum: "945f0e705806d8a71b5ddc19a3e7e91e5d46d359589a26f961016f80f14b3422"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594305/UnityUbeejoyManager.xcframework.zip",
            checksum: "402219eab84b90ba57b84be46249013be70db7e308ac56d669bfc3f5452dfac2"
        )
    ]
)
