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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/AppAuth.xcframework.zip",
            checksum: "c7fd8c0b457dc0908f1e054f8d1a6cbbfbdc10e5f19d1f36deb472ba851d9f32"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/AppCheckCore.xcframework.zip",
            checksum: "886f487c5c1d7d321a4de75fc11dc615087db1959a9376c174f8ab0a569141fe"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/AppsFlyerLib.xcframework.zip",
            checksum: "bf168de718c4d07be8285e594cc175c37bdb69926a23322d19ae083d0c9eee91"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FBAEMKit.xcframework.zip",
            checksum: "8db34e4c67746ac95d815d90534f05c81662ce729f192c07a4c72e9e42dd5327"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FBLPromises.xcframework.zip",
            checksum: "e06852b20ea3a070aaf848b0d300e387971fccce8ad7d02d2d135c3377e1f18e"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "72e29b64690fcb15c87d756cb0399185305e8d2c1396f111965bd93a5d4b50a3"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FBSDKCoreKit.xcframework.zip",
            checksum: "c7a90a9cccd03a60566b85b9c6e640c245dcdd46adb1cf504d56eaf17238676f"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FBSDKLoginKit.xcframework.zip",
            checksum: "021a3e558de9215017f101a8da0ea27127f2552ea815281d4f5f66a7446c05a5"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FBSDKShareKit.xcframework.zip",
            checksum: "b1b4aeb9051875cb12330afdf1f83ca48d4177dc12ae05134f8182a5f7032379"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FirebaseAnalytics.xcframework.zip",
            checksum: "b055c2fe72b012867ac49a6b76b00d2d5cd7ae8d439db1cdeca12c506c776c12"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FirebaseCore.xcframework.zip",
            checksum: "222c949843af9d0384e7848597c4715cca0663ca19ce7f0a355a08100837ef17"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FirebaseCoreInternal.xcframework.zip",
            checksum: "6afa76fe9f65c7746e70d4de0ef26003932de35d160a360824e943b0e6c561ed"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FirebaseInstallations.xcframework.zip",
            checksum: "ad16f5d5d2845a5c491c8b74b371260015f8731cf70b67cdc40620f3a2c3c0f4"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FirebaseMessaging.xcframework.zip",
            checksum: "75a334fc5421b3ace3388c2f83e4d11ed111e7813802337635214f9035d92306"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/FMDB.xcframework.zip",
            checksum: "0c5fa6687f5f0677f3082c54f16ae69cfd5d4fada636844dcac81ac3a246445d"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "381be67738b1da7f8db47435b28ae6b0d863630a2bb543db1ece0e710490f2f8"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/GoogleAppMeasurement.xcframework.zip",
            checksum: "34cf3c24dbad8225a249f6a8e8d4df71fb6ae03bd959847a3f66a6dd7678331b"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "191770048857d5fb94a3c01b72af4a68757659c9cbc878d18b0bf0d38f0de088"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/GoogleDataTransport.xcframework.zip",
            checksum: "a8473b4f0a06a6fc99d6278e0044a3843b85356a8d43978c30ee2ea9a75862ab"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/GoogleSignIn.xcframework.zip",
            checksum: "9588e1f8c95812a29c425426a713ad61f61ee23d4533338b46f8af440c5cec9a"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/GoogleUtilities.xcframework.zip",
            checksum: "56e26065bebf5cc1a1b04d2a2cf112a42712e6f2ee89ed9ed9cbb70329996563"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/GTMAppAuth.xcframework.zip",
            checksum: "60cf112473701102c47593d0d4fed99b6405556c00a51939ee484deaea2d9fb2"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/GTMSessionFetcher.xcframework.zip",
            checksum: "e66fa8ec0643f24d0ea1493184bc6068589dbc4affc9234aeaa378c5d576b1c3"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/KakaoCommon.xcframework.zip",
            checksum: "cf6966e58d893d487efe912acb7e244f9beac87cc00e2a02d52fefbfd6bbbf39"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/KakaoLink.xcframework.zip",
            checksum: "7307f6f73fd411fd00543f22d492bc86c12a0e641c842369913d3624f9e9efbc"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/KakaoMessageTemplate.xcframework.zip",
            checksum: "08f74c8fec477ee43b146612cb9b8defdcf5608a51e1fc8b50e1bde198dd3c52"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/KakaoOpenSDK.xcframework.zip",
            checksum: "57b6bffc75bc31a414eafb4b5f1be2d22d8c95c096f9a83d9bf413b5dcf0d1dd"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/Masonry.xcframework.zip",
            checksum: "a3ceda2245d80f9e89f950e52ac79c996e2c676c2a2d329a879e1c5c2e43f2c2"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/nanopb.xcframework.zip",
            checksum: "25dd3730840ba0be9a28bee449588e8c8c83e1bf8eb5c4d55b44a79cc83d5cb3"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/NaverThirdPartyLogin.xcframework.zip",
            checksum: "aa51f74b19eec301b850cf1a2ed22831fde1233604dc3cb93207985656d166c6"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/onesdk_ios_ubee.xcframework.zip",
            checksum: "482546d6d087f9a46e6126bacd06ee42c2ec2ba2bc0a0f64b59e4362d2f414ff"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "fc93ff9aaa3fb54430759c631bf807724a9c162fae2b7645b93531633c43ff76"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "ec2951272f22b0773fd7006617991bd9e1b95107c070cd148bd38bd362562091"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/OnesdkBaitianFramework.xcframework.zip",
            checksum: "1b61ebfb903f61a1666ebb899166639256e5118f6a618fcafc274491a2aa74d2"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "4dcf2988fec7d716ae26fdf3e5d1564be0e198bc875e2c64e5cb6204c72612b5"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "45b03b3aa672716993bc8cb052f085b47dc6983c01faddee843f90c5242f9109"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/OnesdkSeacommon.xcframework.zip",
            checksum: "e53e86f5c9d136a5dc8ca17db047a3993f33c066227439a73c789693a9065790"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/OtherPartySDKFramework.xcframework.zip",
            checksum: "6ce881b6216594a081d1000001495f8cc1625651b20eae88a55c2d7828a67139"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/Promises.xcframework.zip",
            checksum: "fa161f2afd672d9006559d1e2f66fa414024c999b8957f21f2bda823d42f452f"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/RecaptchaInterop.xcframework.zip",
            checksum: "365d36eeb2646c56fafdd38a3a45d71add9ab16613283f275399243efd78ab5e"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1596663/UnityUbeejoyManager.xcframework.zip",
            checksum: "9653a3f393f681e660fcddb155578332e9a7c4a3ede9fa73449ca0d21fd62ca8"
        )
    ]
)
