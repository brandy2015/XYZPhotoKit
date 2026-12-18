# XYZPhotoKit

## 当前维护方式 / Maintained distribution

只维护 Swift Package Manager。Xcode → Add Package Dependencies，使用 `https://github.com/brandy2015/XYZPhotoKit.git`，选择 **Branch: `main`**，链接 `XYZPhotoKit`。最低 iOS/iPadOS 18，使用 Swift 6 语言模式。现有应用应提交 `Package.resolved`，并移除同一产品及共有依赖的 CocoaPods 链接，避免重复链接。

SwiftPM is the only maintained distribution. Add the URL above using the `main` branch and select `XYZPhotoKit`. Existing CocoaPods releases and tags remain available but receive no new updates. Any CocoaPods instructions below are historical only. [Historical source](https://github.com/brandy2015/XYZPhotoKit/tree/eee2c961b228b2531002aa90befc3c091e5235c5) · [SwiftPM details](SPM_SUPPORT.md).

`XYZPhotoKit` 是面向 UIKit 项目的图片与视频工具库，封装了系统相册选择、拍照入口、图片浏览、远程图片加载、资源转换和相册文件处理等常用能力。

当前版本：`4.1.1`

## 功能

- 选择单张或多张图片
- 选择单个视频
- 选择 GIF、Live Photo 或视频资源
- 在选择器中使用相机拍照
- 浏览单张图片、本地图片数组或远程图片 URL 数组
- 长按预览图片并保存到系统相册
- 在 `TLPHAsset`、`PHAsset` 和本地文件 URL 之间转换
- 读取图片 EXIF 日期，并按 EXIF 日期保存文件
- 支持深色相册选择界面

## 环境要求

- iOS 13.0+
- Swift 5
- UIKit
- CocoaPods
- 建议使用最新版 Xcode；`4.1.1` 已通过 Release 模式的 CocoaPods 远程校验

## 安装

在项目的 `Podfile` 中加入：

```ruby
pod 'XYZPhotoKit'
```

然后执行：

```bash
pod install
```

不指定版本号时，CocoaPods 会解析当前索引中的最新兼容版本。已有 `Podfile.lock` 的项目不会仅靠 `pod install` 自动升级，需要执行：

```bash
pod repo update trunk
pod update XYZPhotoKit
```

安装完成后，请使用 `.xcworkspace` 打开项目。

## 权限配置

根据实际启用的功能，在宿主 App 的 `Info.plist` 中配置对应权限说明：

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>用于从系统相册选择照片和视频</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>用于将处理后的图片保存到系统相册</string>
<key>NSCameraUsageDescription</key>
<string>用于拍摄照片</string>
```

只配置实际使用到的权限，并将说明文字改成符合 App 业务场景的内容。

## 导入

```swift
import UIKit
import XYZPhotoKit
import TLPhotoPicker
import JXPhotoBrowser
```

`TLPhotoPicker` 用于接收选择结果中的 `TLPHAsset` 类型。

## 快速开始

### 选择多张图片

```swift
final class PhotoViewController: UIViewController {
    private var selectedAssets: [TLPHAsset] = []

    @IBAction private func selectPhotos(_ sender: UIButton) {
        PickPhotoToUpLoad(delegate: self, MaxCount: 9)
    }
}

extension PhotoViewController: TLPhotosPickerViewControllerDelegate {
    func dismissPhotoPicker(withTLPHAssets assets: [TLPHAsset]) {
        selectedAssets = assets

        if let image = assets.first?.fullResolutionImage {
            // 使用选中的原图
            print(image.size)
        }
    }

    func photoPickerDidCancel() {
        // 用户取消选择
    }
}
```

### 选择单张图片

```swift
PickPhotoToUpLoad(delegate: self)
```

### 选择视频

```swift
PickVideoToUpLoad(delegate: self, MaxCount: 1)
```

## 专用选择入口

`XYZTLPhotoPicker` 提供了针对不同媒体类型的快捷入口：

| API | 用途 |
| --- | --- |
| `pickerButtonTap(delegate:numberOfColumn:doneTitle:VC:)` | 选择单张图片 |
| `添加背景图片Picker(delegate:numberOfColumn:doneTitle:VC:)` | 选择背景图片 |
| `弹出PhotoPickerToPickLogo(delegate:numberOfColumn:doneTitle:VC:)` | 选择 Logo |
| `PickGIFToGenerate(delegate:numberOfColumn:doneTitle:VC:)` | 选择 GIF |
| `PickGIFToVideo(delegate:numberOfColumn:doneTitle:VC:)` | 选择用于转视频的 GIF |
| `PickVideoToGIF(delegate:numberOfColumn:doneTitle:VC:)` | 选择用于转 GIF 的视频 |
| `PickVideoToLivePhoto(delegate:numberOfColumn:doneTitle:VC:)` | 选择用于生成 Live Photo 的视频 |
| `PickLivephotoToGIF(delegate:numberOfColumn:doneTitle:VC:)` | 选择用于转 GIF 的 Live Photo |
| `PickLivePhotoToVideo(delegate:numberOfColumn:doneTitle:VC:选中的是什么按钮:)` | 选择用于转视频的 Live Photo |

示例：

```swift
XYZTLPhotoPicker.PickGIFToGenerate(
    delegate: self,
    numberOfColumn: 3,
    VC: self
)
```

这些 API 负责筛选和返回媒体资源，不负责 GIF、视频或 Live Photo 的最终编码转换。

## 图片预览

### 点击 UIImageView 打开预览

```swift
imageView.image = image
imageView.XYZ_BrowserOpen()
```

`XYZ_BrowserOpen()` 会为图片视图安装点击手势，并在点击后显示全屏浏览器。

### 浏览本地图片数组

```swift
let images: [UIImage] = [firstImage, secondImage]
images.XYZ_BrowserOpen(With: 0)
```

### 浏览远程图片

```swift
let urls: [URL] = [
    URL(string: "https://example.com/1.jpg")!,
    URL(string: "https://example.com/2.jpg")!
]

urls.XYZ_BrowserOpen(With: 0)
```

也可以直接使用浏览器入口：

```swift
JXPhotoBrowserViewController.openPhotoBrowser(
    index: 0,
    ImageURLs: urls
)
```

`4.1.1` 使用 `JXPhotoBrowser 4.1`，并保留了 XYZPhotoKit 原有的图片浏览调用方式。

## 处理选择结果

### 转换为 PHAsset

```swift
let photoAssets = TLPHAsset.ToPHAssets(TLPHAssets: selectedAssets)
```

### 获取原始资源 URL

```swift
selectedAssets.first?.phAsset?.getURL { url in
    guard let url else { return }
    print(url)
}
```

照片资源返回原始图片 URL；视频资源返回对应的本地 `AVURLAsset` URL。回调线程由 Photos 框架决定，更新 UI 时请切换到主线程。

### 保存本地图片文件到系统相册

```swift
fileURL.SavePhotoToSysAlbum { succeeded, error in
    if succeeded {
        print("保存成功")
    } else {
        print("保存失败：\(error?.localizedDescription ?? "未知错误")")
    }
}
```

该方法会读取图片的 EXIF 日期，并将其作为系统相册资源的创建日期。

### 使用 EXIF 日期更新文件时间

```swift
let date = fileURL.ExifDate
fileURL.PutExifDateToFileDate()
```

## 依赖

- [TLPhotoPicker](https://github.com/tilltue/TLPhotoPicker)：相册与媒体选择
- [JXPhotoBrowser](https://github.com/JiongXing/PhotoBrowser)：图片浏览
- [Kingfisher](https://github.com/onevcat/Kingfisher)：远程图片加载与缓存
- `XYZPathKit`：文件路径与图片保存辅助方法

依赖版本由 CocoaPods 根据 `XYZPhotoKit.podspec` 和宿主项目的依赖约束共同解析。

## 从旧版本升级

从 Git 提交或旧版 CocoaPods 依赖切换到公开最新版：

```ruby
pod 'XYZPhotoKit'
```

删除 Podfile 中旧的 `:git`、`:commit`、`:tag` 或版本号参数，然后执行：

```bash
pod repo update trunk
pod update XYZPhotoKit
```

升级后请重点验证：

- 相册权限申请与拒绝后的界面
- 单选、多选和取消选择回调
- 相机拍照入口
- 本地及远程图片预览
- 长按保存图片
- App 在 iPad 上的展示方式

## 常见问题

### Podfile 没有写版本号，为什么仍然不是最新版？

`Podfile.lock` 会固定已经解析过的版本。请执行 `pod repo update trunk` 和 `pod update XYZPhotoKit`，并确认锁文件中的版本号。

### 找不到相册或相机权限说明

权限说明必须写在宿主 App 的 `Info.plist`，Pod 自身的示例配置不会自动替宿主 App 添加权限。

### 选择完成后没有收到图片

确认页面遵循 `TLPhotosPickerViewControllerDelegate`，并实现 `dismissPhotoPicker(withTLPHAssets:)`。

### 可以固定版本吗？

如果发布环境要求完全可复现，可以显式指定版本；希望每次主动更新时解析最新版，则使用不带版本号的声明，并将更新后的 `Podfile.lock` 提交到项目仓库。

## License

XYZPhotoKit 使用 MIT License，详情见 [LICENSE](LICENSE)。

### Swift Package Manager (iOS 18+)

Add `https://github.com/brandy2015/XYZPhotoKit.git` using branch `main` and select XYZPhotoKit. Requires iOS 18+ and Swift 6 language mode. UI entry points are main-actor isolated. Remove duplicate CocoaPods copies of XYZPhotoKit, XYZPathKit, XYZTimeKit and shared third-party dependencies when migrating. Simulator compilation verified; camera, photo permissions and XIB runtime behavior require device testing.

<!-- SPM-SUPPORT-BEGIN -->
## Swift Package Manager / SPM 支持

- iOS / iPadOS 18.0+; Swift 6 language mode; Swift tools 6.0+.
- Verified: Xcode 27.3, Swift 6.4.4, iOS 27.3 SDK, generic iOS Simulator build targeting iOS 18.0, including nine-package joint build on 2026-12-18.
- Branch: `main` (not a stable release tag).
- Xcode: File > Add Package Dependencies > `https://github.com/brandy2015/XYZPhotoKit.git` > Branch `main` > product `XYZPhotoKit`.
- Swift package dependency: `.package(url: "https://github.com/brandy2015/XYZPhotoKit.git", branch: "main")`.
- Target dependency: `.product(name: "XYZPhotoKit", package: "XYZPhotoKit")`.
- Import: `import XYZPhotoKit`.
- Do not link the CocoaPods copy of this package or its shared dependencies alongside SPM. Keep application Package.resolved under version control.
- The iOS 18 runtime and physical devices have not been verified. See [SPM support](SPM_SUPPORT.md).
<!-- SPM-SUPPORT-END -->
