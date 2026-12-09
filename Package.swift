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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/AppAuth.xcframework.zip",
            checksum: "d9ffe7511209452c6ace417c03ad8a4255f8d28d8dcfda01471d28fd31f0f550"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/AppCheckCore.xcframework.zip",
            checksum: "c73961e83fbf18fa2d70761537f5e3d7beba96e25d57a0aad217c2061f5ee6bb"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/AppsFlyerLib.xcframework.zip",
            checksum: "3896c48d8887d2cca3f80825133ee9230eac010ef5ce124356bc032511b81d56"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FBAEMKit.xcframework.zip",
            checksum: "9ebd8f73c4b963bac87d6f76b2e216064d33722f58cd341db7b0884d64343c3f"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FBLPromises.xcframework.zip",
            checksum: "66800aac945d665d26aafb88ae725b5986fe48e122cc612444dbaf9fc5f115fd"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "805db2f9de250ac1cdda446b3ddf19f77363e9045e833c7880db2e1cce231b52"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FBSDKCoreKit.xcframework.zip",
            checksum: "59af388cb3a8102f8e3900ffe2c8a992c55056f14358c8043b96a78fe8a78895"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FBSDKLoginKit.xcframework.zip",
            checksum: "6ce8383ead8b9f918e7199151660f19cfef7199bfc4e408013525418f980837c"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FBSDKShareKit.xcframework.zip",
            checksum: "229abd3100bbeaecf61a95ce42ae04e70595f9d21342d6b00f5fdc1d5e7aca35"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FirebaseAnalytics.xcframework.zip",
            checksum: "cafe7e657e540708c277e1a4f664e18f9aee559253371fca0236b08b000bc867"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FirebaseCore.xcframework.zip",
            checksum: "d4e013761eeb6988c83c3854216986d6d874e8dc7dd2b3733e0ce1424cbedc89"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FirebaseCoreInternal.xcframework.zip",
            checksum: "d168c2f50cda15f69481f22b5cbed92007059049097b9924653cd8689d659275"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FirebaseInstallations.xcframework.zip",
            checksum: "44184b2cf4f1e9b7717fad16fb9df8e8c667ecdd8316ae738809a344b5e66d06"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FirebaseMessaging.xcframework.zip",
            checksum: "71d08958c852456e627ffc09d0adaf4b3f7f180427c9159d6bbc5a2d09b741b6"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/FMDB.xcframework.zip",
            checksum: "0ccfe018ff0d58d990d77107d88fd119b900e5de7c0d5eff57de250ef54bff70"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "0efeb9809c14b667df3e295550e4ce5c8869422e88ef05dcc0ccbf53a0441db6"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/GoogleAppMeasurement.xcframework.zip",
            checksum: "381c7ac2850bc303445ba21255ee072e32627b4452a916ecbff18d24268a9bd1"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "a34e37b27ae371a33efe8ee77ce32a61eed71179d1d11946d4ccc1b1f75cef0a"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/GoogleDataTransport.xcframework.zip",
            checksum: "2730adbd79a2ca8990434bbc50ec93ef49ae881543b89167ae39936151031319"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/GoogleSignIn.xcframework.zip",
            checksum: "17b0fc777b04c1084cebf787d767457fc7d2813b9fe130008f2c0b775fe0fc5e"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/GoogleUtilities.xcframework.zip",
            checksum: "1279d671afb5ead37ccc20bb49e972a9e29b89aeca69a68f9fe2917c937cfa1a"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/GTMAppAuth.xcframework.zip",
            checksum: "6207f8dc337e32d4df57bc38831fa45b3d48b09265e27b246a86858c226f8d55"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/GTMSessionFetcher.xcframework.zip",
            checksum: "c50af8fe69872c9a28d5215541726b28b5d4a896f83c38445277a77b16680f00"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/KakaoCommon.xcframework.zip",
            checksum: "fc8946edc40d33f406931a141edce3f3419e71acb5e98f5e578b8e609b5fb2eb"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/KakaoLink.xcframework.zip",
            checksum: "20d95a04b4a655c93a224ca0a0543dbf03ef8159b3b471f403541b960c743bed"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/KakaoMessageTemplate.xcframework.zip",
            checksum: "b52709454fd5db31d410d9a1dabb1af45dfc45cd44886131f51707346ed69423"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/KakaoOpenSDK.xcframework.zip",
            checksum: "b70b39d1e1e641c9c18c7c4d54b85a919cf3ba8531ccb53d3fb9463c796d747b"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/Masonry.xcframework.zip",
            checksum: "cd1cad8593ce164655df5dd8fe1e14cfc802fe67fdf9f25a8febb5178621af30"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/nanopb.xcframework.zip",
            checksum: "dec92c4d59d522419c9f2ee931d960a0dd8ea1ed152942171d909a1a1ac493bd"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/NaverThirdPartyLogin.xcframework.zip",
            checksum: "df82d8e41abafcb19cc264babe811f94c5e57a199868ceef4cfe473fd5a16ce5"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/onesdk_ios_ubee.xcframework.zip",
            checksum: "f9ac8459461cfb4a1b7ddd37c9062d7c3ab48e3eb2ef81eed8c1d89d41952a8e"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "53c5c10796d5cee338a423f5725bd6d8a26ef0c50712b24382470edf39378560"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "578193463f1e19a8066b49cfc40bd6b8d97edd4fec2fb7416b13309518f7d496"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/OnesdkBaitianFramework.xcframework.zip",
            checksum: "88f71ee3934d59ed591e7d41bfe94f3bcecd3d33903125c2347e6b3475168185"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "b224b83e8cdce440fabf699e406c9bb60d2b34a50715b87568602b4a9899ae9c"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "c7c02b925136d08b3a589ff6cb39b8a3caa66ab1e5dffd6c7b1d173a52c8809c"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/OnesdkSeacommon.xcframework.zip",
            checksum: "52079495dd60b9f115fa6af95ab331b53993980056a4f0e41f03415bf776cc26"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/OtherPartySDKFramework.xcframework.zip",
            checksum: "e6b544ad13bdf4990bdab3efb8d24c6942148a5aa18450f7c8877ed4b34b4f05"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/Promises.xcframework.zip",
            checksum: "ab6a15dd137fe6f2122ec6ccab0c21adb15e221fcbf6ddb6d377be6581d4ce6c"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/RecaptchaInterop.xcframework.zip",
            checksum: "6ee591aa00109b539f9db206dd0509cad24919c4cfd8e0e50c35d367d7fa2f2c"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1585588/UnityUbeejoyManager.xcframework.zip",
            checksum: "6a625570ee4aa89f783689e8f1b681ae5f58003987df4d8ccb15ecd62d2434b2"
        )
    ]
)
