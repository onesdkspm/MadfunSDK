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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/AppAuth.xcframework.zip",
            checksum: "228798682dff78d377b80d985fe4db9c64dc081c7d779b08d80cadc3c59d9d6b"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/AppCheckCore.xcframework.zip",
            checksum: "a7c1d0177747ed42f0202d5e67326b4a6a2ad1150ead013383dad719682fa065"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/AppsFlyerLib.xcframework.zip",
            checksum: "ed086b9b19f52548a5fa9b910a66c5b057dbf554a25eef22f3ab6f264cf1d147"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FBAEMKit.xcframework.zip",
            checksum: "3292f235b3a1cafa8cce2fe4b3c481858e7a96ad455fd8b1b5497c5cb83866af"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FBLPromises.xcframework.zip",
            checksum: "9b6b451846d784a0800e4c6223d01ab61f14576a4dc96c8f7102d563e7a4905e"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "32f97ecbd6a73927a0d868b2111a046cebce0e29ef8a5e8e6731e6290f5c3f55"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FBSDKCoreKit.xcframework.zip",
            checksum: "4dbeab0719e3a3d3f4e1b9720b75a96c8e9581d14dfe30e4e55dcf4bce8ebd6a"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FBSDKLoginKit.xcframework.zip",
            checksum: "75b6d1e42648e820812168e7325d898eeff61a7725bd855ff0e5a7653d88dd33"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FBSDKShareKit.xcframework.zip",
            checksum: "1e7592eb341e1c93727fe6d762636301b83f6225237e8bb40da1eb51fe886265"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FirebaseAnalytics.xcframework.zip",
            checksum: "681126abe5aeb4b968db510670b93c2791e327344a2d0ff7f36a106217494866"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FirebaseCore.xcframework.zip",
            checksum: "6c6e559fbf437712e48c659e410f657afaf18112eda0910e79739caf63cea986"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FirebaseCoreInternal.xcframework.zip",
            checksum: "d0e7fd18b9ee7e5f2a0f7e3cbdb8a1792cec10b36cff385a58e07a49992bed9d"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FirebaseInstallations.xcframework.zip",
            checksum: "04e452c29eab65d7fe30ae11ea9bb065e58b884618e70e41ec066cb7a5d6cc35"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FirebaseMessaging.xcframework.zip",
            checksum: "e2c9403890084ac9f8d24e85d73031c720d276de848b92b7d216067f5d0de34f"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/FMDB.xcframework.zip",
            checksum: "b978e25f7f3083a2e067c7d98b72abfdf71b7f2e83ca328d7725f13a21505dba"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "6e9e26b7ff511c2abf33e705b2ba1bc30ecb41c91d209d72e98040d276199451"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/GoogleAppMeasurement.xcframework.zip",
            checksum: "db2bd2394cbd5e13d8e7f20a59ad739e4c4ff777857ede6c3bc08bf8194b36d9"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "38747dc0205aa7fb054cae0ac347923625b2bb35c6ce16dbc1344fe467b9b396"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/GoogleDataTransport.xcframework.zip",
            checksum: "c819080df6acdde12b62cc4ff62712dff5f83a30a7b62bf34b527d306432d374"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/GoogleSignIn.xcframework.zip",
            checksum: "c4b1f8c38d43e478248e01dc52f1fa227e18995087a12635b854847470c08ede"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/GoogleUtilities.xcframework.zip",
            checksum: "a2a95d3973d35ffeac78b9a878373f63950a3f2c6086c5a0ef03a532c7bf4b76"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/GTMAppAuth.xcframework.zip",
            checksum: "5c173a649b7c6d2bc76977373daaf6f89860bbf4398097a9ef00e106b905e9f9"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/GTMSessionFetcher.xcframework.zip",
            checksum: "c982eacd6acdef4ff8438bb84e168a7ef5a68f2bac589d7c17a1028d09e8e1da"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/KakaoCommon.xcframework.zip",
            checksum: "dd71109fcccf53fae2d9f9af61b0e94e11c028930f6226785c47a84577ed8a7d"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/KakaoLink.xcframework.zip",
            checksum: "5f48ee9ffcaaafa5e9a353550cc79582c939a44147713b4b80d8dc085d2d73c9"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/KakaoMessageTemplate.xcframework.zip",
            checksum: "b11e9e7c1e6ea04137b16d3f109dc58c5aa7d45a9c72475a7c2227bdad039293"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/KakaoOpenSDK.xcframework.zip",
            checksum: "6df457b5983094953b5a4f5016c33ce18e6b9b5ee857a7780c55f77f6ba3c080"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/Masonry.xcframework.zip",
            checksum: "3d843b9bbae26bcc42686afc6476bfc57bf7824c3d6751295e71dc6d929add9c"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/nanopb.xcframework.zip",
            checksum: "810ac8896b8961538e5cb2334804b4419d257c0e0b183ad859910a689d827f10"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/NaverThirdPartyLogin.xcframework.zip",
            checksum: "dff6fe0de57dbee3c8d5a62ae9569ebaf713ae86dd1a4022f9c23ca6a83da698"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/onesdk_ios_ubee.xcframework.zip",
            checksum: "f576fab0457e9e983f6f64efc19b75d6738269bd978918bbc7914e33db012b8e"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "a79aa3de97f2316cfd9e750af6b80a3f35002f6049c2ffa726d80932ad04a367"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "0a7e1a63612d76cf71627d26fc5eecf675ba817f9a01cc851a0c19ef7c094352"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/OnesdkBaitianFramework.xcframework.zip",
            checksum: "da361348fa2063b68edea35094ddeff1df9aedf6cb47a1a45277fce90a3b4104"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "c3d938c26c4d7e24d9f2d16b731abe2375accf280522935404ff737430cd21f9"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "90fcba14533f0454620471e57898b4afdf8ad14a2be447fa4ede516de44e1957"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/OnesdkSeacommon.xcframework.zip",
            checksum: "3274c2da95aa5fb9f0670b0477d5f24210bfdcbacbfe6096f5dd328ae7ae6c71"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/OtherPartySDKFramework.xcframework.zip",
            checksum: "06dddbb5296887d2e018bf54489383fb2be1e8b58e0b14c5d914e7577d7801fa"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/Promises.xcframework.zip",
            checksum: "213c2f85251015c4925ead630bf18b32732b0de7c00876e826d04c70af0be876"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/RecaptchaInterop.xcframework.zip",
            checksum: "ecff80e9a7a0ec440ef3daeb9fb306deb1067540de8823298504c9e885891796"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.7-dev-1584707/UnityUbeejoyManager.xcframework.zip",
            checksum: "c77888387a88c670bb3ffccfce4fb6466556547d4b048b963839267fe3358e10"
        )
    ]
)
