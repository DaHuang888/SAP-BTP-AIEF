# 实施与发布

## 本地开发

从仓库根目录运行 OpenCode。由 btp-architect 拆分任务，分别交给 CAP、Fiori、HANA、集成、测试及 CF 发布工程师。仓库 Skills 记录对应步骤，其规则由 AGENTS.md 统一。OpenCode 的工具审批属于交互控制，发布账号和密钥仍需与 Agent 进程隔离。

在 CAP 模板目录运行 npm ci、npm test、npm run build 和 npm start。本地使用 SQLite 及 CAP 模拟认证，可用合成测试用户 alice，密码留空，访问 /catalog/Products。生产配置要求 XSUAA 和 HANA。

## DEV 试点

复制 CAP 模板到项目目录。依照其他模板完成 Fiori Elements、HDI、S/4HANA Destination，并审查已有 MTA 描述，安装目标适用版本的 CF CLI、MultiApps 插件、MBT 与构建工具。运行 npm ci、npm test 和 mbt build。记录源码提交和 MTAR 的 SHA-256。DEV 账号只授予 DEV 所需权限。操作员使用独立 CF_HOME 登录并选定目标。

将目标配置示例复制到 targets.local.json，填写真实 API、组织、空间和经平台负责人确认的空间 GUID。发布命令先生成计划，再由操作员显式添加 -Execute。计划校验目标配置和文件摘要，执行还校验当前 CF 目标。

```powershell
pwsh -File scripts/Deploy-Cf.ps1 -Stage DEV -Targets targets.local.json -Artifact path/to/app.mtar -Sha256 <已记录的64位摘要>
````

完成 DEV 验收后，记录 OData、Fiori、HANA、S/4HANA 集成和权限的测试证据。

## PROD 发布与回滚

从受控制品库取得 DEV 验收的同一 MTAR 和独立审批记录中的摘要。使用专属发布身份及独立的 CF_HOME。执行前审核 MTA 扩展需求、服务绑定、迁移和回滚兼容性。将示例命令的 DEV 改为 PROD，并在审批后添加 -Execute -ChangeId <已批准变更号>，按提示输入变更号与摘要。脚本校验输入，审批真实性由发布流程负责。部署后检查应用健康和只读业务查询。失败时先查看 MTA 操作状态，确认数据迁移可逆性，再用批准的上一版本制品恢复或执行数据恢复方案。
