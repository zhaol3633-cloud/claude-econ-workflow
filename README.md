# Claude Econ Workflow — 经管实证论文全流程工作流

一套 Claude Code 的经管类实证论文学术工作流配置。从文献搜索、PDF 入库、计量实证检查清单，到全文写作、降 AI、审稿、投稿建议——一条路由走到底。

## 谁适合用

- 经管（经济/金融/管理）方向的硕博生和研究者
- 用 DID / 公司金融方法做实证的人
- 中英文论文都写的
- 已经用过或想尝试 Claude Code 做学术

## 工作流全景

```
文献搜索 → PDF入库 → 期刊定级 → 文献综述 → 实证清单打勾
    → 写论文 → 画图 → 引用核验 → 降AI → 审稿 → 修改
    → 回复审稿人 → 风格对标 → 投稿建议
```

## 快速开始

### 1. 前置条件

- [Claude Code](https://claude.ai/code) 已安装
- Git + Bash + Python 3.9+

### 2. 安装

```bash
git clone https://github.com/zhaol3633-cloud/claude-econ-workflow.git
cd claude-econ-workflow
bash setup.sh
```

`setup.sh` 会做五件事：
1. 从 GitHub 克隆 3 个依赖 skill → `~/.claude/skills/`
2. 从本地 `skills/` 目录复制 5 个经管定制 skill
3. 安装文档转换工具（docx/pdf/xlsx → Markdown）
4. 在 `~/research-vault/` 初始化研究 vault
5. 注入工作流路由表到 `~/.claude/CLAUDE.md`
6. 可选安装期刊等级数据库（`--with-journal-db`）

### 3. 开始

重启 Claude Code，说"开始研究"或"写论文"，路由自动生效。

## 目录结构

```
claude-econ-workflow/
├── README.md
├── setup.sh                         # 一键安装
├── claude-routing/
│   └── CLAUDE.md                    # 工作流路由表模板
├── skills/                          # 经管定制 skill（setup.sh 复制到 ~/.claude/skills/）
│   ├── paper-wiki/                  # 文献库管理
│   ├── econ-empirical-paper-principle/  # 经管实证论文写作
│   ├── econ-empirical-paper-benchmark/  # 经管论文风格对标
│   ├── econ-empirical-paper-pipeline/   # 经管论文流水线
│   └── econ-empirical-paper-reviewer/   # 经管论文审稿
├── vault-template/                  # 研究 vault 骨架
│   ├── pipeline_status.json         # 9 阶段状态机
│   ├── config.json                  # paper-wiki 配置
│   └── schema/
│       └── journal_aliases.json     # 中英文期刊缩写映射
├── sop/
│   └── 实证SOP_DID.md               # DID/公司金融实证检查清单
├── scripts/
│   ├── download_journal_db.sh       # 安装期刊等级数据库
│   ├── journal-data.zip             # 期刊等级 CSV（JCR + 中科院 + 北大核心 + CCF, ~1.7MB）
│   └── doc-tools/                   # 文档转换工具（docx/pdf/xlsx/pptx → Markdown）
│       ├── convert.py
│       ├── install.py
│       ├── requirements.txt
│       └── converters/
└── .gitignore
```

## 依赖 Skill

### 从 GitHub 克隆（`setup.sh` 自动完成）

| Skill | 用途 | 来源 |
|-------|------|------|
| academic-research-skills | 学术写作(12-agent)、审稿、引用核验、深度研究、学术图表 | GitHub |
| aigc-reduce | 中英文降 AI（三轮降重协议） | GitHub |
| gs-skills | Google Scholar 搜索（gs-search 等） | GitHub |

### 随仓库打包（`skills/` 目录）

| Skill | 用途 |
|-------|------|
| paper-wiki | 文献库管理：入库、去重、打标、综述、投稿推荐、联网检索 |
| econ-empirical-paper-principle | 经管实证论文写作：DID / 公司金融方向 |
| econ-empirical-paper-benchmark | 经管论文风格对标（《经济研究》等） |
| econ-empirical-paper-pipeline | 经管论文完整流水线编排 |
| econ-empirical-paper-reviewer | 经管实证论文审稿面板 |

## 文档转换（doc-tools）

安装后自动配置：Claude Code 读取 `.docx` / `.pdf` / `.xlsx` / `.pptx` / `.html` / `.odt` 等文件时，自动调用 `convert.py` 转为 Markdown。

支持的格式：docx, xlsx, xls, pptx, pdf, odt, ods, odp, html, rtf

不支持：`.doc`（旧版 Word），提示用户转为 `.docx`。

## 期刊等级数据库（可选）

`bash setup.sh --with-journal-db` 解压到 `~/.claude/journal-data/`：

| 数据库 | 记录数 | 格式 |
|--------|--------|------|
| JCR 2024 | ~22,000 | CSV |
| 中科院分区 2025 | ~22,000 | CSV |
| 北大中文核心 2021 | ~1,991 | CSV |
| CCF 2026 | ~681 | CSV |

> 数据库来源为公开发表的期刊索引。仅用于本地查询，不做二次分发。

## 赞赏

如果这个项目对你有帮助，欢迎请作者喝杯奶茶。

| 支付宝 |
|--------|
| ![](assets/alipay.jpg) |

> 学术工具，不必勉强。

## License

MIT
