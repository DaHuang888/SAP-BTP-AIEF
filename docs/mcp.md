# MCP 与 Skills 清单

| 能力 | 上游 | 首版配置 |
| --- | --- | --- |
| CAP | [cap-js/mcp-server](https://github.com/cap-js/mcp-server) | 已配置，默认关闭 |
| Fiori | [SAP open-ux-tools](https://github.com/SAP/open-ux-tools/tree/main/packages/fiori-mcp-server) | 已配置，默认关闭 |
| UI5 | [UI5/mcp-server](https://github.com/UI5/mcp-server) | 已配置，默认关闭 |
| BTP CF | [lemaiwo/btp-cf-mcp-server](https://github.com/lemaiwo/btp-cf-mcp-server) | 社区候选，先逐个审核工具权限，首版通过 CF CLI 发布 |
| SAP 文档 | [marianfoo/mcp-sap-docs](https://github.com/marianfoo/mcp-sap-docs) | 社区候选 |
| OpenCode Skills 格式 | [OpenCode Skills](https://opencode.ai/docs/skills/) | 七个企业 Skill 随仓库交付 |

将需要试点的 MCP 复制到本地 opencode.jsonc，固定审核通过的 npm 具体版本，再设 enabled 为 true。使用 opencode mcp list 检查连接。只在隔离的 DEV 工作区和账户下试点，MCP 进程继承的环境变量需要由操作员控制。OpenCode v2 的配置迁移见[迁移说明](https://opencode.ai/docs/migrate-v1/)。

上游 CAP Skill 可从 [capire/skills](https://github.com/capire/skills) 获取。先审查具体版本和许可，再复制所需 Skill 到 .opencode/skills。
