# MCP 与 Skills 清单

| 能力 | 上游 | 首版配置 |
| --- | --- | --- |
| CAP | [cap-js/mcp-server](https://github.com/cap-js/mcp-server) | 默认启用，辅助 CAP 建模和服务开发 |
| Fiori | [SAP open-ux-tools](https://github.com/SAP/open-ux-tools/tree/main/packages/fiori-mcp-server) | 默认启用，用 `generate_fiori_app_cap` 生成本地 CAP 的 Fiori Elements 应用 |
| UI5 | [UI5/mcp-server](https://github.com/UI5/mcp-server) | 默认启用，按需查询 UI5 API 和开发资料 |
| BTP CF | [lemaiwo/btp-cf-mcp-server](https://github.com/lemaiwo/btp-cf-mcp-server) | 社区候选，先逐个审核工具权限，首版通过 CF CLI 发布 |
| SAP 文档 | [marianfoo/mcp-sap-docs](https://github.com/marianfoo/mcp-sap-docs) | 社区候选 |
| OpenCode Skills 格式 | [OpenCode Skills](https://opencode.ai/docs/skills/) | 七个企业 Skill 随仓库交付 |

在仓库根目录运行 `opencode mcp list`，确认 `cap`、`fiori`、`ui5` 都已连接，再启动 `opencode`。首次连接需要 npm 下载固定版本及依赖。如果首次查询显示空列表，稍候重试，或运行 `pwsh -File scripts/Test-Framework.ps1 -CheckOpenCode` 等待状态就绪。使用本地 CAP 与合成数据验证页面，在 PowerShell 启动预览并用浏览器访问即可。

已有本地 `opencode.jsonc` 时，检查是否覆盖这三个服务。OpenCode v2 使用 `mcp.servers` 和 `disabled`。覆盖已有服务时复制完整服务条目，再改需要调整的字段。需要禁用某个服务时设 `disabled: true`。发布身份与 MCP 开发会话继续按仓库工程规则隔离。 [OpenCode MCP 配置](https://opencode.ai/docs/mcp-servers/)

上游 CAP Skill 可从 [capire/skills](https://github.com/capire/skills) 获取。先审查具体版本和许可，再复制所需 Skill 到 .opencode/skills。
