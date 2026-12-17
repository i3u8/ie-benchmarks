# ie-benchmarks

信息抽取（Information Extraction, IE）基准数据集合集：**57 个数据集/工具目录**，外加下载日志 `DOWNLOAD_LOG.md` 和下载日志目录 `_tmp/`。
解压后合计约 **14.7 GB**（14,693,644,760 字节）。

完整数据没有放进 Git 仓库，而是压缩成 `.tar.gz` 分卷，作为 GitHub Release 附件发布。本仓库 `main` 分支只保存清单、校验和与还原脚本。

A collection of **57 information-extraction benchmark dataset/tool directories** (about 14.7 GB uncompressed). The full data is published as split `.tar.gz` assets on the GitHub Release; this repository holds the manifest, checksums, download log and a restore script.

## 目录结构 / Repository layout

| 文件 | 说明 |
|---|---|
| `README.md` | 本说明 |
| `DOWNLOAD_LOG.md` | 2026-09-20 下载时的原始记录：每个数据集的状态、来源、体积和备注 |
| `MANIFEST.tsv` | 顶层每个条目的体积与文件数（列：`directory`, `size`, `file_count`） |
| `SHA256SUMS.txt` | Release 中各归档分卷的 SHA256 校验和 |
| `restore.sh` | 一键下载、校验并解压完整数据 |

## 下载与还原 / Download & restore

### 方式一：使用 `restore.sh`（推荐）

```bash
git clone https://github.com/i3u8/ie-benchmarks.git
cd ie-benchmarks
./restore.sh
```

`restore.sh` 会：

1. 下载 Release `v1.0.0` 的全部分卷和 `SHA256SUMS.txt`。已安装并登录 `gh` 时用 `gh release download`，否则用 `curl -L` 从 `https://github.com/i3u8/ie-benchmarks/releases/download/v1.0.0/` 下载。
2. 在下载目录中运行 `sha256sum -c SHA256SUMS.txt` 校验每个分卷；任何不一致都会中止。
3. 按顺序合并分卷（`ie-benchmarks.tar.gz.part000`、`.part001` …；若只有一个文件则为 `ie-benchmarks.tar.gz`），用 `tar -xzf -` 解压。

结果位于 `./ie-benchmarks/`。下载的分卷保存在 `./.release-assets/`，确认无误后可删除。

可选环境变量：

| 变量 | 默认值 | 作用 |
|---|---|---|
| `DEST` | `.` | 解压目标目录，结果为 `$DEST/ie-benchmarks/` |
| `DL_DIR` | `./.release-assets` | 分卷下载目录 |
| `TAG` | `v1.0.0` | Release 标签 |
| `REPO` | `i3u8/ie-benchmarks` | 仓库名；若仓库移交或改名，GitHub 通常会重定向旧地址，必要时可显式指定新名称 |

```bash
DEST=/data ./restore.sh          # 解压到 /data/ie-benchmarks/
```

需要的磁盘空间：分卷约 5,043,223,040 字节（约 4.70 GiB），解压后约 14.7 GB，建议预留 25 GB 以上。

### 方式二：手动下载

```bash
# 1. 从 Release 页面下载全部附件
#    https://github.com/i3u8/ie-benchmarks/releases/tag/v1.0.0
#    或：
gh release download v1.0.0 --repo i3u8/ie-benchmarks

# 2. 校验
sha256sum -c SHA256SUMS.txt

# 3. 合并并解压（多个分卷时）
cat ie-benchmarks.tar.gz.part* | tar -xzf -
#    只有一个文件时：
#    tar -xzf ie-benchmarks.tar.gz
```

解压后得到 `ie-benchmarks/` 目录，内容与原始 `/workspace/ie-benchmarks/` 一致（包含各数据集内原有的 `.git` 目录）。

## 归档信息 / Archive details

| 项目 | 值 |
|---|---|
| 压缩格式 | gzip 压缩的 tar 归档（`.tar.gz`），按 1800 MiB 切分为分卷 |
| 压缩后总大小 | 5,043,223,040 字节（约 4.70 GiB） |
| 分卷大小上限 | 1800 MB（GitHub Release 单个附件上限为 2 GiB） |
| 分卷数量 | 3 |
| 分卷文件 | `ie-benchmarks.tar.gz.part000`、`ie-benchmarks.tar.gz.part001`、`ie-benchmarks.tar.gz.part002` |
| Release | [`v1.0.0`](https://github.com/i3u8/ie-benchmarks/releases/tag/v1.0.0) |

## 数据集概览 / Dataset overview

下载状态（见 `DOWNLOAD_LOG.md`）：**ok=43，partial=10，skipped=4**。

- **ok**：已公开下载成功，可直接使用。
- **partial**：部分可用或需要额外步骤（例如只有代码、标注或转换脚本，正文需另行申请）。
- **skipped**：受 LDC/付费/许可限制，未下载，目录中只有 README。

| 目录 | 状态 | 获取类别 | 来源 | 备注 |
|---|---|---|---|---|
| `ACE2005` | skipped | C 付费 LDC | LDC2006T06 | 仅 README；未下载 |
| `ADE` | ok | A 公开 | GitHub trunghlt/AdverseDrugReaction | ADE-Corpus-V2 |
| `BC4CHEMD` | partial | A 公开 | HF chintagunta85/bc4chemd | 仅 loader，无预置全文 |
| `BC5CDR` | ok | A 公开 | HF bigbio/bc5cdr | 可用 |
| `BenchIE` | ok | A 公开 | GitHub gkiril/benchie | OpenIE 评测 |
| `CADEC` | partial | B 申请 | GitHub gabrielStanovsky/CADEC-for-NLP | 转换脚本；完整需 CSIRO |
| `CASIE` | ok | A 公开 | GitHub Ebiquity/CASIE | 1000 annotation+source |
| `CBLUE` | partial | B 申请 | GitHub CBLUEbenchmark/CBLUE | 代码；完整包需天池 |
| `CLUENER2020` | ok | A 公开 | CLUEbenchmark + zip | train/dev/test json |
| `CMeEE` | ok | A 公开 | HF Aunderline/CMeEE | CBLUE 子集镜像 |
| `CMeIE` | ok | A 公开 | HF wubingheng/CMeIE-V2-NER | NER 视角 |
| `CaRB` | ok | A 公开 | GitHub dair-iitd/CaRB | OpenIE |
| `CoNLL-2003` | skipped | B/D | 需 RCV1@NIST | 仅 README_ACCESS |
| `CrossNER` | ok | A 公开 | GitHub zliucr/CrossNER | 含 CoNLL 社区副本，见许可说明 |
| `DWIE` | partial | A 公开 | GitHub klimzaporojets/DWIE | annos 在；正文抓取未完成 |
| `DocRED` | ok | A 公开 | HF thunlp/DocRED | annotated+distant 已解压 |
| `DuEE` | ok | A 公开 | HF nlhappy/DuEE | 社区 parquet |
| `DuEE-fin` | ok | A 公开 | HF FinanceMTEB/DuEE-fin | 金融；格式或异于竞赛原版 |
| `DuIE2.0` | ok | A 公开 | Gitee open-datasets/DuIE2.0 | 已解压 |
| `Few-NERD` | ok | A 公开 | HF DFKI-SLT/few-nerd | supervised/inter/intra |
| `FewRel` | ok | A 公开 | GitHub thunlp/FewRel | FewRel+FewRel2 |
| `GENIA` | ok | A 公开 | NACTEM+SUTD | raw+sutd-original；后处理未完全 |
| `GoLLIE` | partial | A 公开 | GitHub hitz-zentroa/GoLLIE | 代码；数据需自备 |
| `HacRED` | ok | A 公开 | Google Drive qiaojiim | train/dev/test |
| `IEPile` | ok | A 公开 | HF zjunlp/iepile | 指令 IE；排除未授权 ACE |
| `InstructUIE` | ok | A 公开 | GDrive IE_Instruct.zip | ~2.2G |
| `LEVEN` | ok | A 公开 | Aliyun OSS thunlp | 已解压 |
| `MAVEN` | ok | A 公开 | GDrive THU-KEG | train/valid/test.jsonl |
| `MSRA-NER` | ok | A 公开 | GitHub OYE93 corpus | BIO |
| `MultiCoNER` | ok | A 公开 | HF MultiCoNER/multiconer_v2 | v2 |
| `MultiNERD` | ok | A 公开 | HF Babelscape/multinerd | |
| `NCBI-Disease` | ok | A 公开 | NCBI CBBresearch 官方 zip | train/dev/test |
| `NNE` | partial | D 间接 | GitHub nickyringland/nested_named_entities | 标注公开；正文需 PTB/LDC |
| `NYT10` | ok | A 公开 | OpenNRE scripts | nyt10+nyt10m |
| `OIE2016` | ok | A 公开 | GitHub gabrielStanovsky/oie-benchmark | |
| `OmniEvent` | partial | A 公开 | GitHub THU-KEG/OmniEvent | 工具包；已删仓内 ACE 再分发 |
| `OntoNotes5` | skipped | C 付费 LDC | LDC2013T19 | 仅 README |
| `PHEE` | ok | A 公开 | GitHub ZhaoyueSun/PHEE | Data/ 多格式 |
| `RAMS` | ok | A 公开 | nlp.jhu.edu/rams | RAMS_1.0c + gen-arg extras |
| `Re-DocRED` | ok | A 公开 | GitHub tonytan48/Re-DocRED | |
| `Re-TACRED` | partial | D 间接 | GitHub gstoica27/Re-TACRED | 仅标签补丁，需 LDC TACRED |
| `ResumeNER` | ok | A 公开 | GitHub jiesutd/LatticeLSTM | 含 ResumeNER 数据 |
| `ResumeNER-data` | ok | A 公开 | 从 LatticeLSTM 抽出 | bmes |
| `SciERC` | ok | A 公开 | UW sciIE | raw+processed |
| `SciREX` | ok | A 公开 | allenai/SciREX tar.gz | 已解压 |
| `SemEval2010-Task8` | ok | A 公开 | 社区镜像含官方 zip | 已解压 |
| `TACRED` | skipped | C 付费 LDC | LDC2018T24 | 仅 README |
| `TACREV` | partial | D 间接 | GitHub DFKI-NLP/tacrev | 修订标签；需 TACRED 原文 |
| `UniversalNER` | ok | A 公开 | HF Universal-NER/Pile-NER-type | |
| `UniversalNER-def` | ok | A 公开 | HF Universal-NER/Pile-NER-definition | |
| `WeiboNER` | ok | A 公开 | GitHub hltcoe/golden-horse | conll |
| `WikiANN` | ok | A 公开 | HF unimelb-nlp/wikiann | |
| `WikiEvents` | partial | A 公开 | GitHub raspberryice/gen-arg | 代码；数据见 WikiEvents-data |
| `WikiEvents-data` | ok | A 公开 | gen-arg-data S3 | train/dev/test+coref |
| `WikiNEuRal` | ok | A 公开 | HF Babelscape/wikineural | |
| `YAYI-UIE` | ok | A 公开 | HF wenge-research/yayi_uie_sft_data | |
| `dygiepp` | ok | 工具 | GitHub dwadden/dygiepp | 预处理工具 |

按任务划分的零成本开跑推荐组合：

- **英文 NER**：`Few-NERD` + `WikiANN` + `CrossNER` + `BC5CDR` + `NCBI-Disease` + `GENIA/sutd-original`
- **中文 NER**：`CLUENER2020` + `MSRA-NER` + `ResumeNER-data` + `WeiboNER` + `CMeEE`
- **英文 RE**：`FewRel` + `SemEval2010-Task8` + `SciERC` + `DocRED`/`Re-DocRED` + `NYT10`
- **中文 RE**：`DuIE2.0` + `HacRED` + `CMeIE`
- **英文 EE**：`MAVEN` + `RAMS` + `WikiEvents-data` + `CASIE` + `PHEE`
- **中文 EE**：`LEVEN` + `DuEE` + `DuEE-fin`
- **OpenIE**：`CaRB` + `OIE2016` + `BenchIE`
- **LLM 指令 IE**：`IEPile` + `InstructUIE` + `YAYI-UIE` + `UniversalNER`
- **仍需自行申请**：ACE2005 / OntoNotes5 / TACRED（及 Re-TACRED、TACREV 补丁）/ CoNLL-2003（RCV1）/ 完整 CBLUE 天池包 / CADEC（CSIRO）/ NNE 正文（PTB）

## 体积清单 / Size manifest

顶层条目的体积与文件数（`du -sh` 统计，详见 `MANIFEST.tsv`）：

| 目录 | 体积 | 文件数 |
|---|---|---|
| `ACE2005` | 8.0K | 1 |
| `ADE` | 30M | 40 |
| `BC4CHEMD` | 16K | 2 |
| `BC5CDR` | 25M | 13 |
| `BenchIE` | 2.9M | 57 |
| `CADEC` | 2.0M | 38 |
| `CASIE` | 60M | 2048 |
| `CBLUE` | 3.0M | 91 |
| `CLUENER2020` | 6.3M | 167 |
| `CMeEE` | 14M | 7 |
| `CMeIE` | 19M | 3 |
| `CaRB` | 42M | 76 |
| `CoNLL-2003` | 8.0K | 1 |
| `CrossNER` | 8.1M | 69 |
| `DOWNLOAD_LOG.md` | 12K | 1 |
| `DWIE` | 74M | 1413 |
| `DocRED` | 529M | 63 |
| `DuEE` | 2.2M | 5 |
| `DuEE-fin` | 7.1M | 5 |
| `DuIE2.0` | 194M | 45 |
| `Few-NERD` | 62M | 57 |
| `FewRel` | 29M | 64 |
| `GENIA` | 51M | 2025 |
| `GoLLIE` | 17M | 305 |
| `HacRED` | 293M | 51 |
| `IEPile` | 1.8G | 279 |
| `InstructUIE` | 2.2G | 760 |
| `LEVEN` | 150M | 287 |
| `MAVEN` | 145M | 92 |
| `MSRA-NER` | 34M | 47 |
| `MultiCoNER` | 697M | 42 |
| `MultiNERD` | 518M | 32 |
| `NCBI-Disease` | 1.9M | 10 |
| `NNE` | 25M | 2353 |
| `NYT10` | 435M | 92 |
| `OIE2016` | 43M | 82 |
| `OmniEvent` | 13M | 502 |
| `OntoNotes5` | 8.0K | 1 |
| `PHEE` | 354M | 9987 |
| `RAMS` | 24M | 13 |
| `Re-DocRED` | 29M | 36 |
| `Re-TACRED` | 5.0M | 46 |
| `ResumeNER` | 2.4M | 53 |
| `ResumeNER-data` | 1.3M | 3 |
| `SciERC` | 824M | 1514 |
| `SciREX` | 71M | 543 |
| `SemEval2010-Task8` | 80M | 146 |
| `TACRED` | 8.0K | 1 |
| `TACREV` | 167M | 164 |
| `UniversalNER` | 123M | 3 |
| `UniversalNER-def` | 207M | 3 |
| `WeiboNER` | 135M | 53 |
| `WikiANN` | 139M | 530 |
| `WikiEvents` | 1.7M | 63 |
| `WikiEvents-data` | 15M | 6 |
| `WikiNEuRal` | 427M | 57 |
| `YAYI-UIE` | 3.1G | 10 |
| `_tmp` | 2.0M | 39 |
| `dygiepp` | 872M | 3690 |

## 许可与使用说明 / License & usage caveats

本仓库只是把各公开来源的数据汇总打包，**不改变任何原始数据集的许可**。每个数据集仍受其原始发布方的许可和使用条款约束，使用或再分发前请查阅对应目录中的 LICENSE/README 以及上游来源。

下载日志中记录的注意事项：

- `OmniEvent` 仓内 ACE 再分发文件已删除。
- `CrossNER` 内含 CoNLL-2003 文本社区副本：本地研究可用，勿再公开分发。
- `Re-TACRED` / `TACREV` 只有标签，无句子。
- `NNE` 只有标注，需自备 Penn Treebank。
- `DuEE` 为 HF 社区版，未必等于百度 AI Studio 官方 split。
- `SciERC` 体积偏大（raw+processed）；常用 `SciERC/processed_data/json/`。
- `_tmp/` 为下载日志；`dygiepp/` 为预处理工具（可另装依赖后跑 GENIA 规范化）。
- `ACE2005`、`OntoNotes5`、`TACRED`、`CoNLL-2003` 因许可限制未下载数据，仅含说明文件。
