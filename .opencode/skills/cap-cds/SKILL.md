---
name: cap-cds
description: CAP 与 CDS 服务开发的企业工作流程与验收要求
---
## 输入

确认需求、目标环境和可用的本地验证工具。使用合成数据。

## 工作步骤

1. 检查项目的 `package.json` 和 lockfile。沿用现有 CAP Node.js 版本和开发/生产配置。从 `db/` 的实体建模开始，在 `srv/` 用投影公开必要字段。
2. 简单 CRUD 使用 CAP 通用处理器。字段校验先考虑 `@mandatory` 和 `@assert.unique`，跨字段或业务状态校验再添加 handler。
3. 在服务端区分查看和维护角色。用本地模拟用户验证两种角色，通过生产 XSUAA 配置及角色集合验收真实权限。
4. 先用 SQLite 验证 OData，再按 Fiori 编辑需求启用 draft。启用后验证激活和取消，把直接 CRUD 的写入测试调整为草稿流程。
5. 按 [物料分类参考](../../../docs/references/material-categories.md) 对照模型、服务、测试及 XSUAA 描述。
参考 `docs/implementation.md` 和适用模板。遇到实际云资源、凭证或生产数据时交由环境负责人处理。

## 验收

记录变更文件、验证命令、结果及需由负责人确认的事项。
