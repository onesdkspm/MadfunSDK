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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/AppAuth.xcframework.zip",
            checksum: "6ed01b1f9c0a9fb64823ba37009dd3adaf6e70f2df2c69bdf843b72d7d9ec858"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/AppCheckCore.xcframework.zip",
            checksum: "8ce3a89edd52d2c66c9778e65a96a9a0b717d5022c9e08c46476c061a357e66f"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/AppsFlyerLib.xcframework.zip",
            checksum: "6216b78ca46215dc8a758684138afecb78b1b88b3adc57963648db1eec3e9366"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FBAEMKit.xcframework.zip",
            checksum: "1e000f44fec24ca3fe2c65b3b0122b487f6e5af71874bfb4b31c5b056b14c7b4"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FBLPromises.xcframework.zip",
            checksum: "1e02f9fe9b5dcdb5d1940c9d2d32ebc1190903a8cefea473dd61d9ebdad0d1ab"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "fc693619393af9708788edca34a1b607f83bd4a4c9fb9b108ab711e960ba4842"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FBSDKCoreKit.xcframework.zip",
            checksum: "8647d22908e4dfd82fa66e099137fc649cf434b28f9f3a030e67dc1b4f55700f"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FBSDKLoginKit.xcframework.zip",
            checksum: "9aacf97d6bb8d13e539588736545706df53bba55e01304a77b1a779edd72ac5c"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FBSDKShareKit.xcframework.zip",
            checksum: "6811767aa7e0423cfd58f3508f4d00db673689b2a03ac94691fe3875240d6ad2"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FirebaseAnalytics.xcframework.zip",
            checksum: "97ffd3c4950fc3aaebcbcaede220d554fb43ca01e3b29ae129bddb909ecf9879"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FirebaseCore.xcframework.zip",
            checksum: "35e470c826e71bac5acbbb5f95bd1fd872c14d0d55b33c4120e28ad21794602b"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FirebaseCoreInternal.xcframework.zip",
            checksum: "665b32e67a82f71acac0f836e5dc1432db74da945c0cfd0cf0b99c21958ddec9"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FirebaseInstallations.xcframework.zip",
            checksum: "04c5c367b0e55577951086c82498560306c23a837eec0722218047240cdd005b"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FirebaseMessaging.xcframework.zip",
            checksum: "88fcbbdbd3b31558c1b1e583bf7c59d07e0f93c7f611afd9fa006d8c6536e5f8"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/FMDB.xcframework.zip",
            checksum: "988e22881d8c93f95a718a6e4eabf1b231aabb1390e56bdd283b842daaa358e1"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "2e53bd4d8391f5fb8322eb8b0c43f04614090fc216d977ce5c5548865a36e51a"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/GoogleAppMeasurement.xcframework.zip",
            checksum: "74627f9a35ce7609155313251abf4998b2e033359f28da5761f2e0b4d57b0ec0"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "8abdca0ae2d9a8690c4365b9ad7175a7ebe000cbac47bc5230075fe885ad1f37"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/GoogleDataTransport.xcframework.zip",
            checksum: "cd961461a96da24f680093a447933367ee69f8771bc92cc2562ed5ccb7323fb7"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/GoogleSignIn.xcframework.zip",
            checksum: "bf9c316e996a5b70048a90ea71c670ffb66060a04db5e8ed0971ec3361631b78"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/GoogleUtilities.xcframework.zip",
            checksum: "1b6d90688db0f648c4001c10f4caaa0b1a297942da1dc4a16154d2b7832f05d6"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/GTMAppAuth.xcframework.zip",
            checksum: "d7dd347737f59186ac1f02df5cdec6bc5229fbb9e14cee760187edaf7d39dedb"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/GTMSessionFetcher.xcframework.zip",
            checksum: "3b9b27e065d00e2043d00242007545f41794ce5317616ef289861f9b5cffa23f"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/KakaoCommon.xcframework.zip",
            checksum: "dcb669a8da8d5cbbdbf6ce65db805caaaa66d10a8a95e85003ef2e5fa09eeecd"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/KakaoLink.xcframework.zip",
            checksum: "8499b2a51bc6429ae038811cf8cdad1c92943205a826b678b4c56c88d01b1760"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/KakaoMessageTemplate.xcframework.zip",
            checksum: "981439d2c92706a9d338bad06e961321becfdc01ac7b2a4ceff5e24ce924d628"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/KakaoOpenSDK.xcframework.zip",
            checksum: "97f96bb5526f3a5192e0592f27fa9abbd7e204b8251e01eeb00879b935e0db9e"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/Masonry.xcframework.zip",
            checksum: "0ecb94f27e14a41d5b7d9d5d0bc8f6c593f9ce1c003afca72c8cfb1838505e33"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/nanopb.xcframework.zip",
            checksum: "db87ae48f074400ac389610a4006fed96a28f4b05ab9de74232e197015f5964e"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/NaverThirdPartyLogin.xcframework.zip",
            checksum: "74cb6c7160de79ab6acb03091daec176044840d57fbd7b23d9517df9bae0e717"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/onesdk_ios_ubee.xcframework.zip",
            checksum: "8be17c904f31bff0f2bfa80f367f0b79cccc968d479fe4848be9eeac34138f67"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "797d02d7c9a3d97dacf63b09a5c67c8688a7c04c4c0a7b062145c664f622bafa"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "761d327d5e541771e06256acec46c9a493f944a1a6cb85befd95054973c1bf3b"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/OnesdkBaitianFramework.xcframework.zip",
            checksum: "4034562fa63dcb5710a754623cd47e5691a7cafcd92e011d6c821e4f28b8bf6e"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "b61bd0cfe4b159398d7600be991f4b0cad3e5ff1cbe46c2ea9273904e175f13f"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "6596954b0c878bfce45e15708f87e7682cf7c17f22ce5f2f16be9bbb37990cc0"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/OnesdkSeacommon.xcframework.zip",
            checksum: "6df494a71258ace1154b78e8cbbf7b25a5f78f98ffd4adc7f74a0576d33bfcf0"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/OtherPartySDKFramework.xcframework.zip",
            checksum: "4287aa8ce8b47f46bd0931e510fc2cc9007946ff5b3d0a325ddf24601397a98a"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/Promises.xcframework.zip",
            checksum: "581f3504056ca2ca240f544e01a3fb0630c51bf88ce3503eb22325299f940ff1"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/RecaptchaInterop.xcframework.zip",
            checksum: "9b1b3846b971ac880d62081502d56fb42c0184078852971d3f12f8caba4a946b"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8.1-dev-1590621/UnityUbeejoyManager.xcframework.zip",
            checksum: "45ffd067f991d2ab962687a1519638de83fd1a109711007f4e38d98a11847e6c"
        )
    ]
)
