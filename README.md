# SAP BTP AI Engineering Framework

面向 Windows、OpenCode 和 SAP BTP Cloud Foundry 的首版开发框架。用七个专业 Agent 协作交付 CAP、Fiori、HANA 和 S/4HANA 项目。默认从本地 CAP OData V4 示例开始。

## Windows 快速开始

准备 PowerShell 7.2+、Git、Node.js 22.9+ 或 24、npm 和 OpenCode v2。使用 OpenCode 支持的企业模型配置，凭证由操作员在本机配置。CAP、Fiori 和 UI5 MCP 默认启动，首次启动需能从 npm 下载依赖。

```powershell
pwsh -File scripts/Test-Framework.ps1 -CheckOpenCode
opencode
Set-Location templates/cap-full-stack
npm ci
npm test
npm start
````

在另一个 PowerShell 窗口访问 `http://localhost:4004/catalog/Products` 之前，请以 CAP 开发模拟身份登录。示例使用 CAP 自带的本地模拟用户，见实施手册。Agent 与 Skill 在仓库根目录自动发现。

- [实施与发布手册](docs/implementation.md)
- [MCP 与 Skills 清单](docs/mcp.md)
- [首个 CAP/Fiori 项目代码参考](docs/references/material-categories.md)
- [模板目录](templates/)
