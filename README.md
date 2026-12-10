# Translate · STranslate Lite

基于 [STranslate v2.0.12](https://github.com/STranslate/STranslate/tree/v2.0.12) 的 Windows 轻量便携翻译工具。

- [下载便携版 StranslateV1.zip](https://github.com/Rookie-chick/Translate/releases/download/v1.0.0/StranslateV1.zip)
- [下载完整改造源码 Translate-source-v1.0.0.zip](https://github.com/Rookie-chick/Translate/releases/download/v1.0.0/Translate-source-v1.0.0.zip)
- [查看 v1.0.0 发行说明](https://github.com/Rookie-chick/Translate/releases/tag/v1.0.0)

## 使用

下载便携包，解压后运行 `STranslate.exe`。需要 Windows x64 和 [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0)。轻量版保留输入翻译、划词、快捷键、复制和历史。可从「设置 → 文本翻译 → 添加 → DeepSeek」配置自己的 API Key。

## 从源码构建

解压完整源码包，在 Windows 上安装 .NET 10 SDK，然后在 PowerShell 中从源码根目录运行 `./build-lite.ps1`。构建产物会写入源码目录旁的 `STranslate-Lite`。

## 许可证

采用 [MIT 许可证](LICENSE)，保留原作者 zggsong 的署名。上游基线为 `v2.0.12`（`ad3948b`）。
