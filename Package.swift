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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/AppAuth.xcframework.zip",
            checksum: "41ccbc671e3f453a4fb387e08dd4fd7bca39c6ac8bc8e33e317ddc73b544e0a4"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/AppCheckCore.xcframework.zip",
            checksum: "4215837ae347e7ecd6f4366598cbbe6a378c355decfc3fb43db60783a266d361"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/AppsFlyerLib.xcframework.zip",
            checksum: "abbf7668b0b988de7a221bb0d931ca5bf2eb0ab00afa7b6dc10e863c32f493d5"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FBAEMKit.xcframework.zip",
            checksum: "0f23c87d23d828e39f80c720d977f5c052997bb0151373f30108bff1b76fd725"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FBLPromises.xcframework.zip",
            checksum: "847598dabd442a8cc9a9b999925e6f0497d139532aca104253966d2e392ba322"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "357fef6ccfd7a9a846a585ebe82364df9ec174f59351fc2eaf27f9d937c5f5dc"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FBSDKCoreKit.xcframework.zip",
            checksum: "f070e18728d3737d76ca8598fc7108d9fdbed5f8daf13b1d3f2153f69339afde"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FBSDKLoginKit.xcframework.zip",
            checksum: "1b8aa361821d47bc9814e8e4ead567f7e2517969fc3cc1f493d94df002a1a781"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FBSDKShareKit.xcframework.zip",
            checksum: "7cd43485e94cd7123e320cd0f4949194a6c34861313a728f650d5921c23de924"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FirebaseAnalytics.xcframework.zip",
            checksum: "8ac63419a4a6a19db6963ed7675085dae656120e124952c0af82bff83b8f38f7"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FirebaseCore.xcframework.zip",
            checksum: "18d900ca886afc5e2c6154b31e6dec4b015ff58a89b09fa59a1749c8f055d621"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FirebaseCoreInternal.xcframework.zip",
            checksum: "aecfff531191981a2f394a3c7fa09954d2321b8ce1b1719e7d63932c2081228f"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FirebaseInstallations.xcframework.zip",
            checksum: "9c83565901d65fbe7cec8c395d4397d89fac15d51eecdee931744916c2634e5c"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FirebaseMessaging.xcframework.zip",
            checksum: "a895592b91c494158de2006c3398007799c2f307e2977051b580c3495c19b88f"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/FMDB.xcframework.zip",
            checksum: "68aba2c5b04200bce56857afa44769730d817488e9a78040486d85fe300ad639"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "374886ba1cd0abc53841a41c38e1003911d21d04bea361f51dc457ea7ce72d9e"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/GoogleAppMeasurement.xcframework.zip",
            checksum: "e867f2f507afe74f4470053cba75566622f012d4e01845146aaa6926c5d1ac46"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "3667f4824446e687c82f5b37c1787e961a9522c7d9f188c426db7508e57d6d8a"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/GoogleDataTransport.xcframework.zip",
            checksum: "56ab53dbef3254a2064aa76f9846acd89b4cd39669f526466e5332eb30fbc1b5"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/GoogleSignIn.xcframework.zip",
            checksum: "2c9ef8e2cc89c6396ba6b308a8c018a04ba28acfa93953aa38aaba8764422cd8"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/GoogleUtilities.xcframework.zip",
            checksum: "dacc67615596e053ffc4f21d5555c5df3f5064d984587ef00ce3f1832bba2efe"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/GTMAppAuth.xcframework.zip",
            checksum: "36f9ce34103316c19f55de813d1f2a12ccf4bd4a8de9c3c35c11e1943b4c0c72"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/GTMSessionFetcher.xcframework.zip",
            checksum: "e108297151320ad7eda967e424273a2d586b329ad42b1719068fd4f0feefcded"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/KakaoCommon.xcframework.zip",
            checksum: "4b0b3eaa2c09aa1a44fd6ae3bd5e6542e779d7d2e2f5f4079086d4b003a5057d"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/KakaoLink.xcframework.zip",
            checksum: "793ebb251392d64d2038154ad015de926e98b216f46d70e5b1d531d6d8f3d804"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/KakaoMessageTemplate.xcframework.zip",
            checksum: "a68e7c3e6dbc4bb8e15768cb78ed454afb4b5b20dd547f5d1acb5de4e9af72cf"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/KakaoOpenSDK.xcframework.zip",
            checksum: "1d6f906622db8bf8ab2ddf39c6509f446e70b7a2bf05483fd115dc05a5ef26d9"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/Masonry.xcframework.zip",
            checksum: "fa279a2533a5206571b5fa229b3adba7bcb3d61ee27e22e7ace3bce3674b5bc4"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/nanopb.xcframework.zip",
            checksum: "b0aba4538b68031b60b706142e1217c7eb351ff89b7a1035382cb7b66181683e"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/NaverThirdPartyLogin.xcframework.zip",
            checksum: "5f86a11643eba04f315bf21384221c0a676a3d03b251d227533fd14f51a5df58"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/onesdk_ios_ubee.xcframework.zip",
            checksum: "bedd37a1ada10e1979a04722a218f67e493b2076b5abb153101071e8b35e3aa2"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "f417993c7e467bc606d3f5b40b45cd3fb7cc0d97c0535e8f8c21491d33e9ec42"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "8ac8d62909b9dd6aee2aa6160739bd63b1f4c6bb0570c74a8517e1385ce39cec"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/OnesdkBaitianFramework.xcframework.zip",
            checksum: "48233bf970dae479d031212020abeafc343fbc3e2857a9883be03441c3f14f85"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "33a4da75a100c656cb1311ac3a179df56aca3d94af09d69137ad2ba64a6e542e"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "8fd0b9e16a7474803fe693c463410a4321930cdfacc5d9de722995a8440ec475"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/OnesdkSeacommon.xcframework.zip",
            checksum: "04459771388bfe54f97d8c9ce41ad060f91474bb6486a8cc9d7ebcc37d56251c"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/OtherPartySDKFramework.xcframework.zip",
            checksum: "edaeef2d877b69bcde1d389b02fe49841619aa5c2f3677bd3b138efb497c5c14"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/Promises.xcframework.zip",
            checksum: "5ab844838d7a3a06e4d0761c0fa87bdd03a7ecc2380c2d07cba9ca23e0dad5ba"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/RecaptchaInterop.xcframework.zip",
            checksum: "0f84a1f44fa5657d01b37ae41c842f7ec7a1aa1e59bc6028fdffde281aed8464"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1593984/UnityUbeejoyManager.xcframework.zip",
            checksum: "49deaa7833ad1d1e0f7c0d76ded1304c5702df80ad4aa4d84f68900ac1bd5067"
        )
    ]
)
