# Col6Forge 开发约束入口

可执行约束的唯一真源是 `devtools/constraints/contracts/catalog.zig`，公开生成页为 [`constraints.md`](constraints.md)。

`selfwiki/` 是本地、未跟踪、未暂存且未忽略的项目内部资料，不属于公开仓库契约，也不得覆盖源码注册表或生成文档：

- `selfwiki/` 当前层解释架构、流程和状态；
- `selfwiki/archive/` 保存历史调查、旧方案和旧基线。

所有公开文档使用 UTF-8、无 BOM、LF。错误码文档和 Project Contract 文档必须通过仓库生成器更新，不手工维护平行清单。
