# 首个 CAP/Fiori 项目代码参考

在仓库根目录启动 OpenCode，先让 `btp-architect` 将需求拆为本地 CRUD、Fiori 页面、DEV 发布三个验收步骤。把 `templates/cap-full-stack` 的干净源码复制到工作区内的新业务目录，保留依赖锁文件。以下片段用于业务副本。替换原 Products 模型、服务和对应的断言测试，使用合成测试数据。

## CAP 模型与服务

`db/schema.cds`

```cds
namespace demo.catalog;

using { cuid, managed } from '@sap/cds/common';

@assert.unique: { byCode: [code] }
entity Categories : cuid, managed {
  code   : String(20) @mandatory;
  name   : String(100) @mandatory;
  active : Boolean default true;
}
```

`srv/categories.cds`

```cds
using { demo.catalog as db } from '../db/schema';

@path: '/categories'
service CategoryService @(requires: 'authenticated-user') {
  @restrict: [
    { grant: 'READ', to: 'CategoryViewer' },
    { grant: '*', to: 'CategoryMaintainer' }
  ]
  entity Categories as projection on db.Categories;
}
```

将以下条目合并进现有 `package.json` 的 `cds.requires.auth`。保留原有生产 HANA/XSUAA 配置。

```json
{
  "[development]": {
    "kind": "mocked",
    "users": {
      "alice": { "roles": ["CategoryMaintainer"] },
      "bob": { "roles": ["CategoryViewer"] }
    }
  },
  "[production]": { "kind": "xsuaa" }
}
```

在副本目录执行 `npm ci` 和 `npm start`。用另一个 PowerShell 按顺序发请求。该示例在添加草稿功能以前运行。

本地模拟身份使用空密码的 Basic 认证。下面的请求生成不同的业务编码，便于重复测试。

```powershell
$uri = 'http://localhost:4004/categories/Categories'
$headers = @{ Authorization = 'Basic YWxpY2U6' }
$code = 'TEST-' + [guid]::NewGuid().ToString('N').Substring(0, 8)
$body = @{ code = $code; name = '包装材料' } | ConvertTo-Json
$row = Invoke-RestMethod -Uri $uri -Method Post -Headers $headers -ContentType 'application/json' -Body $body
$item = "$uri($($row.ID))"
Invoke-RestMethod -Uri $item -Headers $headers
Invoke-RestMethod -Uri $item -Method Patch -Headers $headers -ContentType 'application/json' -Body '{"active":false}'
Invoke-RestMethod -Uri $item -Headers $headers
Invoke-RestMethod -Uri $item -Method Delete -Headers $headers
curl.exe -i -u 'bob:' $uri
```

把这些行为纳入项目测试。检查 PATCH 后 `active` 为 `false`、删除后读取返回 `404`、匿名请求返回 `401`、`bob` 读取成功但写入返回 `403`，以及重复编码和缺少必填字段被拒绝。随后运行 `npm test` 和 `npm run build`。

## Fiori List Report 和 Object Page

用 SAP Fiori tools 的 Application Generator 选择 List Report/Object Page、Local CAP Project、`CategoryService` 和 `Categories`，输出到业务项目的 `app/`。在 `srv/ui.cds` 增加服务注解。

```cds
using { CategoryService } from './categories';

annotate CategoryService.Categories with @(
  odata.draft.enabled,
  UI.LineItem: [
    { Value: code },
    { Value: name },
    { Value: active }
  ],
  UI.SelectionFields: [code, active],
  UI.FieldGroup #Details: {
    Data: [{ Value: code }, { Value: name }, { Value: active }]
  },
  UI.Facets: [
    { $Type: 'UI.ReferenceFacet', Label: '分类信息', Target: '@UI.FieldGroup#Details' }
  ]
);
```

启用 draft 后，按 `$metadata` 使用草稿写入及激活协议，并通过预览验收保存和取消。已激活记录的请求需要按元数据处理 `IsActiveEntity`。上节的直接写入请求用于启用 draft 前的基线。

## HANA、XSUAA 与发布

- 从模板 MTA 的 CAP 服务、HDI deployer 和 `hana/hdi-shared` 资源开始。为新项目设置独立 ID，检查构建产物 `gen/srv`、`gen/db` 以及对应绑定。DEV 和 PROD 使用各自的 HDI 容器。
- 运行 `npx cds compile srv --to xsuaa` 检查生成的角色和 scopes。把安全描述接入业务 MTA 的 XSUAA 资源并核对环境命名。由平台负责人给测试用户分配角色集合。
- 根据租户选定的 Fiori 入口配置 HTML5 应用内容部署和 CAP 路由。预览通过后，用真实登录用户验收 DEV 入口。
- 由操作员在独立会话执行 [实施与发布手册](../implementation.md)。对现有数据的结构变更先在 DEV 验证迁移和回滚兼容性，记录 MTAR SHA-256。通过 DEV 验收后按审批晋升同一份 MTAR。

## S/4 只读查询

先用 `npx cds import <metadata.edmx> --as cds` 导入获批元数据。在 `cds.requires` 中用导入的服务名、模型路径和 OData 版本配置远程服务，DEV 和 PROD 使用各自的 Destination。以下例子假设外部服务名为 `ReferenceApi`，导入模型提供 `ReferenceCategories`，并且 CAP 服务中的同名只读实体是它的投影。实际命名和可公开字段以获批元数据为准。

```js
const cds = require('@sap/cds');

module.exports = class CategoryService extends cds.ApplicationService {
  async init() {
    const referenceApi = await cds.connect.to('ReferenceApi');

    this.on('READ', 'ReferenceCategories', (request) => {
      return referenceApi.run(request.query);
    });

    return super.init();
  }
};
```

将 handler 放在对应服务 CDS 同名的 JavaScript 文件中。为远程投影明确限制公开字段和读取角色。先用模拟远端验证查询映射，再在 DEV 验证过滤、分页、鉴权和超时。私有网络的 Destination、Connectivity 和 Cloud Connector 由平台负责人按实际环境配置。

## 来源与进一步查阅

原创建议和代码片段以本仓库 CAP Node.js 模板为基线。上游 sap-skills 使用 GPL-3.0，本参考通过链接指向上游资料。

| 主题 | 上游技能 | 官方资料 |
| --- | --- | --- |
| CAP 建模、服务、测试 | [sap-cap-capire](https://github.com/secondsky/sap-skills/tree/main/plugins/sap-cap-capire) | [CAP 文档](https://cap.cloud.sap/docs/) |
| Fiori 生成和预览 | [sap-fiori-tools](https://github.com/secondsky/sap-skills/tree/main/plugins/sap-fiori-tools) | [SAP Fiori Elements 生成教程](https://developers.sap.com/tutorials/fiori-tools-cap-create-application/) |
| HANA 与 Cloud Foundry | [sap-hana-cli](https://github.com/secondsky/sap-skills/tree/main/plugins/sap-hana-cli)、[sap-btp-cloud-platform](https://github.com/secondsky/sap-skills/tree/main/plugins/sap-btp-cloud-platform) | [CAP Cloud Foundry 部署](https://cap.cloud.sap/docs/guides/deploy/to-cf) |
| S/4 远程服务 | [sap-btp-connectivity](https://github.com/secondsky/sap-skills/tree/main/plugins/sap-btp-connectivity) | [CAP 远程服务](https://cap.cloud.sap/docs/guides/using-services) |
