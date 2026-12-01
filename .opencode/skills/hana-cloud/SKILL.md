---
name: hana-cloud
description: HANA Cloud 与 HDI的企业工作流程与验收要求
---
## 输入

确认需求、目标环境和可用的本地验证工具。使用合成数据。

## 工作步骤

1. 检查生产配置使用 HANA，并核对 `mta.yaml` 的 CAP 服务、HDI deployer 和 `hana/hdi-shared` 资源之间的绑定。
2. 执行本地生产构建，检查 `gen/db` 下的生成物。合成数据留在 `test/data`，检查制品内容。
3. 对已有表审查加列、缩短字段、改变类型、唯一性约束和删除字段对现有数据的影响。涉及数据转换时记录执行顺序、备份、恢复和应用版本兼容性。
4. 由平台负责人确认 DEV/PROD 的 HANA 实例和独立 HDI 容器。由操作员在 DEV 验证写入、重启后读取及清理。参见 [代码与发布参考](../../../docs/references/material-categories.md)。
参考 `docs/implementation.md` 和适用模板。遇到实际云资源、凭证或生产数据时交由环境负责人处理。

## 验收

记录变更文件、验证命令、结果及需由负责人确认的事项。
