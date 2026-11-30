# 📖 招投标大师 (Tender Master) · 完整使用说明与操作手册

本手册旨在帮助您从零开始部署、启动、配置并日常使用本系统。如果您计划对系统进行二次开发或让 AI 协助您改造业务处理逻辑，请同时阅读根目录下的 **[《给用户与 AI 助手的一封信》（`AI_GUIDE.md`）](./AI_GUIDE.md)**。

---

## 一、 环境准备与安装

本项目同时支持 **Docker Compose 一键容器化部署**（零环境配置）与 **本地原生运行**（推荐使用 `uv` 管理 Python 环境）。

### 方式 A：Docker Compose 一键启动（最省心）

只需本机或服务器已安装 **Docker** 与 **Docker Compose**，镜像内已集成编译好的 Vue 3 前端、`uv` Python 环境、无头 Chromium 与对应版本 `chromedriver`，并自动编排 `MongoDB 7`：

```bash
# Linux / macOS 一键启动
bash deploy.sh

# Windows PowerShell 一键启动
powershell -ExecutionPolicy Bypass -File .\deploy.ps1

# 或直接使用原生 Docker Compose 命令
docker compose up -d --build
```

常用容器运维命令：
```bash
# 查看服务运行状态与健康检查
docker compose ps

# 查看管理台实时日志
docker compose logs -f console

# 额外启动后台定时调度（master）与自动采集节点（worker）
docker compose --profile cluster up -d

# 停止并移除容器（MongoDB 数据卷与本地 files/、runtime/、spool/ 均保留）
docker compose down
```

首次构建会下载 Chromium、系统依赖和 Python 依赖。如果官方源较慢，可以在 `.env` 中设置 `APT_MIRROR=https://mirrors.ustc.edu.cn` 和 `UV_INDEX_URL=https://mirrors.ustc.edu.cn/pypi/simple`，然后运行 `./deploy.sh`。APT 镜像地址应同时提供 `/debian` 和 `/debian-security`。Python 依赖仍按 `uv.lock` 中的版本和哈希安装。

也可以只为这一次构建指定镜像源，并查看各阶段日志。

> ```bash
> APT_MIRROR=https://mirrors.ustc.edu.cn \
> UV_INDEX_URL=https://mirrors.ustc.edu.cn/pypi/simple \
> docker compose --progress plain build console
> ```

---

### 方式 B：本地环境准备与安装（推荐使用 `uv`）

#### 1. 基础软件要求
在本地直接运行本系统前，请确保您的机器（Windows / Linux / macOS）已安装以下基础环境：
* **Python**：`3.10` ~ `3.13`（推荐通过 [uv](https://docs.astral.sh/uv/) 自动管理虚拟环境与解释器）
* **Google Chrome 浏览器**：安装最新版正式版 Chrome 浏览器（系统采集依赖真实浏览器渲染）
* **MongoDB 数据库**：`5.0` 及以上版本（本地默认端口 `27017`；注：即使临时没装或没启动 MongoDB，系统也能通过本地 `spool/` 暂存目录降级运行采集）
* **Node.js**（可选）：`18+`（仅在您需要修改前端 `console/web` 源码并重新执行 `npm run build` 时需要）

#### 2. 安装 Python 依赖（`uv` 推荐 / 兼容 `pip`）
打开终端（PowerShell 或 Bash），进入项目根目录执行：

```bash
# 推荐：使用 uv 根据 pyproject.toml 与 uv.lock 极速同步依赖（自动创建 .venv）
uv sync

# 兼容方式：若使用传统 pip
pip install -r requirements.txt
```

> 💡 使用 `uv sync` 安装后，下文所有 `python ...` 命令均可直接写成 `uv run python ...`（例如 `uv run python manage.py console`），无需手动激活虚拟环境。

#### 3. 配置环境变量（`.env`）
复制根目录下的环境变量模板文件 `.env.example` 为 `.env`：

```bash
# Windows PowerShell / CMD
copy .env.example .env

# Linux / macOS
cp .env.example .env
```

打开 `.env` 文件，按需检查或修改以下常用配置：

| 配置项 | 默认值 | 说明 |
| :--- | :--- | :--- |
| `MONGO_HOST` / `MONGO_PORT` | `localhost` / `27017` | MongoDB 数据库地址与端口 |
| `MONGO_USER` / `MONGO_PASS` | 空 | 若本地 MongoDB 未开启密码认证，保持为空即可 |
| `COLLECT_DB` | `six_collect` | 新版「六张网」采集主数据库名 |
| `CRAWL_LOOKBACK_DAYS` | `14` | 默认回看采集最近多少天的公告 |
| `CRAWL_MAX_PAGES` | `40` | 单次运行每个栏目最多向后翻多少页 |
| `CRAWL_HEADLESS` | `1` | `1` 为后台无头模式（不弹窗），`0` 为显示浏览器窗口（适合调试） |
| `CRAWL_BROWSER` | `undetected` | 默认使用反检测 Chrome（`undetected`），也可设为原生 `selenium` |
| `CONSOLE_PORT` | `8788` | 可视化管理后台与聚合接口监听端口 |
| `API_PORT` | `8787` | 独立开放查询 API 服务监听端口 |
| `CFCPN_USERNAME` / `CFCPN_PASSWORD` | 空 | **金采网**登录账号与密码（开源已脱敏，需采集金采网时请填入您自己注册的账号） |
| `YESCAPTCHA_CLIENT_KEY` | 空 | 第三方打码平台 Key（仅部分需要打码的定制场景使用） |

---

## 二、 三步快速启动系统

### 第一步：系统环境自检
在命令行执行以下命令，检查当前节点、数据库连接、分库分表以及 15 个采集源头是否加载正常：

```bash
python manage.py check
```

如果您想在不联网的情况下验证系统的**正则提取引擎（预算、联系人、截止时间）与标题 MD5 去重算法**，可以运行内置的 33 项离线单元测试：

```bash
python -m unittest discover -s tests
```

### 第二步：启动可视化网页管理后台（最常用）
执行以下命令一键启动管理台服务：

```bash
python manage.py console
```

启动成功后，打开浏览器访问：
* 🖥️ **可视化管理控制台**：**[http://127.0.0.1:8788/](http://127.0.0.1:8788/)**
* 📄 **Swagger 开放接口文档**：**[http://127.0.0.1:8788/docs](http://127.0.0.1:8788/docs)**

---

## 三、 可视化网页管理后台使用指南

管理后台左侧共有 **6 大功能模块**，日常操作全部可以在网页上点按钮完成：

### 1. 全局总览（`/overview`）
* **顶部 4 大核心指标卡**：实时展示当前正在运行的采集源数量、库存标讯总量（及今日新增入库量）、今日任务采集保存数、当前服务器内存占用率及受控浏览器进程数。
* **源头快速启停表**：列出全部 15 个已注册的政企/央国企采集源头、所属“六张网”分类、覆盖公开栏目数与运行状态。支持右上角关键词搜索，点击右侧 **「启动采集」** 或 **「停止进程」** 即可一键控制。

### 2. 采集调度（`/collect`）
* **左侧源头列表**：点击任意一个采集平台（如“中国南方电网供应链统一服务平台”或“国家电网新一代电子商务平台”），右侧即加载该平台的专属配置与实时日志。
* **采集参数精细调节**：
  * **采集范围**：可选择回看最近 3 小时、今天、最近 3 天、最近 7 天、最近 14 天、最近 30 天等。
  * **运行方式**：调试时可切换为 **「显示窗口」**（直观看到浏览器自动翻页和点击过程），日常挂机建议 **「无头模式」**。
  * **浏览器与指纹**：支持切换「反检测 Chrome / 普通 Chrome」及「固定指纹 / 动态轮换」。
  * **采集节奏（防封禁核心）**：支持 **「从容」** 与 **「正常」** 两档随机拟人停顿策略（点击旁边按钮可查看具体随机停顿秒数说明）。
  * 修改后点击 **「保存当前源头设置」**，或点击 **「全部源头同步此范围与节奏」** 批量生效。
* **实时栏目进度与落盘流日志**：启动采集后，下方会实时刷新每个栏目的当前页码、已保存/跳过/失败条数，以及每一条标讯入库和附件下载落盘的流水明细。

### 3. 标讯检索（`/notices`）
* **多维联合查询**：支持按**关键词**（匹配标题、采购人、项目编号、摘要）、**公告类型**（如招标公告、中标公示）、**所属地区**（如广东、北京）、**采集源头**联合筛选。
* **结构化详情抽屉**：点击任意标讯右侧的 **「查看」**（或双击行）：
  * 顶部直接展示所属六张网、公告类型、地区、标题以及去重用的 **标题 MD5 指纹（`contentId`）**；
  * 清晰列出 **6 级漏斗提炼出的预算/控制价**、**采购人与代理机构**、**截止时间**；
  * **防错配提取联系人表**：展示自动成对绑定的联系人姓名与电话；
  * **清洗后公告正文** 与 **本地落盘附件包一键下载**（抓取时已下载到 `files/` 目录的标书附件可直接点击下载）。
* **人工补录与字段修正**：
  * 点击右上角 **「+ 人工补录公告」** 可手动录入外部标讯（系统会自动计算指纹并尝试从正文中提取地区和采购人）；
  * 点击某条公告的 **「修改」**，可人工修正类型、地区、采购人、项目编号、预算等整理字段（注：为保证数据真实可溯源，原始标题、原文链接和正文受保护不可篡改）。

### 4. 开放接口（`/api-catalog`）
* 展示按中央「六张网」划分的 6 大业务网查询边界（**水网、新型电网、算力网、新一代通信网、城市地下管网、物流网**）及其下属采集源头。
* **Open API 在线演练场**：无需打开 Postman，直接在页面输入关键词点击 **「发起 API 调用」**，即可看到真实的 `GET /api/nets/{net_id}/notices?...` 请求路径与返回结果。您可以直接将该 URL 接入您公司的 **CRM 系统、ERP 或企业微信/钉钉机器人**。

### 5. 数据存储（`/storage`）
* 查看 DDD 四边界分库拓扑（`six_collect`、`six_process`、`six_serve`）、各集合表文档数量、最近 14 天每日新插入与采集保存趋势，以及历史每一次采集批次的执行结果与异常说明。
* **本机断网暂存（Spool）监控**：当 MongoDB 断连时，采集到的数据会自动写入本地 `spool/` 目录并在此处显示暂存条数。

### 6. 集群节点（`/nodes`）
* 适合多机分布式部署或后台定时挂机使用：
  * 可在网页上一键启动/停止 **「主节点调度器（master）」**（按周期自动派发任务）与 **「采集工作节点（worker）」**（自动认领队列任务并执行采集）。
  * 支持查看或解除某个源头的 **熔断保护（Breaker）**，支持一键向集群队列派发全量栏目任务、回收超时任务或新增从节点配置。

---

## 四、 命令行（CLI）常用操作速查

除了网页后台，您也可以通过 [`manage.py`](./manage.py) 在终端或服务器定时任务（Crontab / Windows 任务计划程序）中直接驱动系统：

```bash
# 1. 环境与配置自检
python manage.py check

# 2. 查看当前库存统计、队列任务与节点状态
python manage.py status

# 3. 查看最近 20 条采集运行日志（可加 --crawler sgcc_ecp 按源头过滤）
python manage.py logs --limit 20

# 4. 单机直接运行指定源头采集（强烈推荐首次测试某个网站时使用！）
# 参数说明：
#   --pages 1        只抓第 1 页（测试连通性）
#   --headless 0     显示浏览器界面（方便观察页面加载与登录/验证码情况）
#   --pace calm      使用“从容”拟人节奏
#   --force          若该源头因连续失败处于熔断冷却期，强制忽略熔断运行
python manage.py run csg_supply --pages 1 --headless 0
python manage.py run sgcc_ecp --pages 1

# 5. 将断网期间暂存在本地 spool/ 目录的数据无损写回 MongoDB
python manage.py replay

# 6. 仅启动对外开放查询 API 服务（默认监听 http://127.0.0.1:8787）
python manage.py api

# 7. 启动可视化管理后台（同时包含管理接口与开放查询 API，默认监听 http://127.0.0.1:8788）
python manage.py console

# 8. 单独运行「中国招标投标公共服务平台」（全国 26 个行业全量汇总爬虫，3000+ 行重型脚本）
# 加 --now 参数为立即运行抓取最近 7 天数据；不加 --now 则进入每日 16:00 定时运行模式
python wj_spiders/wj_cebpubservice_china.py --now
```

### 分布式 / 后台无人值守队列命令：

```bash
# 查看或修改各源头的自动调度周期（例如把南方电网设为每 120 分钟抓一次，回看 7 天）
python manage.py schedule
python manage.py schedule csg_supply --every 120 --lookback 7 --enabled 1

# 手动向任务队列投入一轮全量默认栏目任务（加 --dry-run 可先预览不入队）
python manage.py dispatch

# 启动主节点守护循环（到点自动往队列投递任务）
python manage.py master

# 启动工作节点守护循环（自动从队列领取任务并打开浏览器采集，加 --once 只领 1 条即退出）
python manage.py work
```

---

## 五、 常见问题排查（FAQ）

1. **Q：启动采集后报错提示 ChromeDriver 版本不匹配或找不到浏览器？**
   * **A**：请确认本机已安装正式版 Google Chrome 浏览器。若网络环境下载驱动受阻，可手动下载与您本机 Chrome 版本一致的 `chromedriver.exe` 并放入系统 `PATH` 环境变量目录（或 Python 安装目录）下。
2. **Q：某个采集源头连续失败后提示“正在熔断，冷却结束前不再打开浏览器”？**
   * **A**：这是系统内置的 **节点熔断保护器（Breaker）**，防止在目标网站维护或网络异常时死循环请求。您可以去网页后台 **「集群节点」** 页面点击该节点熔断标签旁的 **「解除」**，或者在命令行加上 `--force` 参数强制运行。
3. **Q：为什么采集时没有报错，但网页上查不到新公告？**
   * **A**：请先看右上角或「数据存储」页是否提示“数据库未连通”。如果 MongoDB 没启动，抓到的公告已经安全保存在项目根目录的 `spool/` 文件夹下；启动 MongoDB 后执行 `python manage.py replay` 即可全部写回数据库。
4. **Q：我想修改前端 Vue 页面，改完怎么生效？**
   * **A**：前端源码位于 [`console/web/src`](./console/web/src)。修改后进入 `console/web` 目录执行 `npm install` 和 `npm run build`，生成的静态文件会自动输出到 `console/web/dist`，刷新 `http://127.0.0.1:8788` 即可看到最新界面。

---

📫 **需要二次开发、CRM 对接或采集逻辑交流？**
欢迎随时联系作者邮箱：**[`shibaizhelianmeng@gmail.com`](mailto:shibaizhelianmeng@gmail.com)**
