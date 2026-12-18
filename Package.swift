// swift-tools-version: 6.0
import PackageDescription
let package = Package(
    name: "XYZPhotoKit",
    platforms: [.iOS(.v18)],
    products: [.library(name: "XYZPhotoKit", targets: ["XYZPhotoKit"])],
    dependencies: [.package(url: "https://github.com/brandy2015/XYZPathKit.git", branch: "spm-ios18"), .package(url: "https://github.com/brandy2015/XYZTimeKit.git", branch: "spm-ios18"), .package(url: "https://github.com/tilltue/TLPhotoPicker.git", exact: "2.1.21"), .package(url: "https://github.com/JiongXing/PhotoBrowser.git", exact: "4.1.0"), .package(url: "https://github.com/onevcat/Kingfisher.git", exact: "8.11.0")],
    targets: [.target(name: "XYZPhotoKit", dependencies: [.product(name: "XYZPathKit", package: "XYZPathKit"), .product(name: "XYZTimeKit", package: "XYZTimeKit"), .product(name: "TLPhotoPicker", package: "TLPhotoPicker"), .product(name: "JXPhotoBrowser", package: "PhotoBrowser"), .product(name: "Kingfisher", package: "Kingfisher")], path: "XYZPhotoKit/Source", resources: [.process("CustomCameraCell.xib"), .process("CustomCell_Instagram.xib"), .process("ImagePreviewViewController.xib")])],
    swiftLanguageModes: [.v6]
)
