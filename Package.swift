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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/AppAuth.xcframework.zip",
            checksum: "f62dfa77b08c949b3fbdf90030c0289f36e8fbc34eb14850f0cf09a3497128aa"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/AppCheckCore.xcframework.zip",
            checksum: "a247a9d27e76d54c5cf35067c6dc3d6d176ca62b5aa9807fac7b01c2b9963228"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/AppsFlyerLib.xcframework.zip",
            checksum: "42226ca6b789e022ce8aba3938ebcd9a17afd3d1ebc416a1123b08f2a3572e67"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FBAEMKit.xcframework.zip",
            checksum: "92ef54a94a543c78f33fc30f3bdae29422d80b76999c2f2f7867ba19b0429bcd"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FBLPromises.xcframework.zip",
            checksum: "11556a03c53a7aa1fb114dd562e597bcbf32d3223c016c13742864a91e0a5611"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "058e1090ccc0b01625fb2cd53fe505795853c4dc56f045cbb2270b50228e9e36"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FBSDKCoreKit.xcframework.zip",
            checksum: "05c96f8159aa5af7bca3f4d23a130aef3b7bcb044f158a773ed9c28751c5f81c"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FBSDKLoginKit.xcframework.zip",
            checksum: "71879c723658cba5f2f8756de381ff06b6d598f5c2dc9525ab8a8de126f3593e"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FBSDKShareKit.xcframework.zip",
            checksum: "ffbc1fb19eb66f01e8a3b7c25bd20d38c7d9fd62c38fc2085c8f01e3868231f7"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FirebaseAnalytics.xcframework.zip",
            checksum: "a0cfa80c59a0c02a1a3785684798ffb2cba48f0837789e5df7b8c10c64fbb49d"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FirebaseCore.xcframework.zip",
            checksum: "db89f3a13577231eb97f1761f9d1d5eb18500fee9cb58c7b663f0f37c4914c6f"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FirebaseCoreInternal.xcframework.zip",
            checksum: "8f061dc2babad64080cacf7455537147f7992755dda49fe5f7e77b2ad47b4058"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FirebaseInstallations.xcframework.zip",
            checksum: "9569fe01caa00cd82f35f54b7f5a43059068ee1ed80b7e2677b34bf1ed68b450"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FirebaseMessaging.xcframework.zip",
            checksum: "e352ba262c8420228d7fad957bdc3b5db9a9c7c1ce4927d2a6cb141e34b3d263"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/FMDB.xcframework.zip",
            checksum: "78bb6e65425ebbe07569a9c4cf7d09d95a9157306af6d1417c579c76cf14110e"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "f59c305dba10c0b07db407b1d978f8835cffa250a6f8dc269405873f02b132dc"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/GoogleAppMeasurement.xcframework.zip",
            checksum: "1bd90faea6d5e5e457c2e6bd62d2b3a8959b284b8d30c8bece5eab4ef3cdf430"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "fac2875c4eb2f7e5d715324d4deda02d8e30caf621d81fc2be6ac6a6e5301906"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/GoogleDataTransport.xcframework.zip",
            checksum: "62fb753f9934ddad9770c6633090c29706e71e3b087c55dfe541d331c5f0df21"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/GoogleSignIn.xcframework.zip",
            checksum: "d704796060d692be3e1b1732675ba7924a845ec01b5e1335093f3dcd6e4aea1e"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/GoogleUtilities.xcframework.zip",
            checksum: "88dfb1a2f4863b25981c1f787269cbe00d2177a1b7441944681d5e318bb109de"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/GTMAppAuth.xcframework.zip",
            checksum: "903cbf99e6c198efd1ab2a47a600d40811291d1e48cd9c08e2e2d83457aad902"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/GTMSessionFetcher.xcframework.zip",
            checksum: "461034c24dc82152e174cb5a2cd8e1ee9541de421224fe2576239c4ba4e3b696"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/KakaoCommon.xcframework.zip",
            checksum: "89171007995fcc09db8320f1b45c46c7e7f59348e709af0baef54bcdd16b244b"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/KakaoLink.xcframework.zip",
            checksum: "9a3593338e17bb514bfd9d6e8adfa6ad49c619f24167a18da27f0a0cc962fc39"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/KakaoMessageTemplate.xcframework.zip",
            checksum: "6fddfbf0ebe1860297b8480a830f1d42e57c412609c3e85dd3a2b8c25a75a05e"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/KakaoOpenSDK.xcframework.zip",
            checksum: "268045668809783724ef73216aa267ff4b4dead39909c70555bc6beb3aba6613"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/Masonry.xcframework.zip",
            checksum: "71316755e81f6781b4b86f6d2a05b244d8c5bf5b5a338c706a85eacaeb28501b"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/nanopb.xcframework.zip",
            checksum: "80a2cd92ccddeb029275716a0f7d57a16ae5f8f2d094be4f7e7eed54678866ac"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/NaverThirdPartyLogin.xcframework.zip",
            checksum: "7cd8885078a8bc8fdfb746cbb5880169efc14e5158cdff6bf8ebb0937e567c89"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/onesdk_ios_ubee.xcframework.zip",
            checksum: "1377556472e63ffb4ec4464697415f8c5d1d99b8cdb9381c5362dc772bd6da8b"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "68311742f5145ccf0d18a19b78bfe63d3ec7c049f63137c613e2d96ff34b278d"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "532c64f66c500606f434955873439c00a535fa0a7e3f9e26b2955f897883547f"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/OnesdkBaitianFramework.xcframework.zip",
            checksum: "2bbc9e477452f5053f914351ce8bc850a051a5c709c6bb7502b1824cd7fabadb"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "a8cf84cfdc7f853fe20e1575c9d5166cb2eebf3187adf2af63c99cb1b54d6bd2"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "fd4a2e1afe4483fcd66413e542df26325c71877a24831f464c97ab90364f207c"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/OnesdkSeacommon.xcframework.zip",
            checksum: "9f1c0806ded9dc6b5af9598ae6d2ce7afdb7c3e51fce79246e00c69f46b1e188"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/OtherPartySDKFramework.xcframework.zip",
            checksum: "56cd79433ab5a65a78963f2b1b586109cf21f70b054a7d44c3e2a47bff2cd895"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/Promises.xcframework.zip",
            checksum: "d04d6a3e497aca4f32c7be24dadb0a5b11abb17ad715a86de83345e67a4d43a8"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/RecaptchaInterop.xcframework.zip",
            checksum: "a7a7f540595f9b7d34c9f747200e38965fb3351cdc2307f029353db2e96c87f0"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1584706/UnityUbeejoyManager.xcframework.zip",
            checksum: "84aef11e37b54918c1e8575c82161493f7070f8fc2fc4f42df491b591b54228a"
        )
    ]
)
