# 脱敏记录

## 已执行处理

1. 小红书分享地址删除 `source`、`xhsshare`、`xsec_token`、`xsec_source` 等查询参数，只保留公开页面 ID。
2. 评论者账号统一改为编号；发布者账号因属于公开帖元数据而保留。
3. 推广型评论只记录其存在，不保留联系方式、账号或交易入口。
4. Windows 用户目录、项目绝对根和其他含直接身份信息的私有根路径替换为 `<USER_HOME>`、`<PROJECT_ROOT>` 或 `<PRIVATE_PATH_n>`；不含身份信息的相对目录、运行时设置和文件职责保留。
5. 不复制 API key、访问令牌、Cookie、登录态或浏览器缓存。
6. 不复制完整 Word/PDF 稿件、原始图像或原始数据；经用户授权保留完整长期控制、样品和研究语境，以及真实修订涉及的 13 个完整段落。
7. 对小红书正文和评论采用不删要点的逐项转述，不建立公开全文镜像。
8. 原有 `academic-humanizer` 公开复核副本保留；新增当前完整 Skill 原文，因不含严格身份信息而无需内容替换。原 Skill 未修改。
9. 用户级 `AGENTS.md` 的绝对路径替换为 `<USER_CODEX>`、`<LOCAL_TOOLS>` 和 `<LOCAL_PRIVATE>`。
10. 项目级 `AGENTS.md` 的题目、地区、样品、类群、数量、图号和目录替换为功能等价占位说明。
11. `writing-conventions.md` 的具体类群、样品、阈值、数值、文献归属和图号替换为类别占位符；保留规则顺序和冲突关系。
12. `revision_control.txt` 的 432 行全部按原顺序公开；替换了姓名、姓名变体、学号、作者缩写、Windows 用户根和一处私有路径根，其他规则、历史、重复、时间顺序、研究内容、样品、数值和哈希保留。
13. 用户级 humanizer 的 412 行完整复制；未发现需要替换的严格身份信息或密钥。
14. 实际 `config.toml` 保留模型、reasoning effort、插件、MCP、运行时哈希和信任设置；账户名、用户目录和含姓名的项目根替换为占位符。
15. 真实 humanization 运行的 change log、验证报告和来源记录执行相同有限脱敏；完整 13 段均保留。
16. 新增 post-ChangeSet 证据保留当前文章总体要求、执行基线、active control、迁移映射、项目规则、写作规范、两轮测试和三个 ChangeSet 的完整执行记录。
17. 新增材料仅替换姓名、学号、本地账户、邮箱和私有绝对路径；研究题目、样品、数值、规则重复、状态、哈希、测试输入输出和回退内容保留。
18. `build_post_changeset_evidence.ps1` 需要在本地运行时显式传入严格身份字段，仅用于扫描和替换；这些实值不写入仓库或 manifest。

## 自动扫描范围

对整个工作树扫描 OpenAI key、GitHub token、GitHub fine-grained token、Slack token、AWS access key、私钥头、Bearer 凭据、`xsec_token`、邮箱、原始姓名、学号、Windows 用户绝对路径和项目绝对路径。最终扫描结果写入本次 PR 校验记录。

## 自动生成与可追溯性

- `06_runtime_evidence/build_runtime_evidence.ps1` 从本地原件生成有限脱敏副本，并在结束前检查传入的姓名、姓名变体、学号、账户名、用户根和项目根是否残留。
- `06_runtime_evidence/source_manifest.json` 记录原件和输出的行数、字节数、SHA-256 与占位符计数，但不公开原始私有路径。
- 用户级 humanizer 的本地 frontmatter 声明 MIT；仓库同时记录其原始 SHA-256。
- 最终全仓库 SHA-256 清单由 `upload_manifest.md` 记录。
