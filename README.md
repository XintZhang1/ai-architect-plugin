# AI Architect

`ai-architect-plugin` 是面向软件工程的 Codex 插件，原名 `dsh-architect`。它让 Codex 沿项目已有架构推进，从最小可用流程入手，用必要的检查和真实样例验证交付结果。当前版本为 **0.1.0**，技能调用名为 `architect`。

## 安装

在支持插件市场的 Codex CLI 中运行：

```sh
codex plugin marketplace add XintZhang1/ai-architect-plugin
codex plugin add ai-architect-plugin@ai-architect-marketplace
codex plugin list --marketplace ai-architect-marketplace
```

更新时，可用 `codex plugin marketplace upgrade ai-architect-marketplace` 拉取市场更新，再运行安装命令。已有旧版时，启用新版后可停用旧插件，避免两套启动钩子同时加载。

## 使用

在 Codex 中调用 `architect`，并说明本次要交付什么。例如：

> 使用 architect 沿现有设计修复这个导出问题。先用失败样例复现，修复后走一遍实际导出入口。

- **设计与实现** — 先读与目标相关的计划、代码和工作区改动。复用已有接口，先打通一条从输入到结果的路径，再补齐本次需求。
- **调试与验证** — 先复现，再修根因。用原失败输入验证修复，按项目约定完成必要检查，并用代表实际使用的样例验收。
- **并行与交接** — 每个任务有独立负责人和记录，联合验证等实际依赖就绪后再执行。需要记录时，使用 `docs/architect/tasks/` 和共享索引 `docs/architect/progress.md`。

## 启动钩子

插件包含 Windows PowerShell 钩子，在 Codex 会话和子代理启动时读取随插件附带的工程指导。钩子只读取插件内的提示文件，向 Codex 返回上下文。自动加载取决于宿主的钩子设置与信任状态。技能也可以手动调用。

## 文件入口

- [architect 技能](plugins/ai-architect-plugin/skills/architect/SKILL.md)
- [工程检查示例](plugins/ai-architect-plugin/skills/architect/references/examples.md)
- [任务记录模板](plugins/ai-architect-plugin/skills/architect/assets/progress-template.md)
