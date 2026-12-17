# IE Benchmarks — DOWNLOAD_LOG

- 时间: 2026-09-20 Asia/Shanghai (UTC+8)

- 根目录: `/workspace/ie-benchmarks/`

- 磁盘合计: **14.4 GB**（57 个数据集/工具目录）

- 状态: ok=43, partial=10, skipped=4, other=0


## 总表

| 目录 | 状态 | 获取类别 | 体积 | 来源 | 备注 |
|---|---|---|---|---|---|
| `ACE2005` | skipped | C付费LDC | 0MB | LDC2006T06 | 仅 README；未下载 |
| `ADE` | ok | A公开 | 23MB | GitHub trunghlt/AdverseDrugReaction | ADE-Corpus-V2 |
| `BC4CHEMD` | partial | A公开 | 0MB | HF chintagunta85/bc4chemd | 仅 loader，无预置全文 |
| `BC5CDR` | ok | A公开 | 25MB | HF bigbio/bc5cdr | 可用 |
| `BenchIE` | ok | A公开 | 2MB | GitHub gkiril/benchie | OpenIE 评测 |
| `CADEC` | partial | B申请 | 2MB | GitHub gabrielStanovsky/CADEC-for-NLP | 转换脚本；完整需 CSIRO |
| `CASIE` | ok | A公开 | 32MB | GitHub Ebiquity/CASIE | 1000 annotation+source |
| `CBLUE` | partial | B申请 | 2MB | GitHub CBLUEbenchmark/CBLUE | 代码；完整包需天池 |
| `CLUENER2020` | ok | A公开 | 6MB | CLUEbenchmark + zip | train/dev/test json |
| `CMeEE` | ok | A公开 | 15MB | HF Aunderline/CMeEE | CBLUE 子集镜像 |
| `CMeIE` | ok | A公开 | 19MB | HF wubingheng/CMeIE-V2-NER | NER 视角 |
| `CaRB` | ok | A公开 | 37MB | GitHub dair-iitd/CaRB | OpenIE |
| `CoNLL-2003` | skipped | B/D | 0MB | 需 RCV1@NIST | 仅 README_ACCESS |
| `CrossNER` | ok | A公开 | 6MB | GitHub zliucr/CrossNER | 含 CoNLL 社区副本 caveat |
| `DWIE` | partial | A公开 | 70MB | GitHub klimzaporojets/DWIE | annos 在；正文抓取未完成 |
| `DocRED` | ok | A公开 | 554MB | HF thunlp/DocRED | annotated+distant 已解压 |
| `DuEE` | ok | A公开 | 2MB | HF nlhappy/DuEE | 社区 parquet |
| `DuEE-fin` | ok | A公开 | 7MB | HF FinanceMTEB/DuEE-fin | 金融；格式或异于竞赛原版 |
| `DuIE2.0` | ok | A公开 | 165MB | Gitee open-datasets/DuIE2.0 | 已解压 |
| `Few-NERD` | ok | A公开 | 64MB | HF DFKI-SLT/few-nerd | supervised/inter/intra |
| `FewRel` | ok | A公开 | 23MB | GitHub thunlp/FewRel | FewRel+FewRel2 |
| `GENIA` | ok | A公开 | 50MB | NACTEM+SUTD | raw+sutd-original；后处理未完全 |
| `GoLLIE` | partial | A公开 | 9MB | GitHub hitz-zentroa/GoLLIE | 代码；数据需自备 |
| `HacRED` | ok | A公开 | 306MB | Google Drive qiaojiim | train/dev/test |
| `IEPile` | ok | A公开 | 1.87GB | HF zjunlp/iepile | 指令 IE；排除未授权 ACE |
| `InstructUIE` | ok | A公开 | 2.29GB | GDrive IE_Instruct.zip | ~2.2G |
| `LEVEN` | ok | A公开 | 150MB | Aliyun OSS thunlp | 已解压 |
| `MAVEN` | ok | A公开 | 133MB | GDrive THU-KEG | train/valid/test.jsonl |
| `MSRA-NER` | ok | A公开 | 27MB | GitHub OYE93 corpus | BIO |
| `MultiCoNER` | ok | A公开 | 730MB | HF MultiCoNER/multiconer_v2 | v2 |
| `MultiNERD` | ok | A公开 | 542MB | HF Babelscape/multinerd |  |
| `NCBI-Disease` | ok | A公开 | 2MB | NCBI CBBresearch 官方 zip | train/dev/test |
| `NNE` | partial | D间接 | 15MB | GitHub nickyringland/nested_named_entities | 标注公开；正文需 PTB/LDC |
| `NYT10` | ok | A公开 | 455MB | OpenNRE scripts | nyt10+nyt10m |
| `OIE2016` | ok | A公开 | 37MB | GitHub gabrielStanovsky/oie-benchmark |  |
| `OmniEvent` | partial | A公开 | 4MB | GitHub THU-KEG/OmniEvent | 工具包；已删仓内 ACE 再分发 |
| `OntoNotes5` | skipped | C付费LDC | 0MB | LDC2013T19 | 仅 README |
| `PHEE` | ok | A公开 | 319MB | GitHub ZhaoyueSun/PHEE | Data/ 多格式 |
| `RAMS` | ok | A公开 | 24MB | nlp.jhu.edu/rams | RAMS_1.0c + gen-arg extras |
| `Re-DocRED` | ok | A公开 | 25MB | GitHub tonytan48/Re-DocRED |  |
| `Re-TACRED` | partial | D间接 | 4MB | GitHub gstoica27/Re-TACRED | 仅标签补丁，需 LDC TACRED |
| `ResumeNER` | ok | A公开 | 2MB | GitHub jiesutd/LatticeLSTM | 含 ResumeNER 数据 |
| `ResumeNER-data` | ok | A公开 | 1MB | 从 LatticeLSTM 抽出 | bmes |
| `SciERC` | ok | A公开 | 859MB | UW sciIE | raw+processed |
| `SciREX` | ok | A公开 | 59MB | allenai/SciREX tar.gz | 已解压 |
| `SemEval2010-Task8` | ok | A公开 | 59MB | 社区镜像含官方 zip | 已解压 |
| `TACRED` | skipped | C付费LDC | 0MB | LDC2018T24 | 仅 README；$25 非会员 |
| `TACREV` | partial | D间接 | 172MB | GitHub DFKI-NLP/tacrev | 修订标签；需 TACRED 原文 |
| `UniversalNER` | ok | A公开 | 128MB | HF Universal-NER/Pile-NER-type |  |
| `UniversalNER-def` | ok | A公开 | 216MB | HF Universal-NER/Pile-NER-definition |  |
| `WeiboNER` | ok | A公开 | 101MB | GitHub hltcoe/golden-horse | conll |
| `WikiANN` | ok | A公开 | 143MB | HF unimelb-nlp/wikiann |  |
| `WikiEvents` | partial | A公开 | 1MB | GitHub raspberryice/gen-arg | 代码；数据见 WikiEvents-data |
| `WikiEvents-data` | ok | A公开 | 15MB | gen-arg-data S3 | train/dev/test+coref |
| `WikiNEuRal` | ok | A公开 | 447MB | HF Babelscape/wikineural |  |
| `YAYI-UIE` | ok | A公开 | 3.29GB | HF wenge-research/yayi_uie_sft_data |  |
| `dygiepp` | ok | 工具 | 905MB | GitHub dwadden/dygiepp | 预处理工具 |

## 1) 已公开下载成功（可直接用）

- `ADE/` (23MB) — ADE-Corpus-V2
- `BC5CDR/` (25MB) — 可用
- `BenchIE/` (2MB) — OpenIE 评测
- `CASIE/` (32MB) — 1000 annotation+source
- `CLUENER2020/` (6MB) — train/dev/test json
- `CMeEE/` (15MB) — CBLUE 子集镜像
- `CMeIE/` (19MB) — NER 视角
- `CaRB/` (37MB) — OpenIE
- `CrossNER/` (6MB) — 含 CoNLL 社区副本 caveat
- `DocRED/` (554MB) — annotated+distant 已解压
- `DuEE/` (2MB) — 社区 parquet
- `DuEE-fin/` (7MB) — 金融；格式或异于竞赛原版
- `DuIE2.0/` (165MB) — 已解压
- `Few-NERD/` (64MB) — supervised/inter/intra
- `FewRel/` (23MB) — FewRel+FewRel2
- `GENIA/` (50MB) — raw+sutd-original；后处理未完全
- `HacRED/` (306MB) — train/dev/test
- `IEPile/` (1.87GB) — 指令 IE；排除未授权 ACE
- `InstructUIE/` (2.29GB) — ~2.2G
- `LEVEN/` (150MB) — 已解压
- `MAVEN/` (133MB) — train/valid/test.jsonl
- `MSRA-NER/` (27MB) — BIO
- `MultiCoNER/` (730MB) — v2
- `MultiNERD/` (542MB) — 
- `NCBI-Disease/` (2MB) — train/dev/test
- `NYT10/` (455MB) — nyt10+nyt10m
- `OIE2016/` (37MB) — 
- `PHEE/` (319MB) — Data/ 多格式
- `RAMS/` (24MB) — RAMS_1.0c + gen-arg extras
- `Re-DocRED/` (25MB) — 
- `ResumeNER/` (2MB) — 含 ResumeNER 数据
- `ResumeNER-data/` (1MB) — bmes
- `SciERC/` (859MB) — raw+processed
- `SciREX/` (59MB) — 已解压
- `SemEval2010-Task8/` (59MB) — 已解压
- `UniversalNER/` (128MB) — 
- `UniversalNER-def/` (216MB) — 
- `WeiboNER/` (101MB) — conll
- `WikiANN/` (143MB) — 
- `WikiEvents-data/` (15MB) — train/dev/test+coref
- `WikiNEuRal/` (447MB) — 
- `YAYI-UIE/` (3.29GB) — 
- `dygiepp/` (905MB) — 预处理工具

## 2) 部分可用 / 需额外步骤

- `BC4CHEMD/` — 仅 loader，无预置全文
- `CADEC/` — 转换脚本；完整需 CSIRO
- `CBLUE/` — 代码；完整包需天池
- `DWIE/` — annos 在；正文抓取未完成
- `GoLLIE/` — 代码；数据需自备
- `NNE/` — 标注公开；正文需 PTB/LDC
- `OmniEvent/` — 工具包；已删仓内 ACE 再分发
- `Re-TACRED/` — 仅标签补丁，需 LDC TACRED
- `TACREV/` — 修订标签；需 TACRED 原文
- `WikiEvents/` — 代码；数据见 WikiEvents-data

## 3) 已跳过（LDC/付费/受限）

- `ACE2005/` — 仅 README；未下载（LDC2006T06）
- `CoNLL-2003/` — 仅 README_ACCESS（需 RCV1@NIST）
- `OntoNotes5/` — 仅 README（LDC2013T19）
- `TACRED/` — 仅 README；$25 非会员（LDC2018T24）

## 4) 零成本开跑推荐组合

- **英 NER**: `Few-NERD` + `WikiANN` + `CrossNER` + `BC5CDR` + `NCBI-Disease` + `GENIA/sutd-original`
- **中 NER**: `CLUENER2020` + `MSRA-NER` + `ResumeNER-data` + `WeiboNER` + `CMeEE`
- **英 RE**: `FewRel` + `SemEval2010-Task8` + `SciERC` + `DocRED`/`Re-DocRED` + `NYT10`
- **中 RE**: `DuIE2.0` + `HacRED` + `CMeIE`
- **英 EE**: `MAVEN` + `RAMS` + `WikiEvents-data` + `CASIE` + `PHEE`
- **中 EE**: `LEVEN` + `DuEE` + `DuEE-fin`
- **OpenIE**: `CaRB` + `OIE2016` + `BenchIE`
- **LLM 指令 IE**: `IEPile` + `InstructUIE` + `YAYI-UIE` + `UniversalNER`
- **仍需自行申请**: ACE2005 / OntoNotes5 / TACRED(+Re-TACRED/TACREV 补丁) / CoNLL-2003(RCV1) / 完整 CBLUE 天池包 / CADEC(CSIRO) / NNE 正文(PTB)

## 5) 重要说明

- `OmniEvent` 仓内 ACE 再分发文件已删除。
- `CrossNER` 内含 CoNLL-2003 文本社区副本：本地研究可用，勿再公开分发。
- `Re-TACRED` / `TACREV` 只有标签，无句子。
- `NNE` 只有标注，需自备 Penn Treebank。
- `DuEE` 为 HF 社区版，未必等于百度 AI Studio 官方 split。
- `SciERC` 体积偏大（raw+processed）；常用 `SciERC/processed_data/json/`。
- `_tmp/` 下载日志；`dygiepp/` 预处理工具（可另装依赖后跑 GENIA 规范化）。
