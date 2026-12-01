---
name: btp-architecture
description: BTP 架构与任务协调的企业工作流程与验收要求
---
## 输入

确认需求、目标环境和可用的本地验证工具。使用合成数据。

## 工作步骤

1. 确认业务对象、字段、唯一键、维护人与查看人，以及是否需要 S/4 数据。区分由 CAP 管理的数据和来自 S/4 的参考数据。
2. 将用户操作映射到 CAP 服务、Fiori 页面和数据所有者。首个 CRUD 先完成本地 CAP/SQLite，随后接入 Fiori，最后验证 DEV 的 HDI 与身份服务。
3. 把模型和授权交给 `cap-cds`，页面交给 `fiori-ui5`，持久化交给 `hana-cloud`，远程 API 交给 `s4-integration`，最后由 `btp-testing` 和 `cf-release` 产出验收及发布材料。
4. 记录每环境的依赖、负责人及验收证据。采用 [物料分类参考](../../../docs/references/material-categories.md) 拆分首个迭代。
参考 `docs/implementation.md` 和适用模板。遇到实际云资源、凭证或生产数据时交由环境负责人处理。

## 验收

记录变更文件、验证命令、结果及需由负责人确认的事项。
