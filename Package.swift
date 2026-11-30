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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/AppAuth.xcframework.zip",
            checksum: "515ef580921e8ecb56a5eb2528c8956f18858bc822c7a49b2d6c0e583ba992cd"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/AppCheckCore.xcframework.zip",
            checksum: "2cc526ecd05b7993ed9044a99fb17a827b5a137098b21a1d7dda5eff37776046"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/AppsFlyerLib.xcframework.zip",
            checksum: "f337caf97d941fcb32165083c19dd36deb0e2562bfbfb8291eb3573151af7c3a"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FBAEMKit.xcframework.zip",
            checksum: "1c12feca64deb6e9c8aac70a2fcba8ef7396e0d7af7fefbb9f23f1db1323793c"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FBLPromises.xcframework.zip",
            checksum: "f68fd3e6e64f1cc942d7be8e668c97cfca56f47cc8fbd26686be3d93f97ba864"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "b35af8185d51c45d0292f0ef2d170fd94930e02e2320cc05d25c2c833e5c97f3"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FBSDKCoreKit.xcframework.zip",
            checksum: "b259c08823d591084c6ecdda43ae8c0ea2d5a66e22cbb23c1f4331faf7ccec1c"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FBSDKLoginKit.xcframework.zip",
            checksum: "01dd6f87af636bc853ecc26ee83c05c421034ecfb16d3f317dc58938d9c860f4"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FBSDKShareKit.xcframework.zip",
            checksum: "f6cd6aad54bca61631f676e7e55d76c24f454cfe0fd736e2866ccf9b0a01daf7"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FirebaseAnalytics.xcframework.zip",
            checksum: "33715c46194c7ded5bb5bf1bcd2de23a10418f859b7dc3e67b9aa481f93b4c01"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FirebaseCore.xcframework.zip",
            checksum: "ddfb8fc09029d62b2c398347d73bb79e7fb403fa3221ff167bedb7faff86591f"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FirebaseCoreInternal.xcframework.zip",
            checksum: "5a4759b8b3ca5f8ed0ed5c6b76f43a71535dddb71efa60fa10cf243d55077e2e"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FirebaseInstallations.xcframework.zip",
            checksum: "f85f346c1e0d8dd723ca4b20d92dbd3edbf2941d59efadf11c8f0aeef59d7b95"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FirebaseMessaging.xcframework.zip",
            checksum: "20b23da32b651983648ca2617f53bd2ba2f7819fdbf941bd5471e15efd049f38"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/FMDB.xcframework.zip",
            checksum: "ce0963357aa28815b72320fa77078878d6fffe1243d476e3207c73d14d9426c7"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "489db62ea9f20ba08e607c6b742424484853d0a8dcbbbd5b02ad4a0b1d366b75"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/GoogleAppMeasurement.xcframework.zip",
            checksum: "1a67c981fc3bcf93c2ecd32fbb89c8b0f212e4dd25a04ac07e44183633207781"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "fa7583655ccd31d43ec0e4021271a4b2f04e414510a63c6d1069b520d6cf7eb5"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/GoogleDataTransport.xcframework.zip",
            checksum: "4a1ac9c465c8808a61ce714c63adf244b0c1618da1c5b9acf702d506664d3a42"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/GoogleSignIn.xcframework.zip",
            checksum: "6909314ad7557dc40fadc5165857dd285814ee7bb075def0d5c3114f34a21357"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/GoogleUtilities.xcframework.zip",
            checksum: "6701979d0db6cb50b04947e4565cd4a13a5000d1ce8ea10a849501a518a3f278"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/GTMAppAuth.xcframework.zip",
            checksum: "9ee1a4014aae971ed6fc415d1f51c7fd38e69908b440844e780fb2ba71d10b71"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/GTMSessionFetcher.xcframework.zip",
            checksum: "96946733c7dffc01a0e9c7fb0696eec7b0d5c0f48a5198ef714dbf5917c4492d"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/KakaoCommon.xcframework.zip",
            checksum: "83fc6d3552e3b47abdacc72e1029eefb46eb4299aa81757cb9c3c47fdd8225d6"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/KakaoLink.xcframework.zip",
            checksum: "14702e0f833dd2fa74a1ce80eb23da0284a4b763e63182475bf824001ac2f7ea"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/KakaoMessageTemplate.xcframework.zip",
            checksum: "468347bf6b4249198122a097af747e79c6ee490e01bb544c354de500fa86fe12"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/KakaoOpenSDK.xcframework.zip",
            checksum: "01ea46d58705b88e797ef49e1ef24d35bdfe2f8d06ba14dfd968783a574f40ce"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/Masonry.xcframework.zip",
            checksum: "bfdd189a6b53dbc1857f9945a6a8c81c5d83e660681b118ce6d1531cdd4dc8f3"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/nanopb.xcframework.zip",
            checksum: "4811fb2494e822acc4e15920baa62f74eab4320ee17cc16aaa0f438a98c21234"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/NaverThirdPartyLogin.xcframework.zip",
            checksum: "4e678ebc9101da63076ef138f275ebec329bf8eb481d949d341e57bccce16f4e"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/onesdk_ios_ubee.xcframework.zip",
            checksum: "3bf1eed95e2ec86f281c758f192d14a5b024605c258523eafcaac0520917d248"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "ab1937a180976bae3f3ebebe125bd0e0f97636589408872054b8796b0b8ba205"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "deed3f5717408450680bcd1e4a2add99df0a08fce43182bc9b2bceda170c4f83"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/OnesdkBaitianFramework.xcframework.zip",
            checksum: "be9c28cf6b36119a2d42dd5307036e7906274f2cc41259c42c7761ad66f2ebbe"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "f66a6f9bfe4d78461513ce06b55d5870f084ad8b0fb76bc79ed8ff94c2e67886"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "14420500bd3054e0f900f6755f3b28005c13b634d7b273ce898c57ea7f240f8b"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/OnesdkSeacommon.xcframework.zip",
            checksum: "badd7adc424069338714056b06e66e8ba9d3cc35e34790ed1d025d8ecd58833b"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/OtherPartySDKFramework.xcframework.zip",
            checksum: "e4de7118f1fe7263004ca6e362202c415080ac009d01b15c6a5fbb4fb52cacca"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/Promises.xcframework.zip",
            checksum: "a3aac9ea006828278343e68e83207cfc766f44b46a26ee3a2bce42a1c478dc50"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/RecaptchaInterop.xcframework.zip",
            checksum: "14d1522d2e7a3389b967e9f9415f840042097efcde2e2c4e397aea2f46631703"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.4-dev-1578617/UnityUbeejoyManager.xcframework.zip",
            checksum: "f38bac664e893f1eb2b98655b3f272c43bb06281766adbf0b517173f7c35026c"
        )
    ]
)
