# Col6Forge SelfWiki 系统契约

本文件定义跨版本保持稳定的文档治理规则。项目当前事实与历史证据统一位于本地 `selfwiki/`，可执行要求留在代码真源。

## 真源优先级

发生冲突时，从高到低采用：

1. 源码、构建图、运行行为和可重复测试结果。
2. 可执行注册表与 Project Contract。
3. 从代码真源生成的文档。
4. `selfwiki/` 中已核验的当前项目说明。
5. `selfwiki/archive/` 中的历史资料。

低层可以解释或链接高层，但不能覆盖高层。发现冲突时先按高层事实工作，再修正失真的低层投影。

## 生命周期

| 类别 | 默认位置 | 更新模型 | 权威范围 |
| --- | --- | --- | --- |
| current | `selfwiki/`（不含 `archive/`） | 原位替换 | 当前架构、流程、边界和状态 |
| generated | `docs/constraints.md` 等 | 从代码重新生成 | 对代码真源的只读投影 |
| public | `README.md`、`docs/` | 审核后更新 | 对用户承诺的用法和接口 |
| archive | `selfwiki/archive/` | 保留证据 | 调查、旧方案、旧基线和原始记录 |

类别由内容所有权决定，不由文件是否容易访问决定。归档资料永远不是当前行为真源。

## 内容归属

- 架构现状、稳定模块边界和依赖方向属于 `selfwiki/architecture/`。
- 开发、测试、发布和维护流程属于 `selfwiki/development/`。
- 易变化的通过率、失败簇和最近基线只属于一个 `selfwiki/status/` 当前快照。
- 文档与 Skill 的项目落地情况属于 `selfwiki/governance/`。
- 一次性调查、比较、计划原稿和被替代的快照属于 `selfwiki/archive/`。
- 可机器执行的要求属于代码注册表；手写文档只链接其生成投影。
- 面向用户的稳定安装和使用契约属于 `README.md` 或 `docs/` 的唯一所有者。

## 更新与迁移

1. 先确定事实的唯一所有者，再修改最小页面。
2. 当前事实变化时原位改写；禁止追加 `addendum` 或并存第二份“当前”说明。
3. 状态快照整体替换，并保留核验日期、命令和统计口径。
4. 被替代的调查或快照移入对应 archive 分类；保留原始背景，不删除证据。
5. 从历史资料恢复内容前，先用更高优先级真源重新核验，再写入 current。
6. 移动或改名后更新入口索引和所有活动链接。
7. 不在多个层级复制同一规则；下游页面使用链接和项目实例说明。

## 本地资料 Git 契约

`selfwiki/` 必须存在，并同时满足：

- tracked entries = 0；
- staged entries = 0；
- ignored entries = 0；
- 文件以可见的未跟踪状态存在，且不进入提交。

不要对它运行 `git add`，也不要写入仓库、工作树或全局 ignore。不得建立并行的第二内部文档根。Git 没有 pre-add hook；项目检查负责检测三态，pre-commit hook 只负责在提交前最后阻断。任一不变量失效时停止文档变更并先报告状态。

## 当前页面质量契约

- 使用 UTF-8 无 BOM、LF 和末尾换行。
- `selfwiki/archive/` 之外的每个 Markdown 页面包含 `状态` 与 `YYYY-MM-DD` 核验日期。
- `selfwiki/README.md` 直接索引每个活动 Markdown 页面及 `archive/README.md`。
- 使用仓库相对链接；活动页面的本地链接必须可解析。
- 不把缓存、临时日志或个人绝对路径作为长期证据。
- 历史资料全部位于 `selfwiki/archive/`，并由其 `README.md` 导航。

当前页面最小页头：

```markdown
# 页面标题

状态：当前有效
最近核验：YYYY-MM-DD
```

状态快照可以使用更具体的状态值和 `核验日期` 字段，但仍须使用同一日期格式。

## 文档与 Skill 边界

- `SKILL.md` 保存触发条件、读取路由和短执行流程。
- `references/` 保存执行任务时按需读取的长期领域契约。
- `scripts/` 保存重复、脆弱且应确定性执行的检查或部署操作。
- `selfwiki/` 保存项目当前实例，不复制本 reference 的通用规则。
- Skill 不保存易变状态数字，不创建 README、安装指南、changelog 或过程记录。
