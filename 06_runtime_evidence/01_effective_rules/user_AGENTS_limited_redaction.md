# User-level AGENTS.md


> Superpowers 技能套件已停用：不自动调用 `using-superpowers`，也不按原触发表调用相关流程技能。

## Skill 触发

| 场景 | Skill / 方法 |
|---|---|
| 读取 Office/PDF 或格式乱码 | 优先格式专用库；`markitdown` 仅作兼容兜底 |
| 编辑或创建 Word 文档 | `docx` |
| 搜索、验证真实文献 | `real-literature-trace` |
| 批量校验参考文献 | `crossref` |
| 科学论文图版 | `nature-figure` |
| 查找或安装能力 | `find-skills` |
| 编码实现 | `karpathy-guidelines` |
| `/neat`、整理文档、同步记忆、收尾 | `neat-freak` |

## 全局偏好

- 中文简洁回复，不加尾注式总结；直接陈述结论，少用“不是……而是……”式立论。
- 代码保持手术式修改：不改无关内容，不过度抽象；注释只解释非显然的 WHY。
- 安装新工具、Skill 或 MCP 前审查来源与安全性。

## 硬性约束

- 仅在明确要求时创建 README 或其他 Markdown；Codex 规则统一使用 `AGENTS.md`。
- 跨项目规则放用户级 `~/.codex/AGENTS.md`，项目规则放 `<project>/AGENTS.md`；不创建 `agent.md`。
- 不猜测 URL/API 端点；不主动提交 Git；禁止 force push、hard reset 和跳过 hooks。
- 编辑 Word 文档时不修改图片内容，除非用户确认。
- 编辑重要结构化文件时，先追加完整候选并通读，再经确认移除旧内容。
- 删除文件、目录、会话、分支或其他材料前，先列出目标并取得第二次确认。

## 读取与调试

- `.docx` 优先 `python-docx`/XML，`.pdf` 优先 `pypdf`，扫描件另行判断 OCR；其他格式使用对应专用库。旧 `.doc` 先识别真实格式，必要时只读转换，不改原件。
- 先验证再归因；比较正常与异常环境，最终确认修复时一次只改一个变量，并回退无效 workaround。
- Codex 第三方 API 故障先读 `<USER_HOME>\.codex\runbooks\codex-third-party-api-debug.md`，分别验证会话、模型请求、官方身份和桌面工具，以真实调用为准。

## 本地文件呈现

- 本地图片使用尖括号包裹的正斜杠绝对路径；定位文件优先给出 `explorer.exe /select,"完整路径"`。
- 可用 `E:\work\codex\local\bin\codex-file-link-local.ps1` 生成预览链接和定位命令；需要直接打开位置时加 `-Reveal`。
- Agent-Reach/OpenCLI 使用 `E:\work\codex\local\bin` 的隔离入口；账号和登录态细节只保存在 `E:\work\codex\local\private`。
