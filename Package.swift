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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/AppAuth.xcframework.zip",
            checksum: "47b1769de2287ef929ab63af6455a7df6609118d0e72e77c5d6b9fefdf0d4de5"
        ),
        .binaryTarget(
            name: "AppCheckCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/AppCheckCore.xcframework.zip",
            checksum: "107585c494c00e7223f2f20bfb23fda00434d59037e2e1bac389649c83141c66"
        ),
        .binaryTarget(
            name: "AppsFlyerLib",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/AppsFlyerLib.xcframework.zip",
            checksum: "b1f6e7e521d95c3788dd6a97f5dd78749fbb2fcaf9e8d992e92595f7b104bdb2"
        ),
        .binaryTarget(
            name: "FBAEMKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FBAEMKit.xcframework.zip",
            checksum: "7c7aae41854af30dacd88f8c4eb974e0fa8d8959f684b4cafa80306c9e3a2735"
        ),
        .binaryTarget(
            name: "FBLPromises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FBLPromises.xcframework.zip",
            checksum: "c2cdc1c57eb0db0c39067fa495ca5660fb39df6354019c53fe32e00322a247f8"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit_Basics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FBSDKCoreKit_Basics.xcframework.zip",
            checksum: "6853d97c252b8f2aafa34ad92ba9062122a1446aea39eade46efe35a79f42bdd"
        ),
        .binaryTarget(
            name: "FBSDKCoreKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FBSDKCoreKit.xcframework.zip",
            checksum: "f2dd2977f97bfc4a80b3735aee5cb787c4f129daf79f365fcda83318e319be23"
        ),
        .binaryTarget(
            name: "FBSDKLoginKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FBSDKLoginKit.xcframework.zip",
            checksum: "e711d130556ed20e8afe9b7f7455602474fde8c2f783c8c20bc69a41bc05bf09"
        ),
        .binaryTarget(
            name: "FBSDKShareKit",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FBSDKShareKit.xcframework.zip",
            checksum: "40f61b2f6243057fdca6781872d143cf4bf822a96091d9e6d9747933c7ede09e"
        ),
        .binaryTarget(
            name: "FirebaseAnalytics",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FirebaseAnalytics.xcframework.zip",
            checksum: "741e0e9e0186b40230c3696582b95411c09e9b605347511f24780908b00b8b29"
        ),
        .binaryTarget(
            name: "FirebaseCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FirebaseCore.xcframework.zip",
            checksum: "1c3b5ac52d5e2e73fb5852d1bff33ed58e78190d428243ad409b1b091aeeadb7"
        ),
        .binaryTarget(
            name: "FirebaseCoreInternal",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FirebaseCoreInternal.xcframework.zip",
            checksum: "f1dd0c742931239ea8551e49d2a6135c1b24e1b500de00030ec0dbc86c6499c9"
        ),
        .binaryTarget(
            name: "FirebaseInstallations",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FirebaseInstallations.xcframework.zip",
            checksum: "ff4346fc74c58d75246d835c7312c129ab11cd802c97b92784e2fc07c05e5696"
        ),
        .binaryTarget(
            name: "FirebaseMessaging",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FirebaseMessaging.xcframework.zip",
            checksum: "5efd1c32920c803e29177ddcb4fa45e7d4d6404bd1ebe1504f0c65a4df5cd30b"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/FMDB.xcframework.zip",
            checksum: "5422ab552e1bb1841e45943200b98883a134f00d9311b678b5ab38c234feba9b"
        ),
        .binaryTarget(
            name: "GoogleAdsOnDeviceConversion",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/GoogleAdsOnDeviceConversion.xcframework.zip",
            checksum: "87dafe4e86df5229925146e05e0595374d35194be6f4ed4b0074d9bfd2432101"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurement",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/GoogleAppMeasurement.xcframework.zip",
            checksum: "095c32c91a02389e90df494d930479745b7c0d0fbc6229144209a2ca585044a4"
        ),
        .binaryTarget(
            name: "GoogleAppMeasurementIdentitySupport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/GoogleAppMeasurementIdentitySupport.xcframework.zip",
            checksum: "03c8981a77508aeb38236f0a4f0e1d499d325f3083580aba8f4e88889289459a"
        ),
        .binaryTarget(
            name: "GoogleDataTransport",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/GoogleDataTransport.xcframework.zip",
            checksum: "69686561cc2baf8e6b3fa3c3497b890922b4e72fe4e47a9cd1ceca4c90ac3dff"
        ),
        .binaryTarget(
            name: "GoogleSignIn",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/GoogleSignIn.xcframework.zip",
            checksum: "1916c1eac477e70155e1d7c39205419daaeb29f03ba7b9b3bfee154cd5a78d72"
        ),
        .binaryTarget(
            name: "GoogleUtilities",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/GoogleUtilities.xcframework.zip",
            checksum: "fa47a6cb74a9c57399bcf6adab7b9d43025399ce1313c07274ad2c3f42c137d7"
        ),
        .binaryTarget(
            name: "GTMAppAuth",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/GTMAppAuth.xcframework.zip",
            checksum: "6d5507d04fa60044d174a2461db1fa37d60564f3366e6aae4a300309c4ddd433"
        ),
        .binaryTarget(
            name: "GTMSessionFetcher",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/GTMSessionFetcher.xcframework.zip",
            checksum: "e367972e5c89cd91fe435b627ce1b972fe1b3514d8a38ceab69c97ce466e3ef2"
        ),
        .binaryTarget(
            name: "KakaoCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/KakaoCommon.xcframework.zip",
            checksum: "4bff41843e363bb76476b98aa3d070bd004319a95b57472b3355220321ffae29"
        ),
        .binaryTarget(
            name: "KakaoLink",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/KakaoLink.xcframework.zip",
            checksum: "30989ab5a7b1bbbaeff8f3ad6000dda406284af397a89405bc0f537ebfd1234e"
        ),
        .binaryTarget(
            name: "KakaoMessageTemplate",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/KakaoMessageTemplate.xcframework.zip",
            checksum: "9b0890fb3d7e09954f289f8cded2c9308c98b46c5ae941a3fe3077934929448b"
        ),
        .binaryTarget(
            name: "KakaoOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/KakaoOpenSDK.xcframework.zip",
            checksum: "d8019b2271a3bf5172101eec27d677b00dae21935378e805107f875bd151d6ca"
        ),
        .binaryTarget(
            name: "Masonry",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/Masonry.xcframework.zip",
            checksum: "133d9e7f6c1c4a571f514319ee638851823a8e1079571b4e94c1585c1488e160"
        ),
        .binaryTarget(
            name: "nanopb",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/nanopb.xcframework.zip",
            checksum: "f7e5597ac3f999d47be7bcb5d490f5122b74134f82440a8ffaa0a8ee36af7ec5"
        ),
        .binaryTarget(
            name: "NaverThirdPartyLogin",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/NaverThirdPartyLogin.xcframework.zip",
            checksum: "2713b03dc485fa7e9a4cc3fa4a3421af2ff56bb95aa973fc1a451a6293b3f82d"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubee",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/onesdk_ios_ubee.xcframework.zip",
            checksum: "22f574e72d2cdee2a363106053aefe541bb089779a1fe89b6f2f944859fee6fe"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubkakao",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/onesdk_ios_ubkakao.xcframework.zip",
            checksum: "4dd549e34a67b1bf6f09cb7b7c5072bb1a0a2ae3ffce34fc30e4f2acb0ac38ab"
        ),
        .binaryTarget(
            name: "onesdk_ios_ubwechat",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/onesdk_ios_ubwechat.xcframework.zip",
            checksum: "98d92d8c2408189fc60641bf91d7d0708cc847ea2a52e54dd157aa9e1fc19130"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/OnesdkBaitianFramework.xcframework.zip",
            checksum: "5eef65e0d4aaeccc5d054c6901c6246619a3b815860e311de16198adcac0eb1e"
        ),
        .binaryTarget(
            name: "OnesdkFireBaseCloudMessage",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/OnesdkFireBaseCloudMessage.xcframework.zip",
            checksum: "bc82ceae348e263388d05b8e83caab06ccc6fcbae1d481e2a7801baea8b72ab7"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "957030a76db642b7c981d6f1be99fe1e86fa6f61d809331a9e5cb95bd0d64b0c"
        ),
        .binaryTarget(
            name: "OnesdkSeacommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/OnesdkSeacommon.xcframework.zip",
            checksum: "3481f429a3eba597f0ad829b253d85d04833e0105f350a33835c5886cc0f9b67"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/OtherPartySDKFramework.xcframework.zip",
            checksum: "90f69436f2b4a4c03b7da6f2643eb039939e859b1fd007950bbe04023ea98ebb"
        ),
        .binaryTarget(
            name: "Promises",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/Promises.xcframework.zip",
            checksum: "ffd13f884e7fa6f21abfb1fd2063fe925822335766b7af646c2a97560b9d9e1a"
        ),
        .binaryTarget(
            name: "RecaptchaInterop",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/RecaptchaInterop.xcframework.zip",
            checksum: "0d357c96ed9c1965ff7d30efa47ab8a59f51ed271a2f2238be6b6c28ac54a2d6"
        ),
        .binaryTarget(
            name: "UnityUbeejoyManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/MadfunSDK/3.0.8-dev-1590137/UnityUbeejoyManager.xcframework.zip",
            checksum: "2cceaf6c20656285e1fbacb1f616a83a6d6a009a017f904cb13d39d6c45ebd0e"
        )
    ]
)
