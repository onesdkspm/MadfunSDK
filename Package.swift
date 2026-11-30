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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/AppAuth.xcframework.zip",
            checksum: "6877751a73f8e669c58d0c8e86e725b9060a0cdba040be5458bbfbf1a424d583"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/AppCheckCore.xcframework.zip",
            checksum: "637ff11f247ceebe5a2ed4900afbb31e334690e9bb453701e1c0e218e81e8768"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/AppsFlyerLib.xcframework.zip",
            checksum: "76aeb451d768446b246fd83dfac4de6f9eb4528d23804c244786907c5e446efa"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FBAEMKit.xcframework.zip",
            checksum: "9ceda35086379cd4bb49c781d60bfd891f24d9f4e69e9050e13eec44bb5bd214"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FBLPromises.xcframework.zip",
            checksum: "32138dbc6b3b1b6e92a90bf5146832b8f8b42c2d875979a11e25802adb011085"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "21475711fd4c99b1f5bab2d81783dd69e9fed42e924b34e82964a5b88c3d11ac"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FBSDKCoreKit.xcframework.zip",
            checksum: "1b87dea8177edc99e03f8a170412782efa41130faaa26904e5465700e6fa5e61"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FBSDKLoginKit.xcframework.zip",
            checksum: "7b3073c46197fd66c284634137ee38d2c5ac8f2ee6a01aefbeb4b84f8c27028e"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FBSDKShareKit.xcframework.zip",
            checksum: "331980293b329ea34a8c7aa8f1e454bde94618941d091d86aa53b253f1b4003e"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FirebaseAnalytics.xcframework.zip",
            checksum: "e023a3c0dc1b4f04d29eb118a44944571453acc1d35d21adb149a0a5b847cbd4"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FirebaseCore.xcframework.zip",
            checksum: "25215fa74ed0324dc03d5348de0dc340e08f079c370d214a1385f01671d54071"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FirebaseCoreInternal.xcframework.zip",
            checksum: "79cdab8ef2df1c80d77b5c0969be5422ed4f1c755adddd1e0aae726fe83b37c1"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FirebaseInstallations.xcframework.zip",
            checksum: "fded799e2e1df9f36a3874366cf5378a072571557d629005333aecdd228e30fe"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FirebaseMessaging.xcframework.zip",
            checksum: "14ce90acd782d7b10d7e3d89ef1c7c1bfc77d039524b33bcf328779da791f912"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/FMDB.xcframework.zip",
            checksum: "9179565c9beca2e5a9912942348fb7f6bb1daa228634a4c4537567fa6f3ea9e7"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "c77b33d4b505731413e053ceae83a61808a8b56496b8850584ea5dbf4a48baa6"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/GoogleAppMeasurement.xcframework.zip",
            checksum: "50e10e0e1f471e5ea7497555c0ed07b5df7c6eac75d46101fdc4098fc19ce46a"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "a84426d25355d4ef3e53a0df934760156ce41ada13c566cac45b4651c5a46aae"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/GoogleDataTransport.xcframework.zip",
            checksum: "09224080f4f2eea8078ee6e28fd133ac7d9ba2f2555b66a6e3f9de459dbe01b1"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/GoogleSignIn.xcframework.zip",
            checksum: "d3b88718445bbee8dc7848a4b475f14b76c37e17bb2e2699b92a7c53028eff0c"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/GoogleUtilities.xcframework.zip",
            checksum: "228899cfe25dd4d356ebb191bd5aad6f7355405fc66904a005f4d7297c321afc"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/GTMAppAuth.xcframework.zip",
            checksum: "ce624df9cce7fc34c9b82c75b5bc02436273f292f634995b613d51227730ea98"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/GTMSessionFetcher.xcframework.zip",
            checksum: "28d2d8d3b6e3c324d2fba85f091a48dc659207fe55041da77e4956ae540af278"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/KakaoCommon.xcframework.zip",
            checksum: "ac9ce37695d4d1fdc418a75b5e21f836456d5e2648fa875e61caa72edbad4279"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/KakaoLink.xcframework.zip",
            checksum: "6e2c0cd3a396d33133f31b005585b0bd038b13f591a486a997aea3cb310e7086"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/KakaoMessageTemplate.xcframework.zip",
            checksum: "d583628a1ab2def3315f61d2b22cd7a53242eb3de2c48bcc1df20f7fceca967f"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/KakaoOpenSDK.xcframework.zip",
            checksum: "2fd765ca33fc17cb28624961eb25955f800330f79a4dc3cdb577a24f48ad833e"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/Masonry.xcframework.zip",
            checksum: "b970828d85136da4faf2ca17d6e36db2ae489ad11873525e6da2700bac08236b"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/nanopb.xcframework.zip",
            checksum: "25e589f7f1893567655da60aa98bd19ded0f160630697294a5fcbf3826068b70"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/NaverThirdPartyLogin.xcframework.zip",
            checksum: "781f277139bfd125754d8aecefced5f77034ca28a1e8e5f3ed68255bfced9dde"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/onesdk_ios_ubee.xcframework.zip",
            checksum: "248b4d9d4508d14a094595789a8853477e82939616b83077c9828be33ffe0601"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "0437f9cf04eef40409b9f31ad32abbd816781fc2b1559055f6eaa35bc2077042"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "06086a81bf9e1ee658f9420cce0f6913fa510f03c5573e39fc817d77baf09f3a"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/OnesdkBaitianFramework.xcframework.zip",
            checksum: "8afefe42408675bac115005037ce8e2d16b95c78bc357704c0dd540dc21858a4"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "13953ce0a9abdb28177cf1584491d66738102f9a186067b73e7423a6235e1092"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "89437697586b18d9e3f4329c435a6c5e75034449b85c24f7cb2a139c4523ad9b"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/OnesdkSeacommon.xcframework.zip",
            checksum: "660adea9510a6477ae658032e171e042a0520556e3c5861a4f283c9b35d686ba"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/OtherPartySDKFramework.xcframework.zip",
            checksum: "07e12bf40bc7b84ad7cefa5deaf7f62afb9ac0a87f4014c2aa3410b061f04c15"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/Promises.xcframework.zip",
            checksum: "c4968ab0fc730b9b650d633b1206b8194e56fffb613dc8b83928b62226a3ffca"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/RecaptchaInterop.xcframework.zip",
            checksum: "406aa7610d7b69470be789544a4e4615d47da791abd7e45ee91b36cc2f13e681"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.6-dev-1579009/UnityUbeejoyManager.xcframework.zip",
            checksum: "c351c1aa2f36327e0c7c655993e2e456198e164835ef6976f4920d162299d9f6"
        )
    ]
)
