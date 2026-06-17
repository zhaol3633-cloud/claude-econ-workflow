# （此文件由 claude-econ-workflow setup.sh 生成）
# 更多路由说明见 README.md

## 学术研究：固定工作流路由

研究相关任务必须按以下路由执行，禁止跳过或用其他工具替代（除非用户明确要求换方式）：

| 任务 | 必须使用 |
|------|---------|
| 搜索英文论文 | gs-search（Google Scholar，首选，匹配精度高）→ Semantic Scholar API（备选，免费免验证码但有限流）→ paper-wiki web-find（兜底，OpenAlex 稳定但噪声大） |
| 搜索中文论文 | 手动知网检索 → 导出 RIS/BibTeX → paper-wiki ingest 入库 |
| 中英文结果去重 | 合并两边结果，按 DOI/标题相似度去重，保留期刊等级更高或引用更多的记录 |
| 查询期刊等级 | 本地数据库 `~/.claude/journal-data/` |
| PDF 转换入库 | convert.py → paper-wiki ingest → 打标 |
| 文献综述 | deep-research |
| 实证写作前检查 | 先读 `$RESEARCH_VAULT/实证SOP_DID.md`，逐节打勾通过后再动笔 |
| 写论文全文 | academic-paper（通用学术写作，12-agent 流水线）/ econ-empirical-paper（金融/经济学实证论文专用，DID/公司金融方向），按需选择 |
| 学术图表（图，非表） | academic-paper visualization_agent（9 种图：bar/box/line/scatter+reg/forest/funnel/network/heatmap/concept map，Python/R + APA 7.0）；回归表由 Stata/R 代码端处理（esttab/modelsummary），不在此路由 |
| 引用完整性验证 | academic-pipeline 的 integrity_verification_agent（100% 逐条 WebSearch 核验，写作后和修改后各跑一次） |
| 降 AI（中文） | aigc-reduce（三轮降重协议，72 词中文 AI 高频词替换表，知网/万方/PaperPass 适配） |
| 降 AI（英文） | aigc-reduce（通用三轮协议：去痕迹→注入人类特征→自检）+ academic-paper 内置 writing_quality_check（26 个英文 AI 高频词、em dash 限制、throat-clearing 检测、段落 burstiness） |
| 审稿 | academic-paper-reviewer |
| 修改 | academic-paper revision mode |
| 再审 | academic-paper-reviewer re-review mode |
| 投稿建议 | paper-wiki submission-recommend |

每次研究任务开始时，先读 `$RESEARCH_VAULT/pipeline_status.json` 确定当前阶段再执行。
