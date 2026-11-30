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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/AppAuth.xcframework.zip",
            checksum: "429b8be91578a8106d823e692c4cd9258ac233cbd69c7aae030bb92bd53130f1"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/AppCheckCore.xcframework.zip",
            checksum: "1636b4f27fcd2c07afb45754f8f18b309b5b8884570a82e84794505ea9e0ec27"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/AppsFlyerLib.xcframework.zip",
            checksum: "f6886732a8c1b41de7ba74397bf57da236249c8b72b3de6f9f11faea601ffb5a"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FBAEMKit.xcframework.zip",
            checksum: "00a0bee93035b565d5e7fbdec62915cab3a1e4f8c8cff2d50bcd48308c205d39"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FBLPromises.xcframework.zip",
            checksum: "e57e6dd63e453e1d738e1ee3c421418e7c1dd0cdb3f16e9470c597c25d476212"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "6f74576a338ae924d93e176e2584d12e2d594806828b40cc2281f54d644f0c5e"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FBSDKCoreKit.xcframework.zip",
            checksum: "e628bc31891e41c3e1b7bc15b9ba138d7e493b52741dead53fe33502d49963ce"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FBSDKLoginKit.xcframework.zip",
            checksum: "85c1096dc6b7ba29118489ca59084433f3f0ea7b0c7cbf9c991428b8d34fcdb9"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FBSDKShareKit.xcframework.zip",
            checksum: "d4d532f10bda1373a0cc8dc751a1cdfac47a3f65e6c7a7fb030a21170844b58c"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FirebaseAnalytics.xcframework.zip",
            checksum: "ead921068299649620a7784a81f37b63217c5a12adab776438f5852184cfacd2"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FirebaseCore.xcframework.zip",
            checksum: "cb40e687fc75062a90d19377bfe0523d75a531f725e6c90115a7b1c449d7705d"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FirebaseCoreInternal.xcframework.zip",
            checksum: "18f71bab0692a16c965d350d030a45658436e5015c6cac2b4f867cd4681dd63a"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FirebaseInstallations.xcframework.zip",
            checksum: "8dfcab2e443ecd989daa07b6fa3d46547a0609a009793d6bfdbd33683970e2fd"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FirebaseMessaging.xcframework.zip",
            checksum: "5762961deb8964039c2edd6390689043ccdf45dae953e85a63192822c42762e7"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/FMDB.xcframework.zip",
            checksum: "592f9159811bcf8dcf49e812a9073fd9e8aa1b006c9d48f34d9580aaed35cd24"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "1b1f6512459f0f9dd05d11458e902875e5b17332ce95c3d3f6933a5aad0b118b"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/GoogleAppMeasurement.xcframework.zip",
            checksum: "fd7b2725e16f350043206955a32e280534edf96969fd83cfe3aaae0622ed035b"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "b481c97de094fcd5d2af3260673638c0eb41ea1d038cc305a4cd91e89c2a7109"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/GoogleDataTransport.xcframework.zip",
            checksum: "281859de022e8618a28a821467f83691586fac398e73779c9d78d5aca79f18cb"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/GoogleSignIn.xcframework.zip",
            checksum: "1a159565d9cf19107ff6f2c01470ffc1b27c414743af0d5d18187feee82043a4"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/GoogleUtilities.xcframework.zip",
            checksum: "26b03f694e38b3b2e79e6bb949ec33a798dae9978883190e858487d1d52737a9"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/GTMAppAuth.xcframework.zip",
            checksum: "c09cf47ca2f5b26dcb79b584d59a22d2ef83278cc7ca3d6f9bd2c596482948e1"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/GTMSessionFetcher.xcframework.zip",
            checksum: "3237f4471c1329381d02905f992f16e3ed2cada88a1ce659f9afc6a69b70fe31"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/KakaoCommon.xcframework.zip",
            checksum: "74d5a1fd502c94a139f673a25ca2aa472f668a7608bcaa466fcb93f5b7161597"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/KakaoLink.xcframework.zip",
            checksum: "718b5ec06707ca5279c8274064b00e12cff1bdb747c0e13e1890724961aaf329"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/KakaoMessageTemplate.xcframework.zip",
            checksum: "c0b3a75c8f22e559b71eba5d1b82a6a2f4fbf806e24dec3984b4e911c958bd94"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/KakaoOpenSDK.xcframework.zip",
            checksum: "de9d86c42db5a43c1bf43b71e557660e3afc33a3125860182d646a4225fa98ee"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/Masonry.xcframework.zip",
            checksum: "cbb6456013ae32fc3dab607e63051a3dfd83babf7e744f8b20917cb2d568a007"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/nanopb.xcframework.zip",
            checksum: "454f6a283f11fdb76123f774805704aa58d9d1427b76d6c6c53b4ca076f8ad18"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/NaverThirdPartyLogin.xcframework.zip",
            checksum: "489a051ae696bd6673314040eb510a8309de4e464abeb6ca02ccc248eb2bb25d"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/onesdk_ios_ubee.xcframework.zip",
            checksum: "20bf96fc5f0cce6c8f538b756e28a8265fae8158d3fb8b544d348ac0fe2ad3b3"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "e3bf7024cce36ca23b7d611e1eb022f12af731b7288c59357b02398f2a955869"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "df465872f140cfcd336b704003f350a840a9530297756d0b2ece96a4d4055a1b"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/OnesdkBaitianFramework.xcframework.zip",
            checksum: "285c98a33ae21d2f0f5f5caa3a604ef07dd9dfeb8550488ea1a2729093ce436c"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "6f713d1241f43c877d4a08ceb4f2aebb445684034af621782114a6a3b6dc104f"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "b97cabe8df1542e9509573116cfe1d28195c161cc0994ff4f78d9fe90f8a5c78"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/OnesdkSeacommon.xcframework.zip",
            checksum: "72092c6833a2cd6ad8714294af8d65b788069be4d45134a69509cbd6d868fe99"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/OtherPartySDKFramework.xcframework.zip",
            checksum: "90362a7eaec828c840c6f6a031bdc326576f1ec2ca12d278ec95b76999a944ac"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/Promises.xcframework.zip",
            checksum: "60cb5292c1b8b5ae05769c46e8b204d7c74af6648f764ae9e203ef89958e3969"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/RecaptchaInterop.xcframework.zip",
            checksum: "f3fbfed676e937de31a0fa267019c3fe9df4e0ea973190cbb81f15ee59374f7d"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.5/UnityUbeejoyManager.xcframework.zip",
            checksum: "2a50af6baf4ab880cde25f586ef516c3c98109d34f2e6fba5c270e9326bbe662"
        )
    ]
)
