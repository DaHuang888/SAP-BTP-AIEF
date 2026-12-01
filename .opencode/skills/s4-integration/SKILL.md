---
name: s4-integration
description: S/4HANA 集成的企业工作流程与验收要求
---
## 输入

确认需求、目标环境和可用的本地验证工具。使用合成数据。

## 工作步骤

1. 记录获批 OData API、元数据版本、目标实体和最小字段。由系统负责人确认认证方式及网络路径。
2. 用 `npx cds import <metadata.edmx> --as cds` 导入批准的元数据。为远程服务配置 `cds.requires` 的模型、OData 版本与 Destination 名称。
3. 在 CAP 定义只读投影并转发 READ。保持翻页、过滤及字段约束，避免把远程实体误当成本地表；参考 [只读服务代码](../../../docs/references/material-categories.md#s4-只读查询)。
4. 本地先用模拟数据验证合同。由平台人员配置 DEV Destination，私网连接按拓扑检查 Connectivity、Cloud Connector 映射及认证。记录分页、访问拒绝、超时和上游不可用时的行为。
参考 `docs/implementation.md` 和适用模板。遇到实际云资源、凭证或生产数据时交由环境负责人处理。

## 验收

记录变更文件、验证命令、结果及需由负责人确认的事项。
