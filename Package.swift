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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/AppAuth.xcframework.zip",
            checksum: "bba884db6d10b8b21a131ad283f87c9303a5acf4fd45d85f71f576f72f1c80e8"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/AppCheckCore.xcframework.zip",
            checksum: "481860d1ca6d26a0f42fbcc3647c9ddedfa8a2a40320d6922616f3ace9118c5d"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/AppsFlyerLib.xcframework.zip",
            checksum: "5e59b9d5f665298faab79cb1ca68e9a8e628473964ae2039d7081df8af4a4a5f"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FBAEMKit.xcframework.zip",
            checksum: "0f470d139d417b6a0d9c0f46161226c365db479bf84b227c205edbc8fada1302"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FBLPromises.xcframework.zip",
            checksum: "07280f36420c6e51339ee06401731cc3c83b5d16a9063c3555869259cbacfbc9"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "51e822a7b76e229663087187883b5486ab182596563f877b9cdbdbfe3444b6f3"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FBSDKCoreKit.xcframework.zip",
            checksum: "a7640be86792d21dc792c5608b16b02fe9b0766271fef3679381d159d5221b58"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FBSDKLoginKit.xcframework.zip",
            checksum: "883bd3a4d1d51d10a11c78ea3f7203a9ed710c8032ec62720f0097cbca93fdec"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FBSDKShareKit.xcframework.zip",
            checksum: "d82a61f63665220a2bc4dc0d4a9d07ef4f0d079b07ac115211a12dc9fc9afc37"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FirebaseAnalytics.xcframework.zip",
            checksum: "eaf042bd9227a1873567c8b791b131e33ad0ba8137a5898fc12ad07197d336b7"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FirebaseCore.xcframework.zip",
            checksum: "accd1adb7442caee12a81072a874a7479cb437e240aaa505ebb0456cd067c36a"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FirebaseCoreInternal.xcframework.zip",
            checksum: "6ae48f766225849fe476e6aceb4e496217f301a6394df40ed4caa8140910ed1e"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FirebaseInstallations.xcframework.zip",
            checksum: "46bf1a1d1cccb59ad768111a0ee348a6f324dc52634d6f7bae8330cd163b66ff"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FirebaseMessaging.xcframework.zip",
            checksum: "b0886073029c763975283100431219a79e8f1f86128cd6bc7faffd9bc01ddaad"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/FMDB.xcframework.zip",
            checksum: "3668a5f77b7a2edc5d7ed4760938d199f527cd726bd56aa0fbee2911ce7507fb"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "650b9803be5a8caeec9741b4f2eda81522d452488ee62345049bcbfac2202464"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/GoogleAppMeasurement.xcframework.zip",
            checksum: "3bec76e7dfb4a74aa34df752b99b6d9ebc512f2aac613e5e6142067b1114cf57"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "91c4a3fc087a767acc5c5e0df50efcff2277e1047cd1369fd137e2a8848cf5c0"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/GoogleDataTransport.xcframework.zip",
            checksum: "e7be299367daefa16022af6393d90494e0a4cd16c3dfd951e516f5c2e9edcafb"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/GoogleSignIn.xcframework.zip",
            checksum: "72ef85ea8302dc66ac09dd9ad9f158f69cc221eb41b92f4acd897edf75a1b7b0"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/GoogleUtilities.xcframework.zip",
            checksum: "c8e38fb8bdbb8e01ba74ea1d86a92a6e1821d7b390bd3a3badcf412b6bc65bfc"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/GTMAppAuth.xcframework.zip",
            checksum: "21e745caaf02060e171eee0081d2f4bccfb47472bf538f3ac5dfae7d06a441ff"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/GTMSessionFetcher.xcframework.zip",
            checksum: "792b98b495d7d3304f0c4321b02e550dc1fea4a8af441cb0aed80973ec883666"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/KakaoCommon.xcframework.zip",
            checksum: "68baf4081bc05293cf051145d0550d6893f1f8f9246f9f211a6836046be87c2d"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/KakaoLink.xcframework.zip",
            checksum: "0e4e0df97708464ecfb930e0714ecb513d290d44e04a111829d30760fba77028"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/KakaoMessageTemplate.xcframework.zip",
            checksum: "371d3b10b1b36800cd67c59a3148f919ef75b5f9bbaf3ce9d22e5f3bafa52ecd"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/KakaoOpenSDK.xcframework.zip",
            checksum: "06aaee9931a495fdea412cdc047bbfdbbee0ffa6c5418db291c22044b8969007"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/Masonry.xcframework.zip",
            checksum: "d0870930da142b2f01fc22e2b13b310823fa23387e42ffb08adde35a562ebe46"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/nanopb.xcframework.zip",
            checksum: "c0b6eac8903e08d09f9bce5a7831a722d996e482badff7c44bd520a3f7444f0e"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/NaverThirdPartyLogin.xcframework.zip",
            checksum: "9133ad00f8e4f14c37d3224f993f0d022d9f2185f8f1bfa55f01a92d07ff1ba3"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/onesdk_ios_ubee.xcframework.zip",
            checksum: "daf9ff6b0bbdf1c2a3fcb1dc1c515cebf4954b5816998ba2df03c1153e750f7a"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "60b9b8ed499ce8a6ffbe5188c73505849e4e4c5d85807925833bc3ce592aff25"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "e1ed542e3bacfed439b972d94dab5f257e667b7615f0f795027047c8b1e0e936"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/OnesdkBaitianFramework.xcframework.zip",
            checksum: "6e97c7d39f3931a33b2e3f39d0f64748e8a10b9fcf4bf9a937dd3daa84e226cc"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "b87ee57cc229a21090c187201c9a74ce47bff7decd8292fffe74fd3f335fcc54"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "577db275b4bf4789c1bc9070f5cd2955f2c1c30698851c1bd1d6beaf1f0d220c"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/OnesdkSeacommon.xcframework.zip",
            checksum: "4fbff8e2560a2251d353da494d3516faac657e715f67f765b0fc4a0a369f75ee"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/OtherPartySDKFramework.xcframework.zip",
            checksum: "ca82c9512ebb99fa3a4d81112daae6f27b7fc13638ed6fbd0f49b0be08171668"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/Promises.xcframework.zip",
            checksum: "bf883e43fb1db3f4b6f12ef4291b9aea8981d3a7f9f68957d02f7992019eb9db"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/RecaptchaInterop.xcframework.zip",
            checksum: "6d86981ef61cec032186fa6a10fc6469ff36189c8cd662cf617c3afb58e02ddf"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8/UnityUbeejoyManager.xcframework.zip",
            checksum: "09bf003a68afaa66aa737aa1fd9ee402c9ac1512ebe5b402c8c9ad5b1dfaac89"
        )
    ]
)
