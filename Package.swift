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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/AppAuth.xcframework.zip",
            checksum: "e0cb1b88142a0ec71badaab3a8c8926530123f5d249a98df391d7c96fb6ffaf7"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/AppCheckCore.xcframework.zip",
            checksum: "6df49f145aaf8db5ac5d8349d2263850138a58810153d0cf282fcdc021cf9ccf"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/AppsFlyerLib.xcframework.zip",
            checksum: "d611c869bdea09794b254408653fa9512be99ccf377f96648048d4517935f593"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FBAEMKit.xcframework.zip",
            checksum: "c210c2af770a9d8c36eda3b35bb96cb684753b71fbdf851fdd12a6a1085844e3"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FBLPromises.xcframework.zip",
            checksum: "1d60444dc294d510c26eb8de86e7c8db5a843b41cc24aff61bd8d8d55c43bd0d"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "2aee1a9dcfa9208be37717a0c8677a04b06fd3029ec57c2d3334685f7f5a41c1"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FBSDKCoreKit.xcframework.zip",
            checksum: "d79e291a9b5aabb0f683a2c350f76ef4f167be28ddbfb3be816eb9f0363fbaf6"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FBSDKLoginKit.xcframework.zip",
            checksum: "e98ffd424049482410c355761798ebef1b679e588a1f68c04cabb4338f199aad"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FBSDKShareKit.xcframework.zip",
            checksum: "09793a090140a7bec56af0e0edbfc9bf782417292bcf702235efede6be0c2ca7"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FirebaseAnalytics.xcframework.zip",
            checksum: "c0576bc385e325249aa4785086463e3327f49b5c2813490ebc22049ff6eef6b7"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FirebaseCore.xcframework.zip",
            checksum: "246e888ccd63711f01987500c1e52b43c2a9315427e7ac662ff61b51135faa2d"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FirebaseCoreInternal.xcframework.zip",
            checksum: "1d408a8f34f6e8af9f5ed98b4cf839f76a270b56e1b2416ff172bfb1ef144fe3"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FirebaseInstallations.xcframework.zip",
            checksum: "a1eecb2709499b27014d3c4ea900ad2fa6cc7d2b37e8ad18d40d75d2470aaf08"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FirebaseMessaging.xcframework.zip",
            checksum: "c94606142dac2059fd5269a664c1a5d0b5244fc6d395bc7bb8be6046a68698af"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/FMDB.xcframework.zip",
            checksum: "4daf9754153aebf9bedbe476ab82a45bd96a33522e21ae9d18f7a3abcbf0ec82"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "f360851d55d2d2348217c7967d867dcfd70a042c05540a871c92f59d97815fbe"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/GoogleAppMeasurement.xcframework.zip",
            checksum: "63998b6f01a0a182f6d16cb94208d7ec38f48a254ca33f21d66951338a633875"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "4c70bb0c2f9f71c8f778add8ef1dc71de413ff9af6443d24d337fc6395e8b719"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/GoogleDataTransport.xcframework.zip",
            checksum: "48d8cd5e15fc8a6a75ee33f123794f00c30656751ddaeeeba6af39526dead870"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/GoogleSignIn.xcframework.zip",
            checksum: "ca7d84c54c671c0c5aac1e8d89bfff25386fdcacd58095da581bdb090e1a3be5"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/GoogleUtilities.xcframework.zip",
            checksum: "1bee08c01478e8aa3e56c7383f12cf426fc6f112bb25772852f7847ee6bff1fb"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/GTMAppAuth.xcframework.zip",
            checksum: "45f9e2ded33eb5082922eff627aa19ba7d79581fe99aa3c97932b63c81b7913d"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/GTMSessionFetcher.xcframework.zip",
            checksum: "3035ec94cb2439580abf344aa7be4e9e314dfabadd189372bb54c52128ddac05"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/KakaoCommon.xcframework.zip",
            checksum: "3f2989532810a574744ed5775baf552e0b7dc0328b8f1d06dfbed975869d8e2f"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/KakaoLink.xcframework.zip",
            checksum: "6431d3c9e2f9e591fcb6c6c5c535efc13396c1176530bdda4da88d9f7aff1c9e"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/KakaoMessageTemplate.xcframework.zip",
            checksum: "06adb6f3cba0c58a08f482e85be0945b7fb974702fa7291e832a2768ee72ced1"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/KakaoOpenSDK.xcframework.zip",
            checksum: "fa35cf04952dc61cc7eaa6fe4e050520dc426cd6d8e842a7b8e4c755b465525a"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/Masonry.xcframework.zip",
            checksum: "e1a7d5f847341653d63f464902d5c69a2c82269e0a24077bfe4a020f5ce33592"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/nanopb.xcframework.zip",
            checksum: "b397dce0f6bd69508fb7b26cbea41686e06275d27fa4d7847e788b13634c717e"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/NaverThirdPartyLogin.xcframework.zip",
            checksum: "8f44c5934e6da7c464716431716584a2f2aebf7098c783ecce032c9c516cb550"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/onesdk_ios_ubee.xcframework.zip",
            checksum: "0462f6e8c3e9412d98b3d10c852d0e6676082381ae446c96e3417b05bfabf8b1"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "721d826c411ecba7c5c31079811620356cc7067e94a38153e87aa3d67e1f7fc7"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "e96714f1ab2c6f19bddc1fdbe3c4b346a9c01d7d8423a409ced298140fcf4aaa"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/OnesdkBaitianFramework.xcframework.zip",
            checksum: "c7a299982b55c56c4a37f7e7d206836a623f209ff55b1f8a7c1ea01bb242f516"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "82350a8e2abaf1a86fc664e5dd810ddf79658248ec962580178c9f7f007690cf"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "86e71642a3780b6383adac9898728973e58fe7e39fe0c6602f447acaa90c6bb5"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/OnesdkSeacommon.xcframework.zip",
            checksum: "87acd1f57f7e797e4710d03ec3cedda7f29f31871b41644f5cc53f847a5084a8"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/OtherPartySDKFramework.xcframework.zip",
            checksum: "52a63287aa98e0652bb28f0d69fd3ffa31d21bd437e47929c15240b29fa0fc1c"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/Promises.xcframework.zip",
            checksum: "c299a6fbf517bc53ecc188a8ae5673a930a420d5e5223679e52961c78a241875"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/RecaptchaInterop.xcframework.zip",
            checksum: "393c31345f87112cd8da46c1854cbbbf9809b6805cb391d97274059f83df3f1b"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1588453/UnityUbeejoyManager.xcframework.zip",
            checksum: "d1ac6375de40784bbb2bd6a90cf1c72c80886f33548848e7d97079743e2b25d2"
        )
    ]
)
