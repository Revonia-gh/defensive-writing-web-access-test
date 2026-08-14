# 华南喀斯特古蛋白保存研究

> 论文：华南喀斯特环境下古蛋白保存的红外光谱评价与重结晶陷阱——以照阳山遗址为例
> 导师要求：语言简明扼要、学术规范、去AI感；图版嵌入型居中；表格三线格

Codex 规范文件名固定为 `AGENTS.md`：用户级见 `~/.codex/AGENTS.md`，项目级见本文件；不创建 `agent.md`，不改 `CLAUDE.md`。

## 红线

- **禁止**英文俗名（Deer→Cervus sp.，sheep→Ovis sp. 等），必须用拉丁学名
- 避免大量重复出现"本文""本研究""我们"，优先用第三人称被动式（全文合计不超过 10 次）；正文禁止破折号（——）
- **禁止** DUIZHAO 命名，对照组用"对照组"/"Control"
- 马腿骨（Control_Horse_femur）正文中删除
- 图片内容修改需用户确认后才能执行

## 文件结构

> 2026-05-26 更新：论文写作区已从 `atr/.../analysis/paperhold/` 上提到根目录 `论文写作/`；旧 `paperhold/` 位置只保留迁移提示。

```
├── 论文写作/                  ← 当前完整论文、章节片段、手册审计、旧内容和移动记录
├── 图版/f2/species_new.csv   ← 样品清单（63件：57本地+6对照）
├── 图版/论文插图/             ← 论文插图主入口
├── maldi_analysis/01_raw/mzXML/
├── .claude/skills/           ← Claude 项目级 skill：aigc-reduce、docx-lifecycle，只读参考
├── .claude/hooks/            ← Claude 项目级 hook：academic-writing-check、protect-data-files，Codex 手动遵守
└── .claude/references/       ← 既有操作参考，只读引用
```

## 编辑约束

- 修改 .docx：`unpack.py` → 编辑 `document.xml` → `pack.py` → `validate.py`；打包前关闭 Word
- XML 文本跨 `<w:r>` 拆分用 ElementTree，不用字符串替换；避免丢失命名空间声明

## 写作规范补充

- 修订建议必须回到原文上下文核对；手册原文摘录必须包含完整段落或完整句子。
- 每条修订按“完整原文、修订建议、完整修订版、修改理由”组织。
- 替换稿禁用“因此，”作段落收束，禁用“不是……而是……”句式。
- 避免“由此可见”“综上所述”“过线”“假阳性”“假阴性”等模板化或检测式表述。
- 降 AIGC 只补研究语境、数据来源、方法细节、限制条件和作者判断；不得牺牲学术准确性。
- 英文文献三位及以上作者正文用 `et al.`，中文文献用“等”，禁止 `et al.等` 混用。
- 新增文献必须有 DOI、出版社页面、PubMed、期刊页面或权威数据库页面可追溯。
- `humanizer` 只作语言检查辅助，不采用口语化、情绪化、第一人称、幽默化建议。

## 深入文档

| 文档 | 内容 |
|------|------|
| `.claude/references/writing-conventions.md` | 去AI感、物种命名、引用格式、英文摘要、图表规范、筛选阈值引用、MALDI计数 |
| `.claude/references/sample-catalog.md` | 样品编号/类群/质谱对照表 |
| `.claude/references/docx-workflow.md` | docx XML 编辑详细流程 |
| `.claude/references/neat-freak-sync-matrix.md` | 知识同步矩阵与自检清单 |
| memory: `feedback_writing-guidelines` | 写作规范详细清单 |
| memory: `reference_thesis-conventions` | 英文摘要/MALDI/阈值引用补充 |
| memory: `reference_figure-index` | 每张图版最新脚本与输出位置速查 |

## 知识同步

触发词 `/neat`、整理一下、收尾等 → 自动调用 `neat-freak` skill；尺寸：AGENTS.md ≤ 60 行 | MEMORY.md ≤ 20 行 | 单条 memory ≤ 100 行。

## 英文化修订长期控制

- 英文论文修订以 `paper/english_conversion_20260709/revision_control.txt` 为唯一长期控制文件；新对话执行前必须先读该文件，再读当前主稿和必要中文原稿。
- 当前英文主稿以 `paper/english_conversion_20260709/draft/meiling_palaeoprotein_preservation_manuscript_expanded_faithful_with_revised_figures.docx` 为准；不得另建同作用多版本 Word。
- 任何执行都必须回查用户最初提示词中的固定基准：引言三段式、图 3-8 的 *Ursus*/*Ovis* 对照问题、讨论结论去重复、参考文献逐条核验、Nature palaeoproteomics 风格、低 AI 痕迹。
- 每轮结束只更新一个控制文件；删除 Word、Markdown、图片、渲染页、检查中间件前必须列清单并获得双重确认。
