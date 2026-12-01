---
name: fiori-ui5
description: Fiori Elements 与 SAPUI5的企业工作流程与验收要求
---
## 输入

确认需求、目标环境和可用的本地验证工具。使用合成数据。

## 工作步骤

1. 先验证 CAP 服务和 `$metadata`，记录服务路径、实体集与 OData 版本。用 Fiori MCP 的 `generate_fiori_app_cap` 从本地 CAP 项目生成 OData V4 List Report/Object Page 到 `app/`。也可使用 SAP Fiori tools 的图形向导。
2. 优先用 `UI.LineItem`、`UI.SelectionFields`、`UI.FieldGroup` 和 `UI.Facets` 表达界面。按 [物料分类参考](../../../docs/references/material-categories.md) 检查注解目标和 draft。
3. 检查 `manifest.json` 数据源、页面绑定和注解。在本地分别预览维护用户与查看用户，核对保存、取消、删除和空列表。
4. DEV 验收时核对 HTML5 应用入口、App Router 转发路径和登录令牌。用浏览器请求区分路由 404、认证 401 和授权 403。
参考 `docs/implementation.md` 和适用模板。遇到实际云资源、凭证或生产数据时交由环境负责人处理。

## 验收

记录变更文件、验证命令、结果及需由负责人确认的事项。
