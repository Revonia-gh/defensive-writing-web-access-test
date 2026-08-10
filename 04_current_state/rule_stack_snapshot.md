# 规则栈快照：供 GPT-5.6 Pro 审核

## 审核问题

请判断以下规则栈是否因长度、重复、冲突或职责混合而诱发防御性写作。不要假定“仓库中存在的文件”都会自动加载；先区分固定上下文、任务触发 Skill、按需参考资料和历史控制记录。

## 当前模型配置

- 模型：`gpt-5.6-sol`
- reasoning effort：`max`
- 这只能说明当前配置允许更多探索和验证，不能证明 `max` 导致防御性写作。
- Pro mode 与 reasoning effort 是独立变量，不应把“网页 Pro”简单等同于更高 reasoning effort。

## 可能进入英文修订上下文的固定栈

以下为 2026-08-10 本地原件的物理行数和字节数；总计 709 行。脱敏副本的行数因说明文字和占位符不同，不用于替代原始计数。

| 层 | 原件物理行 | 非空行 | Bytes | 公开材料 |
|---|---:|---:|---:|---|
| 用户级 `AGENTS.md` | 46 | 32 | 2,533 | `06_runtime_evidence/01_effective_rules/user_AGENTS_limited_redaction.md` |
| 项目级 `AGENTS.md` | 67 | 50 | 4,465 | `06_runtime_evidence/01_effective_rules/project_AGENTS_limited_redaction.md` |
| 长期 `revision_control.txt` | 432 | 376 | 140,433 | `06_runtime_evidence/02_revision_control/revision_control_limited_redaction.txt` |
| `academic-humanizer/SKILL.md` | 103 | 73 | 7,287 | `06_runtime_evidence/03_skills/academic-humanizer/SKILL.md` |
| `writing-conventions.md` | 61 | 40 | 3,206 | `06_runtime_evidence/01_effective_rules/writing_conventions_limited_redaction.md` |
| **合计** | **709** | **571** | **157,924** | 见上 |

## 按需 Skill 与参考材料

`aigc-reduce` 不在上述 709 行基线中。仓库包含它，是为了让 Pro 审查潜在交互，而不是声称每次任务都会全部注入：

| 材料 | 物理行 | 典型加载方式 |
|---|---:|---|
| `aigc-reduce/SKILL.md` | 124 | Skill 被触发后读取 |
| `references/ai-patterns.md` | 107 | Skill 按需引用 |
| `references/replacement-tables.md` | 334 | Skill 按需引用 |
| `scripts/aigc_scan.py` | 334 | 执行脚本；不应默认作为自然语言规则全文加载 |

用户级 general `humanizer/SKILL.md` 另有 412 行。它不应无条件计入固定 709 行，但 2026-08-04 的真实 humanization 运行确认同时使用了 general humanizer 与 academic overlay。`aigc-reduce` 还引用一个本地不存在的 `detection-principles.md`；缺失记录见 `06_runtime_evidence/03_skills/aigc-reduce/references/detection-principles.MISSING.md`。

若错误地把 Skill、两份参考表和脚本全文都放入提示，上下文会从 709 行扩张到 1,608 行。合理审核必须分别评估“必读”“触发后读”“引用时读”和“只执行不读”。

## 直接冲突与放大链

1. 项目规则原件第 41 行把“限制条件”列为降 AIGC 时可以补充的内容，可能被理解为主动寻找新 caveat。
2. 写作约定原件第 15 行把某类推论统一改为“尚待更多样品检验”，直接生成模板式未来研究声明。
3. `academic-humanizer` 第 12、13、56、79 行要求保存主张强度、不得捏造不确定性、保持证据相称，并保护已存在的限制和边界。这能防止误删真实 caveat，却会保存上游已经加入的多余降调。
4. 同一 Skill 第 70 行只允许一次残余模式审计，能够抑制循环改写；这一保护与长期控制文件要求反复回查历史基准之间仍可能产生张力。
5. 长期控制文件同时承担当前规则、论文事实、阶段决策和历史日志。它是 709 行栈中最大的单层，也是最应拆分“活跃规则”和“历史记录”的对象。

## 已有保护，不应重复添加黑名单

现有规则已经处理否定转折、机械并列、模板过渡、重复结论、语义漂移和循环修改。继续增加禁词表可能只让模型迁移到新模板。需要审核的是句子在论证中的功能，以及相同限制是否跨段重复。

项目的真实研究问题包含方法适用边界和多类证据角色，因此不能把所有 caveat 一律移到文末。会改变当前结果解释的限定应靠近证据；跨段重复、常识性免责声明和不改变解释的套话可以合并。

## 官方 OpenAI 文档提供的检验基线

[Official OpenAI GPT-5.6 model guidance](https://developers.openai.com/api/docs/guides/latest-model) 建议精简重复指令、每条规则只陈述一次、一次移除一组指令后用相同代表性任务复验。官方同时建议把 `max` 留给最困难的质量优先任务，并与 `xhigh` 比较；Pro mode 与 reasoning effort 应独立选择和评估。

## 请 Pro 输出

1. 标出跨文件完全重复、功能重复和相互冲突的规则。
2. 区分必须长期固定、仅在论文修订时加载、仅在特定文件格式下加载和只应存档的内容。
3. 判断 432 行长期控制中“活跃规则与历史日志共存”是否是主要负担；不要要求公开未发表正文。
4. 提出最小化后的层级结构，并说明每条删除或移动建议会不会损害科学保真。
5. 设计同一短段落的四格测试：当前栈/精简栈 × `max`/`xhigh`。一次只改变一个因素。
6. 评估以下统一候选规则是否可执行：

> 主张强度与证据相称；会改变当前结论解释的限定语留在原处；跨段重复和全局性局限只陈述一次；不得新增模板式免责声明，也不得删去实质性反例、报告规范要求或关键不确定性。
