# WordLeaf
词叶是支持 Android 7.0 及以上版本的离线中英词典。

[下载安装包](https://github.com/yuanfanggo/WordLeaf/releases/latest)

仓库仅维护源码及相关项目文件。APK、固件等构建产物统一上传至对应版本的 GitHub Release 附件。

### 自动发布

更新 AndroidManifest.xml 中的 versionName 和 versionCode，提交源码并推送与 versionName 一致的标签（例如 v1.2）。GitHub Actions 会构建 APK，验证应用签名，并将 WordLeaf.apk 附加到对应的 Release。主分支手动运行此工作流可用临时签名验证构建。

首次配置需在仓库的 Actions Secrets 中设置 ANDROID_KEYSTORE_BASE64（原版 PKCS#12 签名库的 Base64）和 ANDROID_KEYSTORE_PASSWORD（签名库密码）。工作流校验签名证书指纹，保证用户可覆盖安装升级。

### 免填密钥的长句服务

后端位于 backend，是 Cloudflare Worker。管理员在该目录运行 `npx wrangler deploy`，然后通过 `npx wrangler secret put OPENAI_API_KEY` 将新的模型密钥写入该服务。部署后将完整的 HTTPS 地址（路径为 /v1/sentence）设为 GitHub Actions 仓库变量 WORDLEAF_API_URL，本地打包时使用同名环境变量。安装者直接提交句子即可。

每日调用次数由 DAILY_REQUEST_LIMIT 控制，默认按 UTC 自然日全服务共 200 次，按发往模型的尝试计数。每次限 6000 个输入字符。密钥、模型、提示词和额度由服务端管理。
