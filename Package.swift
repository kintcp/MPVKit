// swift-tools-version:5.8

import PackageDescription

let package = Package(
    name: "MPVKit",
    platforms: [.macOS(.v12), .iOS(.v15), .tvOS(.v15)],
    products: [
        .library(
            name: "MPVKit",
            targets: ["_MPVKit"]
        ),
        .library(
            name: "MPVKit-GPL",
            targets: ["_MPVKit-GPL"]
        ),
    ],
    targets: [
        .target(
            name: "_MPVKit",
            dependencies: [
                "MPVKit", "_FFmpeg", "Libuchardet", "Libbluray",
                .target(name: "Libluajit", condition: .when(platforms: [.macOS])),
            ],
            path: "Sources/_MPVKit",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreAudio"),
            ]
        ),
        .target(
            name: "_FFmpeg",
            dependencies: [
                "Libavcodec", "Libavdevice", "Libavfilter", "Libavformat", "Libavutil", "Libswresample", "Libswscale",
                "Libssl", "Libcrypto", "Libass", "Libfreetype", "Libfribidi", "Libharfbuzz",
                "MoltenVK", "Libshaderc_combined", "Libspirv_cross", "lcms2", "Libplacebo", "Libdovi", "Libunibreak",
                "gmp", "nettle", "hogweed", "gnutls", "Libdav1d", "Libuavs3d"
            ],
            path: "Sources/_FFmpeg",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("Metal"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("Foundation"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("VideoToolbox"),
                .linkedLibrary("bz2"),
                .linkedLibrary("iconv"),
                .linkedLibrary("expat"),
                .linkedLibrary("resolv"),
                .linkedLibrary("xml2"),
                .linkedLibrary("z"),
                .linkedLibrary("c++"),
            ]
        ),
        .target(
            name: "_MPVKit-GPL",
            dependencies: [
                "MPVKit-GPL", "_FFmpeg-GPL", "Libuchardet", "Libbluray",
                .target(name: "Libluajit", condition: .when(platforms: [.macOS])),
            ],
            path: "Sources/_MPVKit-GPL",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreAudio"),
            ]
        ),
        .target(
            name: "_FFmpeg-GPL",
            dependencies: [
                "Libavcodec-GPL", "Libavdevice-GPL", "Libavfilter-GPL", "Libavformat-GPL", "Libavutil-GPL", "Libswresample-GPL", "Libswscale-GPL",
                "Libssl", "Libcrypto", "Libass", "Libfreetype", "Libfribidi", "Libharfbuzz",
                "MoltenVK", "Libshaderc_combined", "Libspirv_cross", "lcms2", "Libplacebo", "Libdovi", "Libunibreak",
                "Libsmbclient", "gmp", "nettle", "hogweed", "gnutls", "Libdav1d", "Libuavs3d"
            ],
            path: "Sources/_FFmpeg-GPL",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("Metal"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("Foundation"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("VideoToolbox"),
                .linkedLibrary("bz2"),
                .linkedLibrary("iconv"),
                .linkedLibrary("expat"),
                .linkedLibrary("resolv"),
                .linkedLibrary("xml2"),
                .linkedLibrary("z"),
                .linkedLibrary("c++"),
            ]
        ),

        .binaryTarget(
            name: "MPVKit-GPL",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/MPVKit-GPL.xcframework.zip",
            checksum: "d7a4995c456ca97a9651d4ebe163a287b0383d9d163312342766a66990144285"
        ),
        .binaryTarget(
            name: "Libavcodec-GPL",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavcodec-GPL.xcframework.zip",
            checksum: "af7ccab7a59a501026ffe6052308cbfeb509da042b94dbff9b99663284f6f265"
        ),
        .binaryTarget(
            name: "Libavdevice-GPL",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavdevice-GPL.xcframework.zip",
            checksum: "65ef2d72ef6c0617c1fc063ad538238019a0e6dfe0d05554baa738a3ae05976b"
        ),
        .binaryTarget(
            name: "Libavformat-GPL",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavformat-GPL.xcframework.zip",
            checksum: "01db422f5aec932928e8568c25d70fc6b23e7cd02c419d8c8b2d9dcc879a80af"
        ),
        .binaryTarget(
            name: "Libavfilter-GPL",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavfilter-GPL.xcframework.zip",
            checksum: "49ab062f7b0b69ad91ad800bf9aa9f1ead2027dbd5ca4d6564e6bb975a7dc895"
        ),
        .binaryTarget(
            name: "Libavutil-GPL",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavutil-GPL.xcframework.zip",
            checksum: "b2719086e16f21db4a1ec3e4d17208ebc85ebe287dc0a195af880506e4de818d"
        ),
        .binaryTarget(
            name: "Libswresample-GPL",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libswresample-GPL.xcframework.zip",
            checksum: "10a4336c69e56ea18655e5881309d1b205f51d83422ed3530f387ea71603596a"
        ),
        .binaryTarget(
            name: "Libswscale-GPL",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libswscale-GPL.xcframework.zip",
            checksum: "3000c0d576a3eade4e4efddebee622a8c0dc912692849f54604c03414a7f9b52"
        ),
        //AUTO_GENERATE_TARGETS_BEGIN//

        .binaryTarget(
            name: "Libspirv_cross",
            url: "https://github.com/endpne/libspirv-cross-build/releases/download/1.4.309/Libspirv_cross.xcframework.zip",
            checksum: "0b090d3de5ec80b2c0f6844c17b58ba2a10973b7cce9783dc916c9b72e90967d"
        ),

        .binaryTarget(
            name: "Libcrypto",
            url: "https://github.com/mpvkit/openssl-build/releases/download/3.3.5/Libcrypto.xcframework.zip",
            checksum: "593283be2a90f7fd66f6e6ed331b2f099cf403e0926fe3b4ac09a7062b793965"
        ),
        .binaryTarget(
            name: "Libssl",
            url: "https://github.com/mpvkit/openssl-build/releases/download/3.3.5/Libssl.xcframework.zip",
            checksum: "ff5ffd43d015d7285fd37e4a3145b25cbd8d2842740bd629a711c299a20e226a"
        ),

        .binaryTarget(
            name: "gmp",
            url: "https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/gmp.xcframework.zip",
            checksum: "ad33c7a08f4cdcb9924c8f0e6d9a054dad33d7794b97667bf8b6fb2b236ae585"
        ),

        .binaryTarget(
            name: "nettle",
            url: "https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/nettle.xcframework.zip",
            checksum: "0fdf3ebf8bd7b8bc8eee837cf27261cb4c52ae520b6576a2f468656aa1691e02"
        ),
        .binaryTarget(
            name: "hogweed",
            url: "https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/hogweed.xcframework.zip",
            checksum: "25727c9fa67287fa0a4f4722f88bb8be669b23cd7e837e2d00870eb8a25d3f27"
        ),

        .binaryTarget(
            name: "gnutls",
            url: "https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/gnutls.xcframework.zip",
            checksum: "3dbec5809339189bf9679e218c6cff387ebf8fb72745927835afc2678f5c9f4d"
        ),

        .binaryTarget(
            name: "Libunibreak",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libunibreak.xcframework.zip",
            checksum: "001087c0e927ae00f604422b539898b81eb77230ea7700597b70393cd51e946c"
        ),

        .binaryTarget(
            name: "Libfreetype",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfreetype.xcframework.zip",
            checksum: "f2840aba1ce35e51c0595557eee82c908dac8e32108ecc0661301c06061e051c"
        ),

        .binaryTarget(
            name: "Libfribidi",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfribidi.xcframework.zip",
            checksum: "4a55513792ef7a17893875f74cc84c56f3657e8768c07a7a96f563a11dc4b743"
        ),

        .binaryTarget(
            name: "Libharfbuzz",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libharfbuzz.xcframework.zip",
            checksum: "91558d8497d9d97bc11eeef8b744d104315893bfee8f17483d8002e14565f84b"
        ),

        .binaryTarget(
            name: "Libass",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libass.xcframework.zip",
            checksum: "1e41f5a69c74f6c6407aab84a65ccd0b34e73fa44465f488f99bf22bd61b070d"
        ),

        .binaryTarget(
            name: "Libsmbclient",
            url: "https://github.com/mpvkit/libsmbclient-build/releases/download/4.15.13-2512/Libsmbclient.xcframework.zip",
            checksum: "3a53375fab11bc888cc553664ea5dd902208d04f0cc21ec746302bf356246b6f"
        ),

        .binaryTarget(
            name: "Libbluray",
            url: "https://github.com/mpvkit/libbluray-build/releases/download/1.4.0/Libbluray.xcframework.zip",
            checksum: "bc037d34e2b0b5ab7f202fb371f5fb298136cc66fdf406c2172185d06f53f18d"
        ),

        .binaryTarget(
            name: "Libuavs3d",
            url: "https://github.com/mpvkit/libuavs3d-build/releases/download/1.2.1-xcode/Libuavs3d.xcframework.zip",
            checksum: "1e69250279be9334cd2f6849abdc884c8e4bb29212467b6f071fdc1ac2010b6b"
        ),

        .binaryTarget(
            name: "Libdovi",
            url: "https://github.com/mpvkit/libdovi-build/releases/download/3.3.2/Libdovi.xcframework.zip",
            checksum: "e693e239808350868e79c5448ef9f02e2716bc822dd8632a41a368a1eae5ca7d"
        ),

        .binaryTarget(
            name: "MoltenVK",
            url: "https://github.com/mpvkit/moltenvk-build/releases/download/1.4.1/MoltenVK.xcframework.zip",
            checksum: "9bd1ca1e4563bacd25d6e55d37b10341d50b2601bc2684bc332188e79daa2b79"
        ),

        .binaryTarget(
            name: "Libshaderc_combined",
            url: "https://github.com/mpvkit/libshaderc-build/releases/download/2025.5.0/Libshaderc_combined.xcframework.zip",
            checksum: "758047b615708575b580eb960a2d083f760a29dc462d6eaa360416c946ce433b"
        ),

        .binaryTarget(
            name: "lcms2",
            url: "https://github.com/mpvkit/lcms2-build/releases/download/2.17.0/lcms2.xcframework.zip",
            checksum: "dc0dce0606f6ab6841a8ec5a6bd4448e2f3ef00661a050460f806c9393dc6982"
        ),

        .binaryTarget(
            name: "Libplacebo",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libplacebo.xcframework.zip",
            checksum: "e1bfbf81d48db48285a0cea4ffcb5dda1e8020203903cda222751d2c5538ad3d"
        ),

        .binaryTarget(
            name: "Libdav1d",
            url: "https://github.com/mpvkit/libdav1d-build/releases/download/1.5.2-xcode/Libdav1d.xcframework.zip",
            checksum: "8a8b78e23e28ecc213232805f3c1936141fc9befe113e87234f4f897f430a532"
        ),

        .binaryTarget(
            name: "Libavcodec",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavcodec.xcframework.zip",
            checksum: "404254e38593bb475a907c6f50b5efba2ea2bff9ba03da5769770efa872e65f5"
        ),
        .binaryTarget(
            name: "Libavdevice",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavdevice.xcframework.zip",
            checksum: "9bea5ce8defebf4ce66ccfb19fe8ccef70ad0ad8561b3b31b50de673e57d9866"
        ),
        .binaryTarget(
            name: "Libavformat",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavformat.xcframework.zip",
            checksum: "509b032615d0209236561d2714a5d8325cb86d87ff06b108e6f4401fe8b9d7a2"
        ),
        .binaryTarget(
            name: "Libavfilter",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavfilter.xcframework.zip",
            checksum: "2826faa9c636fed9c4e05de264839cd466d5cce4cf85b18b5bddaa7987a18727"
        ),
        .binaryTarget(
            name: "Libavutil",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libavutil.xcframework.zip",
            checksum: "430c5ff494262ff8fc65b1a2b748c6edbf0c58526fcbe68518a297688e9a39bd"
        ),
        .binaryTarget(
            name: "Libswresample",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libswresample.xcframework.zip",
            checksum: "97ee30210a804a0ed5e7c095459c4f2bdb0c46e0e906a682cfd01607f6c6fc13"
        ),
        .binaryTarget(
            name: "Libswscale",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/Libswscale.xcframework.zip",
            checksum: "5e78f27bb3b7aa501507df3b1c1d7529f9fab305ca88eac08d0d2d3a07eedc0c"
        ),

        .binaryTarget(
            name: "Libuchardet",
            url: "https://github.com/mpvkit/libuchardet-build/releases/download/0.0.8-xcode/Libuchardet.xcframework.zip",
            checksum: "503202caa0dafb6996b2443f53408a713b49f6c2d4a26d7856fd6143513a50d7"
        ),

        .binaryTarget(
            name: "Libluajit",
            url: "https://github.com/mpvkit/libluajit-build/releases/download/2.1.0-xcode/Libluajit.xcframework.zip",
            checksum: "8e76f267ee100ff5f3bbde7641b2240566df722241cdf8e135be7ef3d29e237a"
        ),

        .binaryTarget(
            name: "MPVKit",
            url: "https://github.com/kintcp/MPVKit/releases/download/0.41.6/MPVKit.xcframework.zip",
            checksum: "092a94678a7bf90e958d3af3d7520cee9451d2caef9bcbb58edee02f26dcff91"
        ),
        //AUTO_GENERATE_TARGETS_END//
    ]
)
