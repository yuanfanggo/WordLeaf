# WordLeaf
词叶是支持 Android 7.0 及以上版本的离线中英词典。

[下载安装包](https://github.com/yuanfanggo/WordLeaf/releases/latest)

仓库仅维护源码及相关项目文件。APK、固件等构建产物统一上传至对应版本的 GitHub Release 附件。

### 自动发布

更新 AndroidManifest.xml 中的 versionName 和 versionCode，提交源码并推送与 versionName 一致的标签（例如 v1.2）。GitHub Actions 会构建 APK，验证应用签名，并将 WordLeaf.apk 附加到对应的 Release。主分支手动运行此工作流可用临时签名验证构建。

首次配置需在仓库的 Actions Secrets 中设置 ANDROID_KEYSTORE_BASE64（原版 PKCS#12 签名库的 Base64）和 ANDROID_KEYSTORE_PASSWORD（签名库密码）。工作流校验签名证书指纹，保证用户可覆盖安装升级。

长句服务由手机通过 HTTPS 直接调用。每台设备首次使用时，在「翻译服务设置」填写 Token。模型固定为 gpt-6.2-sol，新安装默认使用 OpenAI 的 HTTPS 接口。输入框支持中文和英文语音听写。应用用 Android Keystore 生成的 AES-256 密钥和 GCM 模式加密保存配置。可在同一处替换或清除本机密钥。
