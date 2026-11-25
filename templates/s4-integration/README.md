# S/4HANA 只读集成

在目标 S/4HANA 发布并授权所需 OData API。从已批准的元数据文件运行 `npx cds import <metadata.edmx> --as cds`。在 CAP 的 cds.requires 中配置导入服务、OData 版本和 Destination 名称。在服务处理程序用 `cds.connect.to` 获取远程服务，通过显式字段映射暴露只读投影。在 DEV 验证授权、分页、超时和错误响应。私有网络连接按部署拓扑配置 Connectivity 与 Cloud Connector。
