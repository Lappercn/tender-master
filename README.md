# 🕸️ 招投标大师 (Tender Master) · 公开招投标公告解析与「六张网」数据底座

> **技术栈**：`Python 3.10+` · `FastAPI` · `Vue 3 + Element Plus` · `MongoDB` · `Selenium / Undetected-Chromedriver` · `DDD 领域驱动设计`
> **定位**：开源的招投标自动化采集与结构化数据底座（涵盖 20+ 国内公开政务、央国企能源电力、交通运输及行业平台公开公告的 DOM 解析、6 级正则提取、可视化管理台与开放 API）

**快速导航**：[核心导读与联系](#-核心导读与联系交流) ｜ **[💌 给用户与 AI 的一封信](./AI_GUIDE.md)** ｜ **[📖 使用说明手册](./USAGE.md)** ｜ [核心理念与作者感悟](#-核心理念与作者感悟) ｜ [界面预览](#️-系统界面与实现效果预览) ｜ [全量脚本名录](#️-全量爬虫脚本名录) ｜ [快速开始](#-快速开始)

---

## 📌 核心导读与联系交流

| 维度 | 说明与直达入口 |
| :--- | :--- |
| 📬 **博主联系 & 大实话** | 比较贫穷。大家对招投标采集、CRM/飞书/钉钉推送改造、或 AI 开发有任何想法随时交流，**有项目随时甩过来**！<br>👉 **联系邮箱**：[`shibaizhelianmeng@gmail.com`](mailto:shibaizhelianmeng@gmail.com)<br>💬 **作者微信（扫码加好友，备注“招投标 / GitHub”）**：<br><img src="./docs/images/wechat_qr.jpg" alt="作者微信二维码 (lapper)" width="150" /> |
| 🏆 **特别赞助鸣谢** | **[ys666.site（AI 大模型聚合中转站）](https://ys666.site)**<br>特别感谢站长慧眼识珠赞助本项目！在用 AI 二开或做标讯分析时，推荐大家使用该站稳定高性价比的模型 API。 |
| 🤖 **AI 二开指南（必读）** | **[《💌 给用户与 AI 助手的一封信》（`AI_GUIDE.md`）](./AI_GUIDE.md)**<br>本项目已打好底层采集与聚合框架，想按自己公司业务做定制，**直接把 `AI_GUIDE.md` 丢给你的 AI 助手**即可。 |
| 📖 **完整使用手册** | **[《📖 系统部署与操作说明》（`USAGE.md`）](./USAGE.md)**<br>包含 `.env` 环境配置、可视化后台 6 大模块说明、命令行速查与公服平台独立爬虫启动方式。 |

---

## 💡 核心理念与作者感悟

这套代码最早是我在大模型尚未普及时，靠人工抠网页 DOM 与正则一点点攒下来的招投标采集底座（15 个独立脚本均以 `wj_`「**无界**」命名，意在技术平权与谦卑）。如今把它脱敏开源，结合近期与**前端、一线销售及招投标人员**的交流，删去客套话，只留三点最真实的想法：

1. **人已经很累了，别再用表单和列表消耗注意力**
   当下的环境里，大家的工作与精神压力都很大。销售和投标人每天连轴转，留给工具的注意力极少——**不是不愿意思考，而是真的太累了，只想喘口气休息一下。** 满屏复杂的筛选表单、每天推送几十条冰冷的列表和数字，天然就会让人抵触。
2. **传统后台形态本身是落后的，别再搞新网站和小程序了**
   坦白讲，本项目如果只看“后台表单 + 列表检索”，在概念上其实是落后的；它真正有价值的部分，是底层的**「六张网」（水网、新型电网、算力网、新一代通信网、城市地下管网、物流网）领域底座**。
   **对不起，现在的网站和小程序真的太多了，看着既累又不顺眼！** 开源这套底座，**不是让大家再去套壳搞什么小程序或新网站**，而是希望大家直接用 **AI 工具（Agent / LLM）** 去读取和串联它。
3. **先定产业链位置，再让 AI 直接交付「精准结论」**
   同样看电网标讯，做元器件、做 AI 算法和做工程施工关注的指标完全不同（所以我把 [`processing/`](./processing) 处理域刻意留白）。先想清楚自身在产业链上下游的位置，再把 [`AI_GUIDE.md`](./AI_GUIDE.md) 喂给 AI，让它在幕后把标书嚼碎、把噪音挡在门外，**只在真正匹配时递上一份能直接拍板的精准结果。**

> 🌟 如果某行代码或这段实话曾带给你一点共鸣，欢迎点亮一颗 **`Star ⭐`** 并关注 [@Lappercn](https://github.com/Lappercn)，我们下一程作品见！

---

## 🖥️ 系统界面与实现效果预览

以下展示内置管理台（[`console/web`](./console/web)，主要用于调试采集源与核验数据底座）的三个核心视图：

### 1. 全局采集总览与资源监控看板（`/overview`）
> 实时掌控正在运行的采集源头、库存公告总量、今日新增入库量、主机内存负载与受控浏览器进程数，支持一键启停任意采集源头：

![全局采集总览看板](./docs/images/overview_dashboard.jpg)

### 2. 采集源头精细化控制与实时流日志（`/collect`）
> 支持按源头灵活调节**采集范围**（如最近 14 天）、**拟人化采集节奏**（从容 / 正常，随机间歇防封禁）、**浏览器引擎切换**（反检测 Undetected Chrome / 原生 Selenium）、**指纹策略**（固定 / 轮换），并按栏目实时追踪翻页进度与标讯附件落盘日志：

![采集源头调度与实时日志](./docs/images/collect_control.jpg)

### 3. 标讯多维检索与结构化字段提取详情（`/notices`）
> 支持跨平台关键词、公告类型、地区、来源联合检索；右侧详情抽屉直观呈现**标题 MD5 指纹（`contentId`）**、**6 级漏斗提取出的预算/控制价**、**采购人与代理机构**、**防错配组合提取出的多联系人名单**、**本地附件包一键下载**及清洗后的公告原文：

![标讯检索与结构化详情抽屉](./docs/images/notices_search.jpg)

---

## ⚖️ 法律合规与免责声明（必读）

> [!CAUTION]
> **在使用、复制、修改或分发本仓库任何代码与文档前，请务必完整阅读以下法律与合规条款。一旦您下载、克隆或运行本项目，即视为您已充分知悉并同意无条件遵守以下全部约定：**

### 1. 性质界定与非营利原则（技术中立与研究属性）
* 本仓库仅展示**通用的浏览器自动化测试、网页 DOM 解析算法与正则表达式文本清洗技术**，属于纯技术方法研究与代码归档。
* **本仓库不包含、不存储、不提供任何真实的商业业务数据库、公民个人隐私数据或涉密数据**。
* 作者发布本项目**不收取任何费用，亦不接受任何商业委托**。严禁任何个人或组织将本项目直接打包用于商业售卖、付费代爬或非法数据交易。

### 2. 数据源属性与《Robots 协议》遵守义务
* 本项目中出现的所有目标网址，其解析目标均严格限定于各平台依法向社会公众公开展示的**公开招投标公告栏目**（依据《中华人民共和国招标投标法》《中华人民共和国政府采购法》向社会公开发布的阳光政务/阳光采购信息）。
* 使用者在运行任何测试脚本前，**必须自行核查并严格遵守目标网站的 `robots.txt`（爬虫协议）及网站《用户服务协议》**。若目标网站更新了服务条款或明确禁止自动化程序访问，使用者应立即停止对该站点的测试。

### 3. 严禁干扰目标系统正常运行（刑法第 286 条合规红线）
* 为保护目标网站服务器，本项目在设计时严格内置了随机休眠等待（`1.5s ~ 3.0s`）、低频间隔调度及节点熔断保护器（`Breaker`）。
* **严禁任何人删改限流休眠代码，严禁使用高并发、多线程或分布式集群对任何目标网站发起高频请求或压力测试**。绝不允许干扰目标网站的正常办公与对外服务，更严禁造成目标服务器负载过高或瘫痪（违反《中华人民共和国刑法》第二百八十六条【破坏计算机信息系统罪】）。

### 4. 严禁突破技术防护与敏感平台红线（刑法第 285 条合规红线）
* **不提供任何商业平台账号或破解凭证**：部分历史研究脚本（如金采网、千里马等）涉及登录后页面的结构解析，本项目已**彻底剥离所有账号凭证与第三方密钥**。使用者仅可在拥有自己合法注册且获授权的账号前提下，在合理频次内做个人学习测试。
* **严禁技术越权与恶意逆向**：严禁利用本项目代码对任何政务、央国企、公共资源交易或特殊行业平台（如 `plap_spider.py` 等仅作静态 DOM 学习示例的脚本）进行非公开接口探测、漏洞扫描、绕过安全防护机制或未经授权的数据抓取（违反《中华人民共和国刑法》第二百八十五条【非法获取计算机信息系统数据罪】）。**强烈建议仅针对本地静态 HTML 样本进行离线解析学习，不在生产环境运行针对敏感站点的抓取。**

### 5. 公民个人信息保护红线（《个人信息保护法》合规）
* 公开招投标公告正文中通常附有项目联系人的姓名与办公电话。本项目中的联系人正则提取逻辑（`contacts`）仅用于演示非结构化文本的邻近窗口提取算法。
* **严禁任何使用者将从公开公告中提取的联系人姓名、电话号码用于电话推销骚扰、垃圾短信发送、非法汇总倒卖或任何侵害公民个人信息的违法活动**（违反《中华人民共和国个人信息保护法》及《刑法》第二百五十三条之一【侵犯公民个人信息罪】）。

### 6. 责任豁免与权利人移除通道（Notice & Takedown）
* 本项目按“原样（AS-IS）”开源分享，作者不对代码的完整性、时效性或适用性作任何明示或暗示的担保。
* **因使用者违反上述条款、违背国家法律法规（包括但不限于《网络安全法》《数据安全法》《个人信息保护法》《反不正当竞争法》《刑法》）或滥用代码所引发的一切服务器封禁、民事侵权赔偿、行政处罚或刑事责任，均由使用者本人独立承担全部法律责任，与本项目作者及交流伙伴无关！**
* **权利人通知通道**：如果任何相关平台方、机构或权利人认为本仓库中的某段解析示例、类名或文档存在不妥或潜在风险，请随时发送邮件至 **`shibaizhelianmeng@gmail.com`** 与作者联系，作者将在收到通知后的第一时间无条件配合删除相关代码或下架处理。

---

## 🕷️ 全量爬虫脚本名录

本项目包含**三个演进阶段**的公开公告解析代码，涵盖全国国家级汇总平台、地方政府采购、能源电力、石油化工、交通运输、通信邮政、民航及烟草金融等 20+ 数据源（背景整理详见 [`所有待爬取的网站.md`](./所有待爬取的网站.md)）。

### 一、 新版「六张网」领域驱动（DDD）插件化模块（`collect/` & `crawl/`）

面向「六张网」基础设施设计的模块化架构，已将全部 **15 个核心公开采购源头** 完整纳入插件体系，支持主从队列分发、断网本地暂存回放（Spool & Replay）、节点熔断与独立浏览器沙箱回收：

| 源头 ID | 所属业务网 | 平台名称 | 官方网址 | 代码位置 | 特色能力说明 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`sgcc_ecp`** | 新型电网 | **国家电网新一代电子商务平台** | `ecp.sgcc.com.cn` | [`collect/sources/sgcc_ecp/`](./collect/sources/sgcc_ecp) / [`crawl/spiders/sgcc.py`](./crawl/spiders/sgcc.py) | 覆盖招标/采购/候选人/结果栏目，支持通过 URL 参数 `noticeId` + `noticeDetId` 构造公开附件下载 |
| **`csg_supply`** | 新型电网 | **中国南方电网供应链统一服务平台** | `www.bidding.csg.cn` | [`collect/sources/csg_supply/`](./collect/sources/csg_supply) / [`crawl/spiders/csg.py`](./crawl/spiders/csg.py) | 支持多栏目分页解析、正文清洗、预算金额与多联系人组合提取、公开附件落盘 |
| **`chnenergy_bid`** | 新型电网 | **国家能源招标网 (国能e招)** | `www.chnenergybidding.com.cn` | [`collect/sources/chnenergy_bid/`](./collect/sources/chnenergy_bid) / [`crawl/spiders/chnenergy.py`](./crawl/spiders/chnenergy.py) | 覆盖招标、资格预审、非招标、中标、变更、候选人公示、终止公告 7 大公开栏目 |
| **`huaneng_ec`** | 新型电网 | **中国华能集团电子商务平台** | `ec.chng.com.cn` | [`collect/sources/huaneng_ec/`](./collect/sources/huaneng_ec) / [`crawl/spiders/huaneng.py`](./crawl/spiders/huaneng.py) | 覆盖招标专栏与非招标专栏 7 大公开栏目，支持 SPA 动态表格与详情提取 |
| **`ccgp_gov`** | 水网 / 政务 | **中国政府采购网** | `search.ccgp.gov.cn` | [`collect/sources/ccgp_gov/`](./collect/sources/ccgp_gov) / [`crawl/spiders/ccgp.py`](./crawl/spiders/ccgp.py) | 覆盖公开招标、询价、竞争性谈判、磋商、单一来源、中标/成交等 12 个政府采购栏目 |
| **`ggzy_gov`** | 水网 / 政务 | **全国公共资源交易平台** | `www.ggzy.gov.cn` | [`collect/sources/ggzy_gov/`](./collect/sources/ggzy_gov) / [`crawl/spiders/ggzy.py`](./crawl/spiders/ggzy.py) | 覆盖工程建设与政府采购两大公开交易汇总分类，支持嵌套 `iframe` 正文提取 |
| **`ccgp_chongqing`** | 水网 / 政务 | **重庆市政府采购网** | `www.ccgp-chongqing.gov.cn` | [`collect/sources/ccgp_chongqing/`](./collect/sources/ccgp_chongqing) / [`crawl/spiders/ccgp_cq.py`](./crawl/spiders/ccgp_cq.py) | 支持相对时间与绝对日期归一化、采购人/代理机构列表元数据与正文联合提取 |
| **`cfcpn_fin`** | 算力网 | **金采网 (中国金融集中采购网)** | `www.cfcpn.com` | [`collect/sources/cfcpn_fin/`](./collect/sources/cfcpn_fin) / [`crawl/spiders/cfcpn.py`](./crawl/spiders/cfcpn.py) | 覆盖金融科技与数据算力相关的采购、征集、结果、更正 4 大栏目 |
| **`chinatelecom_sun`** | 新一代通信网 | **中国电信阳光采购网** | `caigou.chinatelecom.com.cn` | [`collect/sources/chinatelecom_sun/`](./collect/sources/chinatelecom_sun) / [`crawl/spiders/chinatelecom.py`](./crawl/spiders/chinatelecom.py) | 覆盖资格预审、招标、询比、谈判、政企招募、结果公示等 10 大通信采购栏目 |
| **`cnpc_bid`** | 城市地下管网 | **中国石油电子招标投标交易平台** | `www.cnpcbidding.com` | [`collect/sources/cnpc_bid/`](./collect/sources/cnpc_bid) / [`crawl/spiders/cnpc.py`](./crawl/spiders/cnpc.py) | 覆盖招标公告、资格预审及 4 类中标候选人/结果公告栏目，内置安全验证感知保护 |
| **`sinochem_ebid`** | 城市地下管网 | **中化商务电子招投标平台** | `e.sinochemitc.com` | [`collect/sources/sinochem_ebid/`](./collect/sources/sinochem_ebid) / [`crawl/spiders/sinochem.py`](./crawl/spiders/sinochem.py) | 覆盖招标/预审/变更、评标/中标结果、非招标采购 3 大石化与管网相关板块 |
| **`guotie_95306`** | 物流网 | **国铁采购平台 (原 95306)** | `cg.95306.cn` | [`collect/sources/guotie_95306/`](./collect/sources/guotie_95306) / [`crawl/spiders/guotie.py`](./crawl/spiders/guotie.py) | 覆盖铁路物资与工程采购、变更、结果 3 大公开栏目 |
| **`chinapost_11185`** | 物流网 | **中国邮政电子采购与供应平台** | `cg.11185.cn` | [`collect/sources/chinapost_11185/`](./collect/sources/chinapost_11185) / [`crawl/spiders/chinapost.py`](./crawl/spiders/chinapost.py) | 支持列表元数据（项目编号/采购方式/截止时间）提取与详情页内嵌 PDF 原文落盘 |
| **`airchina_pur`** | 物流网 | **中国国航 (中航集团采购管理平台)** | `pur.airchina.com.cn` | [`collect/sources/airchina_pur/`](./collect/sources/airchina_pur) / [`crawl/spiders/airchina.py`](./crawl/spiders/airchina.py) | 覆盖采购公告、澄清公告、中标公示、结果公告、其他公告 5 大民航采购栏目 |
| **`tobacco_cgjy`** | 物流网 | **中国烟草电子采购平台** | `cgjy.tobacco.com.cn` | [`collect/sources/tobacco_cgjy/`](./collect/sources/tobacco_cgjy) / [`crawl/spiders/tobacco.py`](./crawl/spiders/tobacco.py) | 覆盖招标、资格预审、变更、中标候选人公示、结果公告 5 大公开栏目 |

---

### 二、 16 个「无界 (`wj_*`)」标准化公开站点解析脚本（[`wj_spiders/`](./wj_spiders)）

该系列脚本统一归档在 [`wj_spiders/`](./wj_spiders) 文件夹下，包含**全国国家级全行业汇总平台（中国招标投标公共服务平台）**及 15 个核心政企/央国企平台：

| 行业领域 | 脚本文件路径 | 目标平台名称 | 目标网址 | 技术特点与解析范围 |
| :--- | :--- | :--- | :--- | :--- |
| **国家级全行业汇总** | [`wj_spiders/wj_cebpubservice_china.py`](./wj_spiders/wj_cebpubservice_china.py) | **中国招标投标公共服务平台（全国公服平台）** | `bulletin.cebpubservice.com` | **3000+ 行重型可用脚本**（同步保留于 [`legacy_spiders/cebpubservice_spider.py`](./legacy_spiders/cebpubservice_spider.py)）：覆盖能源电力、公路、铁路、石油石化、信息电子等 **26 个全行业分类切换**、多层 `iframe` 定位缓存与滑块验证检测（立即运行：`python wj_spiders/wj_cebpubservice_china.py --now`） |
| **综合政务** | [`wj_spiders/wj_ccgp_china.py`](./wj_spiders/wj_ccgp_china.py) | **中国政府采购网** | `www.ccgp.gov.cn` | 公开招标、询价、竞争性谈判、中标公告等多栏目 DOM 解析 |
| **综合政务** | [`wj_spiders/wj_ccgp_chongqing.py`](./wj_spiders/wj_ccgp_chongqing.py) | **重庆市政府采购网** | `www.ccgp-chongqing.gov.cn` | 地方政采结构化解析示例，支持相对时间/绝对日期过滤、6 级预算与联系人配对提取 |
| **综合政务** | [`wj_spiders/wj_ggzy_china.py`](./wj_spiders/wj_ggzy_china.py) | **全国公共资源交易平台** | `www.ggzy.gov.cn` | 跨行业公共资源交易公开信息列表与详情提取 |
| **能源电力** | [`wj_spiders/wj_sgcc_china.py`](./wj_spiders/wj_sgcc_china.py) | **国家电网电子商务平台 (独立版)** | `ecp.sgcc.com.cn` | 独立运行版国网公开公告解析脚本，含附件链接动态构造示例 |
| **能源电力** | [`wj_spiders/wj_csg_china.py`](./wj_spiders/wj_csg_china.py) | **南方电网供应链平台 (独立版)** | `www.bidding.csg.cn` | 独立运行版南网公开公告解析脚本，覆盖招标、变更及结果公示 |
| **能源电力** | [`wj_spiders/wj_chnenergy_china.py`](./wj_spiders/wj_chnenergy_china.py) | **国家能源招标网** | `www.chnenergybidding.com.cn` | 覆盖招标、资格预审、非招标、中标、变更、候选人公示、终止公告 7 大公开栏目 |
| **能源电力** | [`wj_spiders/wj_huaneng_china.py`](./wj_spiders/wj_huaneng_china.py) | **中国华能集团电子商务平台** | `ec.chng.com.cn` | SPA 动态渲染页面等待、多栏目切换与详情提取 |
| **石油化工** | [`wj_spiders/wj_cnpc_china.py`](./wj_spiders/wj_cnpc_china.py) | **中国石油电子招标投标交易平台** | `www.cnpcbidding.com` | 结合 `ddddocr` 开源 OCR 库学习基础验证码识别与公开公告解析 |
| **石油化工** | [`wj_spiders/wj_sinochem_china.py`](./wj_spiders/wj_sinochem_china.py) | **中化商务电子招投标平台** | `e.sinochemitc.com` | 公开采购公告、控制价与标段文本提取 |
| **交通运输** | [`wj_spiders/wj_guotie_china.py`](./wj_spiders/wj_guotie_china.py) | **国铁采购平台 (原 95306)** | `cg.95306.cn` | 公开物资与工程采购公告解析 |
| **交通运输** | [`wj_spiders/wj_chinapost_china.py`](./wj_spiders/wj_chinapost_china.py) | **中国邮政电子采购与供应平台** | `cg.11185.cn` | 邮政公开采购信息列表分页与详情解析 |
| **民航交通** | [`wj_spiders/wj_airchina_china.py`](./wj_spiders/wj_airchina_china.py) | **中国国航 (中航集团采购平台)** | `pur.airchina.com.cn` | 公开采购公告、截止时间与联系人组合提取 |
| **通信 IT** | [`wj_spiders/wj_chinatelecom_china.py`](./wj_spiders/wj_chinatelecom_china.py) | **中国电信阳光采购网** | `caigou.chinatelecom.com.cn` | 阳光采购公开公告搜索列表与详情页解析 |
| **烟草行业** | [`wj_spiders/wj_tobacco_china.py`](./wj_spiders/wj_tobacco_china.py) | **中国烟草电子采购平台** | `cgjy.tobacco.com.cn` | 遍历招标、资格预审、变更、候选人公示、结果公告 5 大公开栏目 |
| **金融采购** | [`wj_spiders/wj_cfcpn_china.py`](./wj_spiders/wj_cfcpn_china.py) | **金采网 (中国金融集中采购网)** | `www.cfcpn.com` | 金融采购页面解析学习示例（所有硬编码凭证均已剥离，需自行配置合法环境变量） |

---

### 三、 早期专题研究脚本归档（[`legacy_spiders/`](./legacy_spiders)）

存放项目早期学习阶段编写的自动化测试与数据模型脚本（**仅供静态代码阅读与历史架构参考**）：

| 脚本路径 | 研究目标 / 用途 | 代码内容说明 |
| :--- | :--- | :--- |
| [`legacy_spiders/cebpubservice_spider.py`](./legacy_spiders/cebpubservice_spider.py) | **中国招标投标公共服务平台** (`bulletin.cebpubservice.com`) | **可直接运行**（原文件名 `main_updated_2.1.py`，亦同步至 [`wj_spiders/wj_cebpubservice_china.py`](./wj_spiders/wj_cebpubservice_china.py)）：3000+ 行全行业脚本，支持 26 个行业分类自动切换、多层 `iframe` 定位缓存与定时/立即运行（`--now`） |
| [`legacy_spiders/plap_spider.py`](./legacy_spiders/plap_spider.py) | **公开采购页面 DOM 解析示例** | 早期针对 FreeCMS 架构公开公告栏目的 DOM 选择器学习代码（**严禁用于任何高频或违规抓取**） |
| [`legacy_spiders/cfcpn_spider.py`](./legacy_spiders/cfcpn_spider.py) | **金采网 (CLI 多模式版)** | 演示 `argparse` 下的 `run` / `schedule` / `test` 三种命令行运行模式封装 |
| [`legacy_spiders/guotie_spider.py`](./legacy_spiders/guotie_spider.py) | **国铁采购平台 (早期版)** | 早期基于 `undetected_chromedriver` 的页面分页解析学习记录（详见 [`README_guotie.md`](./legacy_spiders/README_guotie.md)） |
| [`legacy_spiders/tobacco_spider.py`](./legacy_spiders/tobacco_spider.py) | **页面滚动与停留模拟示例** | 演示在 Selenium 中如何通过随机页面滚动与间歇停留降低对目标服务器的请求压力 |
| [`legacy_spiders/login_spider.py`](./legacy_spiders/login_spider.py) & [`claw.py`](./legacy_spiders/claw.py) | **聚合检索流程自动化示例** | 演示多关键词循环检索与分页去重逻辑（账号密码已全部清空，仅保留流程框架） |
| [`legacy_spiders/招标中标历史数据抓取/`](./legacy_spiders/招标中标历史数据抓取) | **行业头部企业字典与历史归档研究** | 含 [`industry_companies_to_mongo.py`](./legacy_spiders/招标中标历史数据抓取/industry_companies_to_mongo.py)（33 个行业 Top10 公开头部企业名录构建）与 [`mongo_data_model_example.jsonc`](./legacy_spiders/招标中标历史数据抓取/mongo_data_model_example.jsonc)（企业画像与商品目录 MongoDB 建模示例） |
| [`legacy_spiders/中标数据爬取/`](./legacy_spiders/中标数据爬取) | **中标公告结构化表格提取示例** | [`tender_winner.py`](./legacy_spiders/中标数据爬取/tender_winner.py)，演示如何从详情页 `summaryTable` 表格中提取键值对摘要 |
| [`legacy_spiders/scheduler.py`](./legacy_spiders/scheduler.py) | **轻量级多脚本错峰调度器** | 演示如何通过 Python `subprocess` 按 5 分钟错峰间隔顺序拉起子任务并做超时回收 |

---

## 🧠 核心技术与提取规范

在缺乏低成本大模型 API 的时期，本项目沉淀了一套高可靠、低成本的**规则驱动解析与结构化提取引擎**（详见 [`喂给模型的内容/字段提取逻辑说明.md`](./喂给模型的内容/字段提取逻辑说明.md) 与 [`crawl/extract.py`](./crawl/extract.py)）：

### 1. 标题清洗与跨平台 MD5 指纹去重
同一公开公告往往会在不同汇总平台转载，且带有不同的前缀符号。项目统一采用以下公式计算 `contentId` 唯一主键：

$$\text{contentId} = \operatorname{MD5}\big(\operatorname{Lowercase}(\operatorname{StripSymbols}(\text{Title}))\big)$$

* 自动剔除首尾及中间空白字符、特殊括号与连字符 `【】[]（）-`，并统一转为小写，消除格式微小差异导致的重复入库。

### 2. 多级优先级正则提取漏斗
* **预算/控制价提取（6 级优先级）**：按 `预算金额/项目预算` $\rightarrow$ `最高限价/招标控制价` $\rightarrow$ `采购控制价` $\rightarrow$ `合同估算价/项目概算` $\rightarrow$ `资金来源` $\rightarrow$ `通用金额兜底` 逐级匹配，完整保留千分位数字与单位（万/元）。
* **多联系人防错配组合提取**：
  传统单字段正则极易把“采购人姓名”和“代理机构电话”张冠李戴。本项目优先采用 **50 字符邻近窗口组合匹配**：
  ```python
  r'(项目联系人|联系人|负责人|联系方式|技术咨询|商务咨询|异议联系人)[:：]\s*([\u4e00-\u9fa5]{2,4}).{0,50}?(联系电话|电话|手机)[:：]\s*([\d-]{8,})'
  ```
  将每一对 `(name, phone)` 组装为对象数组 `contacts: [{"name": "...", "phone": "..."}]`，仅在组合匹配未命中时回退至单项兜底匹配。
* **截止时间多句式覆盖**：覆盖“递交/提交截止”、“投标/响应/报价截止”、“开标/开启时间”、“报名截止”及倒装句式（`YYYY年MM月DD日 HH:MM 截止`）。

### 3. 浏览器进程树守卫与断网暂存
* **Windows Job Object 进程树回收**（[`collect/infrastructure/process_guard.py`](./collect/infrastructure/process_guard.py)）：每次启动浏览器分配独立 `user-data-dir` 并登记在 `runtime/browsers`，在 Windows 下绑定系统作业对象（Job Object），解决 Python 进程退出后 `chrome.exe` / `chromedriver.exe` 残留导致内存泄漏的问题。
* **断网暂存回放（Spool & Replay）**：当本地 MongoDB 未启动或断连时，采集结果自动暂存至本地 `spool/` 目录，恢复连接后执行 `python manage.py replay` 即可无损写回。

---

## 🏗️ 系统架构演进（DDD 四边界模型）

项目最新演进的「六张网」底座（详见 [`agent.md`](./agent.md)）严格按四个限界上下文拆开，边界之间只通过公告文档、任务和进程记录交接：

```mermaid
flowchart LR
    subgraph Collect["1. 采集域 (collect / crawl)"]
        S1["sgcc_ecp (国家电网)"]
        S2["csg_supply (南方电网)"]
        S3["插件化扩展源头..."]
    end

    subgraph Ops["4. 运行管理域 (ops / console)"]
        M["manage.py CLI / 节点调度"]
        B["熔断器 Breaker / 进程守卫"]
        V["Vue 3 管理台 (:8788)"]
    end

    subgraph Storage["MongoDB & 本地存储"]
        DB[("notices_power_grid\n任务队列 / 运行日志")]
        FS[("files/ 公开附件\nspool/ 断网暂存")]
    end

    subgraph Processing["2. 处理域 (processing)"]
        P["样本标记 / 词频统计 / 字段提升"]
    end

    subgraph Serve["3. 开放查询域 (serve)"]
        API["FastAPI 开放接口 (:8787)\nSwagger /docs"]
    end

    Ops -->|低频调度 & 守护| Collect
    Collect -->|写入原文| Storage
    Storage <-->|二次计算| Processing
    Storage -->|按六张网边界查询| Serve
    Ops <-->|管理 & 监控| Storage
```

```text
data-foundation/
├── collect/                  # 【采集域】源头实体定义、会话管理、Windows 进程树守卫
│   └── sources/              # 插件化源头目录（启动时自动扫描注册，新增源头无需改调度代码）
│       ├── sgcc_ecp/         # 国家电网源头配置与特殊附件提取器
│       └── csg_supply/       # 南方电网源头配置
├── crawl/                    # 【爬虫引擎】浏览器配置、通用正则提取器、附件落盘与具体 Spider
├── processing/               # 【处理域】入库样本管道（预留词频分析与 AI 字段提升）
├── serve/                    # 【开放查询域】按「六张网」划分查询边界，FastAPI + Swagger (/docs)
├── ops/                      # 【运维底座】MongoDB 存储、Spool 暂存回放、任务队列、熔断器
├── console/                  # 【管理控制台】管理端 FastAPI 路由 + 独立 Vue 3 + Element Plus 前端
│   └── web/                  # 前端工程源码（采集管理、标讯浏览、节点状态、数据库概览）
├── wj_spiders/               # 【无界独立爬虫集】15 个以 wj_ (无界) 命名的标准化政企/央国企解析脚本
├── legacy_spiders/           # 【早期专题归档集】公服平台、千里马、名企历史招中标等早期探索脚本与调度器
├── 喂给模型的内容/            # 【知识库与样本】早期整理的静态 DOM 样本、正则提取逻辑说明与规范文档
├── tests/                    # 【单元测试】正则提取规则、标题指纹与查询边界单元测试
├── config.py                 # 全局环境变量与默认配置加载器
├── manage.py                 # 统一命令行管理入口
├── pyproject.toml            # uv / PEP 621 现代 Python 依赖声明
├── uv.lock                   # uv 跨平台依赖锁文件
├── Dockerfile                # 多阶段构建镜像（前端编译 + uv + 无头 Chromium）
├── docker-compose.yml        # 一键容器化编排（MongoDB + 管理台 + 开放 API + 可选集群节点）
├── deploy.sh / deploy.ps1    # Linux/macOS 与 Windows 一键构建启动脚本
└── .env.example              # 环境变量配置模板（已彻底脱敏）
```

---

## 🚀 快速开始

### 方式一：Docker Compose 一键部署（推荐快速体验 / 服务器部署）

无需在宿主机手动配置 Python、Node.js、MongoDB 和 Chrome 驱动，确保已安装 **Docker & Docker Compose** 后直接一键拉起：

```bash
# Linux / macOS 一键启动（自动初始化 .env 并构建启动）
bash deploy.sh

# Windows PowerShell 一键启动
powershell -ExecutionPolicy Bypass -File .\deploy.ps1

# 或者直接使用原生命令启动
cp .env.example .env
docker compose up -d --build
```

启动完成后直接访问：
* 🖥️ **可视化管理控制台**：`http://127.0.0.1:8788/`（内置管理接口与 Swagger `/docs`）
* 🔌 **独立开放查询 API**：`http://127.0.0.1:8787/docs`
* 🤖 **可选开启后台定时调度与采集 Worker**：`docker compose --profile cluster up -d`

### 方式二：本地开发启动（推荐使用 `uv` 管理依赖）

* **运行环境**：Python `3.10+`、[uv](https://docs.astral.sh/uv/)（或传统 `pip`）、Google Chrome 浏览器、MongoDB `5.0+`、Node.js `18+`（仅修改前端源码时需要）

```bash
# 1. 使用 uv 一键创建虚拟环境并按锁文件安装依赖（推荐）
uv sync

# （备选）若未使用 uv，仍可兼容传统 pip 安装
# pip install -r requirements.txt

# 2. 复制环境变量模板并按需修改本地配置
cp .env.example .env
```

### 常用命令（`manage.py` 入口）

> 若使用 `uv`，在命令前加 `uv run` 即可自动在虚拟环境中执行（无需手动激活 `.venv`）：

```bash
# 自检当前节点、数据库连通性及浏览器配置
uv run python manage.py check

# 单机测试运行指定源头（支持 --channel、--lookback、--pages、--headless 0/1）
uv run python manage.py run sgcc_ecp --pages 1

# 查看库存统计、任务队列与节点状态
uv run python manage.py status

# 启动开放查询 API 服务（默认监听 http://127.0.0.1:8787，Swagger 位于 /docs）
uv run python manage.py api

# 启动可视化管理台（默认监听 http://127.0.0.1:8788）
uv run python manage.py console
```

### 运行单元测试（离线验证正则与架构，无需联网爬取）

推荐直接通过内置的离线单元测试来学习本项目的正则提取规则、金额换算与标题清洗算法，无需对任何外部网站发起真实网络请求：

```bash
uv run python -m unittest discover -s tests
```

---

## ❤️ 致谢、友情链接与联系方式

### 感恩一路同行的伙伴
虽然这个仓库里的大部分代码和脚本是我一点点敲出来的，但这段探索之旅绝不是我一个人的孤军奋战：
* **感谢当时与我并肩作战的小伙伴们**：感谢那段日子里大家一起熬夜讨论技术方案、一起对着复杂的网页结构互相交流学习、互相打气的时光。
* **感谢开源社区的同行、同事与前辈伙伴**：非常感谢在项目摸索期间，许多优秀的同事和伙伴在**业务逻辑梳理、招投标行业认知以及系统架构设计**上给予我的宝贵启发与无私建议。正是因为有大家的思维碰撞，才让这套从早期单脚本演进到 DDD 四边界的数据底座有了完整的灵魂。

### 🔗 特别鸣谢与友情链接
* 🤖 **[ys666.site · AI 模型聚合平台](https://ys666.site)**：特别感谢该平台在日常开发与智能化探索中提供的模型调用便利与支持。如果大家在尝试用现代 AI 重构解析逻辑或做个人技术实验时，需要体验不同大模型的聚合调用，也可以参考了解一下这家平台。
* 🌐 **[LINUX DO 社区 (linux.do)](https://linux.do)**：真诚、友善、团结、专业的技术与开源爱好者社区，感谢社区纯粹的分享氛围与佬友们的交流启发。

### 联系作者
如果您在学习本项目的技术实现时有任何心得交流、定制合作需求，或者相关平台权利人有任何合规反馈与移除需求，欢迎随时通过微信、邮箱或 GitHub 主页与我联系：

* 🐙 **GitHub 主页**：[https://github.com/Lappercn](https://github.com/Lappercn) （如果你觉得有用，别忘了点个 **Star ⭐** 和 **Follow**！）
* 📫 **作者邮箱**：[`shibaizhelianmeng@gmail.com`](mailto:shibaizhelianmeng@gmail.com)
* 💬 **微信扫码交流（`lapper`）**：欢迎备注 **“招投标 / GitHub”** 添加好友交流沟通！

<img src="./docs/images/wechat_qr.jpg" alt="作者微信二维码 (lapper)" width="200" />

> **最后寄语**：技术是一面镜子，愿这份曾在没有强盛 AI 的年代里用心写下的代码，能给正在学习路上摸索的你带来一点点启发。请大家务必善待目标服务器、恪守法律红线，祝各位老板与开发者朋友前程似锦！
