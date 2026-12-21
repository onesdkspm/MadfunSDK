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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/AppAuth.xcframework.zip",
            checksum: "481cffe4f65698fd5888d696150f0d29a5cf56e35e44501874158c34bd4e56c8"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/AppCheckCore.xcframework.zip",
            checksum: "dd718322a2216f9240f36e01d7d2ba58a0b48035851a22b12bfc9ec2f39ed6cc"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/AppsFlyerLib.xcframework.zip",
            checksum: "b88f3ade9545f01ef8f409dd7556073693ee5b41d79becacf65e9c6aba0c278a"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FBAEMKit.xcframework.zip",
            checksum: "f8c5c069b197d48d2e11934da4bc366202c4a4726e0696ae224542ed483efaca"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FBLPromises.xcframework.zip",
            checksum: "4e95b96e336fc7323b916280c07963050a5f82972bf2fb2faa215e4cb51559c2"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "bea34b8f11147ba76ad9d5196655ae5d26e62f805c96d3c814461fb5ed09615b"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FBSDKCoreKit.xcframework.zip",
            checksum: "04169685aca5c2f423658565731eb349631962ea2458ff164b1e36bd1ed7b1e6"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FBSDKLoginKit.xcframework.zip",
            checksum: "9d8e634b68492a0908ef4c912e10f17fd3a2e7af27bd7b5d79faff33277027d7"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FBSDKShareKit.xcframework.zip",
            checksum: "a6625dd0d42e52c308a785048b8764444c331a58b4e012c9ce2882442313980e"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FirebaseAnalytics.xcframework.zip",
            checksum: "e224bd7eaae951268e834c1140fda3f3a7958c3203f0f420fa57b5637e303be9"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FirebaseCore.xcframework.zip",
            checksum: "d89f67ba6f0d8890a90b9845bb7f61ace7308405b0479b0c57c7939bb2c410fb"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FirebaseCoreInternal.xcframework.zip",
            checksum: "dfd15f1b7585573e7f0f20f1f7b11638fd530ad8b257d3b1c81bf9464f08cc7b"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FirebaseInstallations.xcframework.zip",
            checksum: "c8079318a9cb129528b2fb92fec08b53abe2007802028d38bdb15d3a272f8928"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FirebaseMessaging.xcframework.zip",
            checksum: "e890f4d7a5d5cb604c3cbe265002bca28b6ccff0159cb4f98173bf9d4e7f2fb4"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/FMDB.xcframework.zip",
            checksum: "2a7affdb95d10fea5abafcddb5b12f3841fd27d72031f1fe0a831fcbcd11f09b"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "a9173e8c8c9a97691d2d30423b8d8e198ccc6149c814cdf3bbd32d3643d77efb"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/GoogleAppMeasurement.xcframework.zip",
            checksum: "892f01b884f6648ff5c81e149e4679ae9b8a478ac2fc5a429603ec66739bb1a8"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "714bdd1f8a5e4cf707cd4b63ef185564625bd84ceb309756ee4ddeaf6d8e0d72"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/GoogleDataTransport.xcframework.zip",
            checksum: "224d41572555ef5a1e8b5819f7a6d1be056dd0b9c73247fa10cd2f5f70528c00"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/GoogleSignIn.xcframework.zip",
            checksum: "68f6d9c83a542744d2bde9c1cf22872ea84c117dffee0a81d8f2ff1297fe24f8"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/GoogleUtilities.xcframework.zip",
            checksum: "748da21166677a79cbd6651cf49be0e72cf0f8aba1fb460e669703f925edcb0e"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/GTMAppAuth.xcframework.zip",
            checksum: "1510d3d1795c54f430fb17b6183502574c9c839155c9f407cc5af30f367d4a54"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/GTMSessionFetcher.xcframework.zip",
            checksum: "603ac1f4a715a805500e3a48fc41c19256a6eb72f428dd0bd7e349dc6d019aee"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/KakaoCommon.xcframework.zip",
            checksum: "57058e03796aa1c02e83ba46d1368085f04e60b1c27569bb28a86fcad867a69f"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/KakaoLink.xcframework.zip",
            checksum: "32771e4377176a52336a304d69349ff68d51e87b4d6e80c5d5bffa060ea6a92f"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/KakaoMessageTemplate.xcframework.zip",
            checksum: "87889dcb822a8ad14f926e560d2aa3aee511f30075cf14321bd935e7c912ae4d"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/KakaoOpenSDK.xcframework.zip",
            checksum: "84ad76ed1c47e102ae5d1aff207959c01d0ae004feb676c525769cdea0478edc"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/Masonry.xcframework.zip",
            checksum: "a30d82d854170b84afa0b6a0f9d4401df4b7d3db38ed9e5c87239eabeadeeda8"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/nanopb.xcframework.zip",
            checksum: "702b56007bde1279d281efa6f4ab907e7de4619cf5dae1486831a06c69f69837"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/NaverThirdPartyLogin.xcframework.zip",
            checksum: "261990e9a3b8668f2c9b5c3ecdb52c05dfc6c8ea3247965aee06e47b229ec946"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/onesdk_ios_ubee.xcframework.zip",
            checksum: "3d5a42d3e83b80d61d714d6aa7e59568d635f5e8ab118739058fc6ee760ac41f"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "5bc57ce579e92126173df31e6ae6c181b829a01add829e972f642c76027631c2"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "90a06a8bdda5de09f5cadcd54848b73340c47f977ab35bffc09073457ea579fc"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/OnesdkBaitianFramework.xcframework.zip",
            checksum: "a843ee1c6522836672ab2867c99fe9d425ff09233e7fbab6170dd8dd4dc30f68"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "0155ad48270ab2296fcdf96ea063f0429c7e84ca223c74620e580cb27ca3c6b4"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "c4e2ddb76ca08668abe79fab0accbc994c165d7dae0cb5c46187685af8d1fe49"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/OnesdkSeacommon.xcframework.zip",
            checksum: "e082450966c84ea2b7b0b717983744407732bc89ff552c569e95b28fc76fcfca"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/OtherPartySDKFramework.xcframework.zip",
            checksum: "69e545b43c2c7d6038bb6f4bca6933abfdb98ccfce99ac6a02a07e4d2304d100"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/Promises.xcframework.zip",
            checksum: "37ffb3edba3a41c7c6ecc2403514b9c36c828e1ab3afa2f8bec60942e7b5b956"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/RecaptchaInterop.xcframework.zip",
            checksum: "25799133981f5d47b7de8aa984262d51394b8641c8bfa11ed80aadd2e6ac3db7"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1594353/UnityUbeejoyManager.xcframework.zip",
            checksum: "5591a2a2c5b5a486c865ae465f661af587d57de8f1c1c61346ec15a8cac5d725"
        )
    ]
)
