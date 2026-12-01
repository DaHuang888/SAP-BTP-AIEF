---
name: cf-release
description: BTP CF 构建与发布评审的企业工作流程与验收要求
---
## 输入

确认需求、目标环境和可用的本地验证工具。使用合成数据。

## 工作步骤

1. 检查 MTA 中各模块、构建路径、XSUAA、HDI、入口路由及可选的 Destination/Connectivity 绑定。
2. 从业务项目目录执行 `npm ci`、`npm test`、`npm run build`、`mbt build`。审查 MTAR 并记录源码提交和 SHA-256。
3. 向操作员交付 [发布手册](../../../docs/implementation.md) 中的计划与执行命令。目标配置需要两套有效环境。操作员用各环境独立的 PowerShell 和 CF_HOME 登录，核对 API、org、space 及 GUID。
4. PROD 复用 DEV 验收的 MTAR，附变更审批、角色和绑定差异、迁移顺序、恢复方案。失败时先核对 MTA 操作状态和 HANA 变更，再决定恢复措施。
参考 `docs/implementation.md` 和适用模板。遇到实际云资源、凭证或生产数据时交由环境负责人处理。

## 验收

记录变更文件、验证命令、结果及需由负责人确认的事项。
