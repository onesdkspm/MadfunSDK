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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/AppAuth.xcframework.zip",
            checksum: "6126034cc869a0e6a5fed5b65c815ca7bbe31da61012ef2bc8c6b1a1d5047c71"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/AppCheckCore.xcframework.zip",
            checksum: "a302ac35fa3b064cda1898064b5254f3f4430d12b61febebd406e45e38e9a331"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/AppsFlyerLib.xcframework.zip",
            checksum: "a200052317455a3e6ec2d71654184e0c9dc00806da2d3fde589a060af618c38f"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FBAEMKit.xcframework.zip",
            checksum: "48a30488e6223972e58a14efd1eaea6a213ae41938b2061b795823b3c6ad6abe"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FBLPromises.xcframework.zip",
            checksum: "751c337d35547a1edcc90bf7e997399c7b482137ec5589d47e4c0edcbd70306a"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "5f6f571351b6a1d224b973a189b6fec0456226d87556184821f90dde4a2eff85"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FBSDKCoreKit.xcframework.zip",
            checksum: "d1d22c87f6bec56edbe634aa76e678378d7d40dbaadc1ce2145087ef279ad645"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FBSDKLoginKit.xcframework.zip",
            checksum: "0820d6a779d8453017dd89b2be4434e5fd4546d7e737d207e8bfabe72c115e24"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FBSDKShareKit.xcframework.zip",
            checksum: "bee3ad2a1900a7aca72d6167033bb3da760f35138a2f8e6603590329e9f4b50e"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FirebaseAnalytics.xcframework.zip",
            checksum: "4120d6db79613c6ab84107abdbcc2e224c43f2c9fbd70e39e8659b30afd212e2"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FirebaseCore.xcframework.zip",
            checksum: "fcbb09184e02f2e8da0dac6fce02a114974f2cf4a02f5876e1377c03e9e1f051"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FirebaseCoreInternal.xcframework.zip",
            checksum: "9f08373a37cd28f330debfb4620368a49d023248f04de51c27f6ebe3e95a1149"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FirebaseInstallations.xcframework.zip",
            checksum: "097f9aa635cdd17c8ff2093e48b1708240bdbb574da52347840f13421245cf6e"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FirebaseMessaging.xcframework.zip",
            checksum: "9798629a85b5e2dff97aa38278e82adeb86380ff2a4f42b11caa07b4c7a8e81b"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/FMDB.xcframework.zip",
            checksum: "09efa3ca8b90b850572173ed334604bbafb62d6a038ef2bf7545059bc7be9ce9"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "d308554ee8b4060668ac7b8d2f6c351a61fbc1cce98292f05366430b4053f237"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/GoogleAppMeasurement.xcframework.zip",
            checksum: "a56231f9e565561db8d9479d427716483bebb38a9f969fab662468d978b1b346"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "f0a58c2408e8e5f13ae6b960d5ab50fa120e0b9ceebd5b226db00a2a23e1e7ec"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/GoogleDataTransport.xcframework.zip",
            checksum: "5bcd5937b28e5647a784a58ce63cd25cb99c34bc93759da986521fa03a5c6068"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/GoogleSignIn.xcframework.zip",
            checksum: "7ab8ea2296cdc0796143ab5fc66368c0c49c25ed8c69641f557ba92086180dbd"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/GoogleUtilities.xcframework.zip",
            checksum: "78bd6777e080d1e19142b0f064c078777ff4581575f354f73fcfd238c71334d2"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/GTMAppAuth.xcframework.zip",
            checksum: "e8a1a92cedf162589b083ffd556d609cdba1532ce9b6766a68f3a7dc629992b8"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/GTMSessionFetcher.xcframework.zip",
            checksum: "79e34a15c8af687d9e820011f476f28612a942b428863987f1f470526c85655a"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/KakaoCommon.xcframework.zip",
            checksum: "a2caaa8327b71f58c85111f08a1aca63723566ddffe4c894efaadbad7f7fe688"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/KakaoLink.xcframework.zip",
            checksum: "f43ac3bfc041c5dc52c5eab54ff0f017f9afbe822fe67a08c07564d185c76f8d"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/KakaoMessageTemplate.xcframework.zip",
            checksum: "b85acb303cc745167e8656eb9f9d3b2eb4f824d3262b02b1af89ccca544b7726"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/KakaoOpenSDK.xcframework.zip",
            checksum: "5eee9291c048b72b037e62e60aca149e9697af0b8fa37ec92174e52eca022c8d"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/Masonry.xcframework.zip",
            checksum: "858a3a4423ac067f1d81e61455229850b7316ce460516bc1c74926e966ae065e"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/nanopb.xcframework.zip",
            checksum: "de5f9775dcc2c355b84e24b996d1b733fcd6eeaf59ec2c21d1b5247d5804aa13"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/NaverThirdPartyLogin.xcframework.zip",
            checksum: "53339ce2d4b1339510c3ed083405ee362ffb364dfb010a65ea9f3ba8aafa8053"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/onesdk_ios_ubee.xcframework.zip",
            checksum: "d8a2e1e23ad0c8200f57b410053bd744dc8874b266e387b54760b6da263cf7b0"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "c68ec5f3e1a9046ec462ecb1c194ab61053610670f82ecd199444b901f496471"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "2e191f51bbc36fe524bba523200ca9817f5e44c7d13ed924516b5abd5638a1b0"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/OnesdkBaitianFramework.xcframework.zip",
            checksum: "d7eaea1656385ba4e571e11ff78190911477d984db496d02ce30d61de11b8560"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "cb021d637fbd17711d17ea906c6c692c17289c2cafbee13cea492c439bc9b2ae"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "df737ade0941b9e988e48f04c36245d807baa90d72190223a90399aaa9f7b9b9"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/OnesdkSeacommon.xcframework.zip",
            checksum: "5fe146d75ccd0f41881ef74ef8f9ce83d8322ec9f341e41b2c336c68d729a005"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/OtherPartySDKFramework.xcframework.zip",
            checksum: "07711c61b741aa929624f7b9800f3ba79ee1114ef28489b4786a1f708f557ca7"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/Promises.xcframework.zip",
            checksum: "4c35a686c9ac8ea342bb1aab0242c983cd6456bb7129541488c109bfedac681e"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/RecaptchaInterop.xcframework.zip",
            checksum: "bff0ee4148e156b5a776c71b13bb77c71e86e95862c7728855133b3e6a9de79c"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1595124/UnityUbeejoyManager.xcframework.zip",
            checksum: "89c67a3dafed80896c747a81378612b59535bbf2093aaadadbe1c95c0d0a617f"
        )
    ]
)
