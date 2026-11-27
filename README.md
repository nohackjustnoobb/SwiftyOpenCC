# SwiftyOpenCC

[![Nightly CI](https://github.com/nohackjustnoobb/SwiftyOpenCC/actions/workflows/nightly-ci.yml/badge.svg)](https://github.com/nohackjustnoobb/SwiftyOpenCC/actions/workflows/nightly-ci.yml)

This is a fork of [ddddxxx/SwiftyOpenCC](https://github.com/ddddxxx/SwiftyOpenCC), a Swift package for converting between Simplified and Traditional Chinese using [OpenCC](https://github.com/BYVoid/OpenCC).

## Installation

Add `https://github.com/nohackjustnoobb/SwiftyOpenCC.git` as a Swift package dependency. Choose the default branch or an available version tag, then select the `OpenCC` product. The package requires Swift 5.3 or later and bundles its dictionaries.

## Usage

```swift
import OpenCC

let converter = try ChineseConverter(options: [.traditionalize, .twStandard, .twIdiom])
let text = converter.convert("鼠标里面的硅二极管坏了，导致光标分辨率降低。")
print(text)
// 滑鼠裡面的矽二極體壞了，導致游標解析度降低。
```

You can reuse the converter for multiple strings. Initialization throws `ConversionError` if a dictionary cannot be loaded.

Choose a conversion direction and add regional options as needed.

| Option            | Effect                             |
| ----------------- | ---------------------------------- |
| `.traditionalize` | Convert to Traditional Chinese     |
| `.simplify`       | Convert to Simplified Chinese      |
| `.twStandard`     | Apply Taiwan character variants    |
| `.hkStandard`     | Apply Hong Kong character variants |
| `.twIdiom`        | Convert Taiwan-specific vocabulary |

## Upstream updates

Nightly CI checks for new OpenCC releases at 02:17 Hong Kong time. It runs the Swift tests before pushing the update to the default branch and tagging it with the matching OpenCC version.

## License

[MIT](LICENSE)
