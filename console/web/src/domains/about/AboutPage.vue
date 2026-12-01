<template>
  <div class="about-page">
    <!-- 顶部作者名片 -->
    <el-card shadow="never" class="hero-card gap">
      <div class="hero-inner">
        <div class="hero-main">
          <div class="author-badge">L</div>
          <div class="hero-copy">
            <div class="hero-tags">
              <span class="hero-pill">Open Source · 开源底座</span>
              <span class="hero-pill hero-pill-sub">@Lappercn</span>
            </div>
            <h2>你好，我是 Lappercn</h2>
            <p>
              这套「六张网」招投标采集底座源于早期的深网 DOM 解析与正则提取沉淀，现已脱敏开源。目前我时间充裕，对<strong>专项采集、AI 标讯研判、或飞书 / 钉钉 / CRM 商机推送改造</strong>有任何想法欢迎随时交流，有项目直接甩过来！
            </p>
          </div>
        </div>
        <div class="hero-actions">
          <el-popover placement="left" :width="210" trigger="hover">
            <template #reference>
              <el-button size="default" class="wechat-btn">
                💬 微信扫码联系 (lapper)
              </el-button>
            </template>
            <div class="qr-pop">
              <img :src="wechatQr" alt="作者微信二维码" class="qr-pop-img" />
              <p>扫码添加 <strong>lapper</strong><br />备注“招投标 / GitHub”</p>
            </div>
          </el-popover>
          <div class="hero-sub-actions">
            <el-button
              type="primary"
              size="small"
              tag="a"
              href="https://github.com/Lappercn"
              target="_blank"
              rel="noopener noreferrer"
            >
              GitHub 主页 ↗
            </el-button>
            <el-button
              size="small"
              class="repo-btn"
              tag="a"
              href="https://github.com/Lappercn/tender-master"
              target="_blank"
              rel="noopener noreferrer"
            >
              点亮 Star ⭐
            </el-button>
          </div>
        </div>
      </div>
    </el-card>

    <!-- 三点核心感悟（无废话精简卡片） -->
    <el-row :gutter="16" class="kpi-row">
      <el-col v-for="item in INSIGHTS" :key="item.tag" :xs="24" :md="8">
        <el-card shadow="hover" class="kpi-card idea-card" :class="item.accent">
          <div>
            <div class="idea-tag">{{ item.tag }}</div>
            <h3 class="idea-title">{{ item.title }}</h3>
            <p class="idea-desc">{{ item.desc }}</p>
          </div>
          <p class="kpi-sub idea-foot">{{ item.foot }}</p>
        </el-card>
      </el-col>
    </el-row>

    <!-- 底部：合作方向 & 微信联系名片 -->
    <el-row :gutter="16" class="detail-row">
      <el-col :xs="24" :lg="13" class="detail-col">
        <el-card shadow="never" class="full-card">
          <template #header>
            <div class="bar">
              <span>可以找我聊什么？</span>
              <el-tag size="small" type="success" effect="light">欢迎交流与合作</el-tag>
            </div>
          </template>
          <div class="coop-list">
            <div v-for="topic in TOPICS" :key="topic.title" class="coop-item">
              <div class="coop-dot"></div>
              <div>
                <strong>{{ topic.title }}</strong>
                <p>{{ topic.detail }}</p>
              </div>
            </div>
          </div>
          <div class="ai-guide-bar">
            🤖 <strong>AI 二开捷径</strong>：直接把仓库根目录的 <code>AI_GUIDE.md</code> 丢给 Cursor / Claude Code / Antigravity，即可按你的业务自动改造 <code>processing/</code> 处理管道。
          </div>
        </el-card>
      </el-col>

      <el-col :xs="24" :lg="11" class="detail-col">
        <el-card shadow="never" class="full-card">
          <template #header>
            <div class="bar">
              <span>联系方式</span>
              <el-tag size="small" effect="plain">备注“招投标 / GitHub”</el-tag>
            </div>
          </template>

          <div class="wechat-card">
            <el-image
              :src="wechatQr"
              :preview-src-list="[wechatQr]"
              preview-teleported
              fit="contain"
              class="wechat-qr-img"
            />
            <div class="wechat-info">
              <span class="wechat-badge">微信扫码加好友</span>
              <h4>lapper</h4>
              <p>点击二维码可放大预览，技术探讨或项目定制随时欢迎。</p>
            </div>
          </div>

          <el-descriptions :column="1" border size="small">
            <el-descriptions-item label="GitHub">
              <div class="contact-cell">
                <a :href="GITHUB_PROFILE" target="_blank" rel="noopener noreferrer" class="ext-link">
                  {{ GITHUB_PROFILE }} ↗
                </a>
                <el-button size="small" text type="primary" @click="copyText(GITHUB_PROFILE, 'GitHub 主页')">复制</el-button>
              </div>
            </el-descriptions-item>
            <el-descriptions-item label="开源仓库">
              <div class="contact-cell">
                <a :href="GITHUB_REPO" target="_blank" rel="noopener noreferrer" class="ext-link">
                  {{ GITHUB_REPO }} ↗
                </a>
                <el-button size="small" text type="primary" @click="copyText(GITHUB_REPO, '仓库链接')">复制</el-button>
              </div>
            </el-descriptions-item>
            <el-descriptions-item label="联系邮箱">
              <div class="contact-cell">
                <a :href="`mailto:${EMAIL}`" class="ext-link">{{ EMAIL }}</a>
                <el-button size="small" text type="primary" @click="copyText(EMAIL, '邮箱')">复制</el-button>
              </div>
            </el-descriptions-item>
          </el-descriptions>

          <p class="compliance-note">
            ⚖️ 本项目仅面向依法公开的招投标公告做技术研究，请遵守目标站点协议、保持低频友好访问。
          </p>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import wechatQr from "../../assets/wechat_qr.jpg"
import { tell } from "../../shared/feedback.js"

const GITHUB_PROFILE = "https://github.com/Lappercn"
const GITHUB_REPO = "https://github.com/Lappercn/tender-master"
const EMAIL = "shibaizhelianmeng@gmail.com"

const INSIGHTS = [
  {
    tag: "01 · 体恤疲惫的注意力",
    title: "人已经很累了，别再塞表单和列表",
    desc: "和前端、销售、招投标部门聊完最大的感受是当下大家的工作与精神压力都太大了。不是不愿思考，是真的太累、想休息——满屏表单和每日推送的冰冷数字列表，天然令人抵触。",
    foot: "克制打扰 · 替疲惫的人省下心力",
    accent: "",
  },
  {
    tag: "02 · 别再造新网站和小程序",
    title: "传统后台已落后，让 AI 工具直接来读它",
    desc: "坦白讲，本平台“表单+列表”形态是落后的，真正超前的是「六张网」数据底座。对不起，现在的网站和小程序太多、看着也不顺眼！请直接用 AI 工具读取并串联它，只交付能拍板的精准结论。",
    foot: "不做套壳新入口 · 给 AI 当幕后燃料",
    accent: "kpi-green",
  },
  {
    tag: "03 · 无界 (wj_) 与业务留白",
    title: "先定产业链位置，把处理域交给 AI",
    desc: "15 个独立脚本以 wj_（无界）命名，意在技术平权与谦卑。底座已做好采集去重与开放接口，而 processing/ 刻意留白，方便你按自身产业链位置用 AI 提炼专属结论。",
    foot: "放下术语炫技 · 回归真实业务痛点",
    accent: "kpi-purple",
  },
]

const TOPICS = [
  {
    title: "AI 精准标讯研判与结论推送",
    detail: "基于底座接入大模型，替销售读完标书与附件，只把真正匹配的高价值结论推到飞书 / 钉钉 / CRM。",
  },
  {
    title: "政企与央国企采购源定制适配",
    detail: "特定行业平台解析维护、页面改版适配与拟人化低频稳态采集交流。",
  },
  {
    title: "开源共建与 Issue 反馈",
    detail: "欢迎在 GitHub 提 Issue / PR 交流架构改造、部署体验或业务想法。",
  },
]

async function copyText(value, label) {
  try {
    if (navigator.clipboard && window.isSecureContext) {
      await navigator.clipboard.writeText(value)
    } else {
      const input = document.createElement("textarea")
      input.value = value
      input.style.position = "fixed"
      input.style.opacity = "0"
      document.body.appendChild(input)
      input.focus()
      input.select()
      document.execCommand("copy")
      document.body.removeChild(input)
    }
    tell(`已复制${label}：${value}`)
  } catch {
    tell(`复制失败，请手动复制：${value}`, "warning")
  }
}
</script>

<style scoped>
.hero-card {
  border: 0 !important;
  background: linear-gradient(135deg, #0b1120 0%, #0f172a 55%, #1e3a8a 100%) !important;
  color: #f8fafc;
  box-shadow: 0 10px 24px -8px rgba(15, 23, 42, 0.32) !important;
}

.hero-inner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
  padding: 4px 2px;
  flex-wrap: wrap;
}

.hero-main {
  display: flex;
  align-items: center;
  gap: 16px;
  flex: 1;
  min-width: 280px;
}

.author-badge {
  width: 50px;
  height: 50px;
  border-radius: 14px;
  background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22px;
  font-weight: 800;
  color: #ffffff;
  box-shadow: 0 6px 16px rgba(37, 99, 235, 0.45);
  flex-shrink: 0;
}

.hero-copy h2 {
  margin: 6px 0 6px;
  font-size: 19px;
  font-weight: 700;
  color: #ffffff;
}

.hero-copy p {
  margin: 0;
  font-size: 13.5px;
  line-height: 1.72;
  color: rgba(226, 232, 240, 0.9);
}

.hero-copy p strong {
  color: #ffffff;
}

.hero-tags {
  display: flex;
  align-items: center;
  gap: 8px;
}

.hero-pill {
  display: inline-block;
  padding: 2px 10px;
  border-radius: 999px;
  font-size: 11.5px;
  font-weight: 600;
  background: rgba(59, 130, 246, 0.25);
  color: #93c5fd;
  border: 1px solid rgba(96, 165, 250, 0.35);
}

.hero-pill-sub {
  background: rgba(255, 255, 255, 0.1);
  color: #e2e8f0;
  border-color: rgba(255, 255, 255, 0.16);
}

.hero-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
  min-width: 210px;
}

.hero-sub-actions {
  display: flex;
  gap: 8px;
}

.hero-sub-actions .el-button {
  flex: 1;
  margin-left: 0 !important;
}

.wechat-btn {
  width: 100%;
  font-weight: 600;
  background: linear-gradient(90deg, #059669 0%, #10b981 100%) !important;
  border-color: #10b981 !important;
  color: #ffffff !important;
  box-shadow: 0 6px 16px rgba(16, 185, 129, 0.32);
}

.wechat-btn:hover {
  filter: brightness(1.06);
}

.repo-btn {
  background: rgba(255, 255, 255, 0.12) !important;
  border-color: rgba(255, 255, 255, 0.24) !important;
  color: #ffffff !important;
}

.repo-btn:hover {
  background: rgba(255, 255, 255, 0.2) !important;
}

.qr-pop {
  text-align: center;
  padding: 2px;
}

.qr-pop-img {
  width: 176px;
  border-radius: 8px;
  display: block;
  margin: 0 auto 6px;
  border: 1px solid #e2e8f0;
}

.qr-pop p {
  margin: 0;
  font-size: 12px;
  line-height: 1.5;
  color: #334155;
}

.idea-card .idea-tag {
  font-size: 11.5px;
  font-weight: 700;
  color: var(--primary-color);
  margin-bottom: 6px;
}

.idea-card.kpi-green .idea-tag {
  color: #059669;
}

.idea-card.kpi-purple .idea-tag {
  color: #7c3aed;
}

.idea-title {
  margin: 0 0 8px;
  font-size: 15px;
  font-weight: 700;
  color: var(--text-main);
  line-height: 1.4;
}

.idea-desc {
  margin: 0;
  font-size: 13px;
  line-height: 1.72;
  color: var(--text-regular);
}

.idea-foot {
  padding-top: 10px;
  margin-top: 12px !important;
  border-top: 1px dashed var(--border-subtle);
  font-weight: 500;
}

.detail-row {
  display: flex;
  flex-wrap: wrap;
}

.detail-col {
  display: flex;
  margin-bottom: 16px;
}

.full-card {
  width: 100%;
}

.coop-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.coop-item {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  padding: 11px 14px;
  border-radius: 10px;
  background: #f8fafc;
  border: 1px solid var(--border-subtle);
}

.coop-dot {
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: var(--primary-color);
  margin-top: 7px;
  flex-shrink: 0;
}

.coop-item strong {
  display: block;
  font-size: 13.5px;
  color: var(--text-main);
  margin-bottom: 3px;
}

.coop-item p {
  margin: 0;
  font-size: 12.5px;
  line-height: 1.6;
  color: var(--text-regular);
}

.ai-guide-bar {
  margin-top: 14px;
  padding: 10px 14px;
  border-radius: 8px;
  background: #eff6ff;
  border: 1px solid #bfdbfe;
  font-size: 12.5px;
  line-height: 1.6;
  color: #1e3a8a;
}

.ai-guide-bar code {
  padding: 1px 5px;
  border-radius: 4px;
  background: rgba(37, 99, 235, 0.1);
  font-family: Consolas, monospace;
}

.wechat-card {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 12px;
  margin-bottom: 14px;
  border-radius: 10px;
  background: linear-gradient(135deg, #ecfdf5 0%, #f8fafc 100%);
  border: 1px solid #a7f3d0;
}

.wechat-qr-img {
  width: 104px;
  height: 104px;
  border-radius: 8px;
  background: #ffffff;
  padding: 4px;
  border: 1px solid #d1fae5;
  flex-shrink: 0;
  cursor: zoom-in;
}

.wechat-info h4 {
  margin: 5px 0 4px;
  font-size: 15px;
  font-weight: 700;
  color: #064e3b;
}

.wechat-info p {
  margin: 0;
  font-size: 12.5px;
  line-height: 1.55;
  color: #334155;
}

.wechat-badge {
  display: inline-block;
  padding: 2px 8px;
  border-radius: 999px;
  font-size: 11px;
  font-weight: 600;
  background: #10b981;
  color: #ffffff;
}

.contact-cell {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
}

.ext-link {
  color: var(--primary-color);
  text-decoration: none;
  font-weight: 500;
  word-break: break-all;
}

.ext-link:hover {
  text-decoration: underline;
}

.compliance-note {
  margin: 12px 0 0;
  font-size: 12px;
  line-height: 1.55;
  color: var(--text-muted);
}
</style>
