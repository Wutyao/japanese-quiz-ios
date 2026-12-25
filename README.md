# 日语答题复习 iOS 离线版

这是给现有单文件网页做的 iOS WKWebView 壳工程。网页已经放进 `JapaneseQuiz/Web/index.html`，App 运行时不访问公网，学习记录保存在 App 自己的 `localStorage` 里。

## 生成未签名 IPA

### 方式一：GitHub Actions（不需要 Mac）

1. 注册并登录 GitHub。
2. 新建一个仓库，例如 `japanese-quiz-ios`。
3. 把本目录里的全部内容上传到仓库，**保留 `.github` 目录**。
   - 如果上传页面没有保留 `.github`，在 GitHub 网页里手动新建文件：`Add file → Create new file`，路径填 `.github/workflows/build-unsigned-ipa.yml`，把本目录里同名文件内容粘贴进去。
4. 打开仓库的 **Actions** 页面，选择 **Build unsigned IPA**，点 **Run workflow**。
5. 等待构建完成后，在本次运行的 **Artifacts** 里下载 `JapaneseQuiz-unsigned-ipa`。
6. 下载的 artifact 是压缩包，解压后得到 `JapaneseQuiz-unsigned.ipa`。

> GitHub Actions 必须有一个 GitHub 账号和仓库，这是账号层面的限制，无法在本地绕过。

### 方式二：有 Mac

```bash
brew install xcodegen
chmod +x build-unsigned-ipa.sh
./build-unsigned-ipa.sh
```

生成：`JapaneseQuiz-unsigned.ipa`。

## 安装说明

无签名 IPA 不能直接双击安装。需要用 Sideloadly、AltStore 等工具用 Apple ID 重签后安装，或者在有越狱/TrollStore 的设备上处理。重签属于安装环节，不影响 App 本身离线运行。

## 文件说明

- `JapaneseQuiz/App.swift`：WKWebView 壳，加载内置网页。
- `JapaneseQuiz/Web/index.html`：完整离线题库和答题逻辑。
- `project.yml`：XcodeGen 工程配置。
- `.github/workflows/build-unsigned-ipa.yml`：GitHub Actions 自动构建无签名 IPA。
- `build-unsigned-ipa.sh`：Mac 本地构建脚本。
