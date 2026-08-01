# setup-gpt

> Windows 一键安装 ChatGPT 桌面版。

无需手动配置命令行环境。双击一个批处理文件，脚本会自动检查 `winget`，在缺失时安装它，然后通过 Microsoft Store 安装官方 ChatGPT 应用。

## 一键安装

1. 下载本仓库中的 [`install-chatgpt.bat`](./install-chatgpt.bat)。
2. 双击运行 `install-chatgpt.bat`。
3. Windows 弹出“用户账户控制”时，选择“是”。
4. 等待安装完成，然后从开始菜单打开 **ChatGPT** 并登录。

> 脚本需要管理员权限，并会自动请求授权。

## 它会做什么

```text
双击脚本
  ├─ 请求管理员权限
  ├─ 检查 winget
  │   └─ 如缺失：安装 Microsoft App Installer 及依赖
  └─ 从 Microsoft Store 安装官方 ChatGPT
```

脚本使用的 Microsoft Store 产品 ID 为 `9PLM9XGG6VKS`。

## 系统要求

- Windows 10 或 Windows 11
- 可用的网络连接
- 管理员权限
- 能够访问 GitHub 与 Microsoft Store 服务

## 常见问题

### 安装窗口提示失败

请确认网络连接正常，并右键脚本选择“以管理员身份运行”后重试。

### 找不到 ChatGPT

安装完成后，在 Windows 开始菜单中搜索 `ChatGPT`。如果仍未出现，请打开 Microsoft Store，检查下载与更新页面。

### winget 安装失败

可先从 Microsoft Store 手动安装或更新 **App Installer（应用安装程序）**，然后再次运行脚本。

## 安全说明

批处理脚本会以管理员权限运行。建议下载后先用文本编辑器查看 [`install-chatgpt.bat`](./install-chatgpt.bat) 的内容，确认无误后再执行。

本项目不是 OpenAI 官方项目；它只是一个便捷安装脚本。ChatGPT 应用本身由 Microsoft Store 提供和安装。

## 手动安装

如果不想运行脚本，也可以在 Microsoft Store 中搜索 **ChatGPT**，或在已有 `winget` 的终端中运行：

```powershell
winget install --id 9PLM9XGG6VKS -e --source msstore --accept-package-agreements --accept-source-agreements
```
