<p align="center">
  <img src="https://img.shields.io/badge/platform-macOS_13+-black?style=flat-square&logo=apple&logoColor=white" alt="macOS 13+">
  <img src="https://img.shields.io/badge/swift-5.9+-F05138?style=flat-square&logo=swift&logoColor=white" alt="Swift 5.9+">
  <img src="https://img.shields.io/badge/python-3.8+-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.8+">
  <img src="https://img.shields.io/badge/license-MIT-green?style=flat-square" alt="MIT License">
  <a href="https://github.com/cclank/tokei/stargazers"><img src="https://img.shields.io/github/stars/cclank/tokei?style=flat-square&color=yellow" alt="Stars"></a>
  <a href="https://github.com/cclank/tokei/releases"><img src="https://img.shields.io/github/v/release/cclank/tokei?style=flat-square&color=blue" alt="Release"></a>
</p>

<h1 align="center">⏱ Tokei 知度</h1>

<p align="center">
  <strong>macOS 菜单栏 AI 编程用量监控</strong><br>
  <sub>了然于心，掌控全局。</sub><br><br>
  <a href="https://tokei.lanshuagent.com">🌐 官网</a> · <a href="https://github.com/lipf6/tokei/releases/latest">⬇️ 下载</a> · <a href="#english">English</a>
</p>

---

## 什么是 Tokei？

Tokei 是一款 **macOS 菜单栏应用**，实时追踪 20+ 款 AI 编程工具的用量、成本和额度。Token 统计以本地日志为主，额度查询使用对应工具已有的本机登录态或用户明确保存的 API Key。

### 支持的工具

| 工具 | 追踪指标 |
|------|----------|
| **Claude Code** | Token（输入/输出/缓存）、成本、配额、模型 |
| **Codex CLI** | Token、成本、配额、会话 |
| **Skydive**（macOS） | 本机会话时长、任务数、Codex 共享周额度和按时长估算的消耗 |
| **Gemini / Antigravity CLI** | Token、思考量、成本、模型；Antigravity 支持账号额度、分池周轨迹和本机周期容量估算 |
| **Cursor** | 账号 Token、请求、API 价成本、按模型统计、套餐额度 |
| **Zed** | Edit Predictions、订阅周期、账号与套餐 |
| **Sub2API** | 日/周/月额度、限流窗口、余额、请求与 Token 摘要 |
| **z.ai / GLM** | 近 30 天账号 Token、按模型统计、会话/周期/MCP 额度、BigModel CN 余额 |
| **Grok Build** | Token（输入/输出/缓存/推理）、会话、上下文、延迟、配额（本地日志；可选实时） |
| **Grok Bot** | 本地会话活动；授权后显示官方 Token、缓存、模型、成本与账号额度 |
| **Qoder Desktop** | Token、缓存、会话、调用次数、模型 |
| **QoderWork** | Token、调用次数、子 Agent、时长、上下文 |
| **Qoder CLI** | 会话、调用、工具、活跃时长、估算 Token |
| **Qoder CN** | 国内版单独统计：会话、调用、活跃时长、Credits；有精确 usage 时显示 Token |
| **Hermes** | Token、成本、缓存命中率、模型 |
| **ZCode** | Token（输入/输出/缓存/推理）、成本、模型 |
| **MiMoCode** | Token（输入/输出/缓存/推理）、成本、模型 |
| **DevEco Code** | Token（输入/输出/缓存/推理）、模型、会话、项目；内置华为通道免费，只展示消息里记录的成本 |
| **OpenClaw** | Token、成本、任务、模型 |
| **Pi Coding Agent CLI** | Token、成本、缓存命中率、模型、项目 |
| **Prime Agent** | Token、成本、缓存命中率、模型、项目（含 RLM 子代理） |
| **WorkBuddy** | Token、成本、缓存命中率、模型、项目 |
| **WorkBuddy Intl.** | Token、成本、缓存命中率、模型、项目 |
| **CodeBuddy Code** | Token、缓存命中率、原生 Credit、模型、项目；不读取账户余额 |
| **DeepSeek Harness** | Token（输入/输出/缓存/推理）、成本、模型、项目 |
| **OpenCode** | Token、成本、缓存命中率、模型 |
| **Qwen Code** | Token、思考量、成本、模型 |
| **千问办公（QwenWork）** | 套餐与加购积分余额、团队共享资源包 |
| **Qoder** | Token、调用次数、配额 |
| **QoderWork** | Token、调用次数、配额 |
| **Kimi Code** | Token（输入/输出/缓存）、会话、模型、项目、周/5 小时额度、Extra Usage |
| **Muse 桌面版**（macOS，默认关闭） | 主聊天的输入、输出、平均输出速度、首字延迟和本机历史统计 |
| **Muse Code** | Token（输入/输出/缓存/推理）、成本、模型、项目 |
| **Command Code** | Token（输入/输出/缓存）、成本、模型、项目 |
| **Devin** | Token（输入/输出/缓存）、成本、模型、会话；日/周/消息额度、套餐与账号、超额余额 |
| **MiniMax Code** | Token（输入/输出/缓存）、成本、模型、会话、项目；可选 Token Plan 5 小时 / 周额度（填入 Key 后联网查询） |

## 功能一览

### 实时监控
- 30 秒自动刷新，菜单栏直接显示配额/用量
- 菜单栏支持经典白、彩色、刻度、圆点、数字、星轨、椰影 7 种样式
- 双额度、单额度、仅图标 3 档信息量，最窄只占一个状态栏槽位
- 按工具展示卡片，一眼掌握所有 AI 工具状态

### 成本估算
- 基于 API 实际定价估算成本（非订阅费用）
- CodeBuddy 优先展示产品原生 Credit；没有精确价格的模型不会冒充美元成本
- 317 个模型价格表（来源 OpenRouter），支持一键更新
- DeepSeek Harness 官方路由按请求时间使用工作日北京时间潮汐价格；OpenRouter 等其他路由仍按价格表计算
- 本地价格覆盖（`pricing_overrides.json`），更新不丢失
- 未知模型按家族关键词回退，兜底用 Opus 价格（保守上限）

### 数据面板
- 每日成本折线图
- 每周热力图
- 工具用量占比分析

### 时间维度
- 今天 / 昨天 / 本周 / 上周 / 本月 / 今年
- macOS：点时间选项旁的日历，自选起止日期（含首尾两天），查看本机账本中的工具用量、成本、每日趋势和模型排行。
- 随时切换，对比不同时段用量趋势

### 项目追踪
- 按项目维度查看 Claude Code / Pi / WorkBuddy / WorkBuddy Intl. / CodeBuddy / Grok Build 用量
- 了解每个项目消耗了多少 Token 和成本

### 多设备同步
- 基于 Git 的跨设备同步（Mac + Linux 服务器）
- Mac 端设置里一键开启
- 远程 Linux 服务器支持 crontab 自动采集和同步
- 也可以让 Claude Code 帮你自动完成全部配置

### 年度回顾（Wrapped）
- 回顾你一整年的 AI 编程旅程
- 总用量、总成本、高峰日、工具偏好等统计

### 久坐提醒
- 感知空闲状态，智能提醒休息
- 可自定义间隔时间

### 隐私优先
- 核心 Token、成本和项目统计均在本机完成，不向 Tokei 服务上传这些用量数据；Cursor 与 z.ai 还可读取对应 Provider 返回的账号级 Token/模型摘要
- 应用活跃统计默认开启，可在「设置 → 隐私与额度 → 应用活跃统计」关闭；升级保留已明确关闭的选择，重新开启于下次启动生效。启用期间，每次应用启动仅尝试上报一次随机安装 ID、Tokei 版本、系统名称和主次版本；服务端记录首次/最近活跃时间及最近一次来源 IP。关闭后停止发送，已发送的数据不会自动删除。安装 ID 独立保存在本机，不进入多设备同步。详情见 [应用活跃统计说明](docs/activity-statistics.md)
- Codex 额度使用本机 Codex 登录态读取官方接口；重置卡每小时自动查询一次，最近一张到期后可提前刷新
- Kimi Code 额度使用 Kimi Code CLI 已有的本机登录态读取官方接口。Tokei 只读 `access_token`，从不使用同目录的 `refresh_token` 代为刷新（避免顶掉 CLI 自己的登录态）；登录态过期时直接跳过查询，卡片改为标注读数已过期而不是继续显示旧百分比。可用 `TOKEI_KIMI_LIVE_QUOTA=0` 关闭
- Grok 实时额度默认关闭，可选择只读本地日志
- Grok Bot 本地活动直接读取会话快照，快照不含 Token、模型和成本，Tokei 不按文本量估算。官方用量查询默认关闭；用户明确授权后，Tokei 临时解密 Grok Bot 当前登录态，只查询 `sand` 客户端的官方 Token、模型、成本和额度。登录 Token 只在内存中使用
- 千问办公额度默认关闭；开启后仅调用官方桌面端的 `127.0.0.1` MCP，由已运行并登录的千问办公查询官方额度
- Tokei 不读取或解密千问办公的 `auth-v2.dat`、浏览器 Cookie 或 `.status.json` 账号资料；仅用 `.status.json` 文件元数据使切换账号后的额度缓存失效，也不会自动启动千问办公
- Cursor、Zed、Sub2API、z.ai 卡片默认关闭；开启后才查询额度。Sub2API 与 z.ai API Key 保存于 macOS Keychain，不写入 `config.json` 或额度缓存
- MiniMax Code 的 Token 统计只读本机运行时库与日志，不联网；额度查询默认关闭，只有在「设置 → Provider 额度」填入 Token Plan Key 后才调用 MiniMax 官方 remains 接口（Key 存 macOS Keychain）。Tokei 不读取、不复用 MiniMax Code 的登录态
- Cursor 只读取 Cursor.app 的本地登录态数据库；Zed 以禁止交互的方式读取现有 Keychain 登录态，不会弹出授权框
- Cursor 与 z.ai 的账号级统计在 Dashboard 中单独展示；Grok Bot 本地快照没有 Token 字段，因此官方模型用量直接并入“模型用量”，额度仅在 Grok Bot 主卡片展示
- 开启多设备同步后，Grok Bot 的官方 Token、模型、费用和额度汇总会进入同步快照；界面采用时间最新的一份账号数据，不会按设备重复相加
- Grok Bot 额度按实时状态过期；已采集的 Token、模型和费用按日期长期保留，后续成功查询只更新对应日期，不会因授权或网络暂时失效而清空
- Antigravity 额度通过已运行客户端的本地服务读取，支持 `ls_*.json` 和 2.34 版的 `hub_*.json`。额度轨迹按周额度池分别记录，容量按本机 Antigravity 会话用量估算。
- 这 5 个 Provider 的额度与账号标签只保存在本机缓存，不写入多设备 Git 同步快照
- macOS 额度卡片默认遮住账号中间的字符，邮箱保留域名。点击眼睛可查看完整账号，再点一次或关闭面板就会恢复打码。
- 其他联网操作包括检查/下载更新，以及手动更新模型价格表
- CodeBuddy 只读取本地 `~/.codebuddy/projects` 会话 JSONL；不读取 auth、local storage、trace、日志或会话正文，也不会发起账户额度请求

## 快速开始

1. 从 [GitHub Releases](https://github.com/lipf6/tokei/releases/latest) 下载最新 DMG
2. 打开 DMG，将 Tokei.app 拖入 Applications 文件夹
3. 首次打开如被 macOS 拦截，在终端运行：`sudo xattr -rd com.apple.quarantine /Applications/Tokei.app`
4. 打开 Tokei 即可

系统或显示器唤醒、显示器配置变化后，Tokei 会延迟重新注册菜单栏入口；面板正在使用时会等关闭后再处理。若菜单栏入口仍未出现，可从访达或 Spotlight 再次打开 Tokei，重新注册入口并打开面板，无需退出应用。

<details>
<summary>从源码构建</summary>

```bash
git clone https://github.com/lipf6/tokei.git
cd tokei/Tokei
TOKEI_LOCAL_BUILD=1 bash package.sh
open Tokei.app
```

本地验证包在设置中显示“本地验证版”，不检查线上更新，避免尚未发布的改动被发布包覆盖。
正式发布由 `release.sh` 使用 `TOKEI_LOCAL_BUILD=0` 打包，保留正常的更新功能。

`package.sh` 会优先使用本机可用的 Developer ID / Apple Development
证书，让 Keychain 中的 Provider 密钥在重复构建后仍可访问；没有证书时会回退到
ad-hoc 签名。可用 `TOKEI_CODESIGN_IDENTITY=- bash package.sh` 强制 ad-hoc，或用
`TOKEI_CODESIGN_IDENTITY="证书名称" bash package.sh` 指定签名身份。
这套自动探测只作用于本地源码构建；官方发布的 DMG 一律是 ad-hoc 签名。

</details>

## 多设备同步配置

Tokei 支持通过私有 Git 仓库在多台机器间同步用量数据。

**Mac 端：** 打开设置 → 多设备同步 → 开启，选择一个 Git 仓库目录。

**远程 Linux 服务器：**

```bash
git clone <你的私有仓库> ~/.tokei/sync
curl -fsSL https://raw.githubusercontent.com/lipf6/tokei/main/usage.30s.py -o ~/.tokei/usage.30s.py
echo '{"sync_dir":"~/.tokei/sync","device_id":"'$(hostname -s)'","auto_sync":true,"sync_interval":30}' > ~/.tokei/config.json
cat > ~/.tokei/tokei-sync.sh <<'SH'
#!/bin/bash
set -euo pipefail
exec 9>"$HOME/.tokei/sync.lock"
flock -n 9 || exit 0
cd "$HOME/.tokei/sync"
python3 "$HOME/.tokei/usage.30s.py" --json >/dev/null
device_file=$(find . -maxdepth 1 -type f -iname "$(hostname -s).json" -print -quit)
[ -n "$device_file" ] || device_file="./$(hostname -s).json"
for peer_file in ./*.json; do
  [ "$peer_file" = "$device_file" ] && continue
  git restore --staged --worktree -- "$peer_file" 2>/dev/null || true
done
git add -- "$device_file"
git diff --cached --quiet || git commit -qm "chore(sync): update $(hostname -s) usage"
for attempt in 1 2 3; do
  git fetch -q origin main
  if ! git rebase -q origin/main; then
    git rebase --abort 2>/dev/null || true
    exit 1
  fi
  git push -q origin HEAD:main && exit 0
  sleep "$attempt"
done
exit 1
SH
chmod +x ~/.tokei/tokei-sync.sh
# 每 30 分钟自动采集并同步，日志写入 ~/.tokei/sync.log
(crontab -l 2>/dev/null | grep -v 'tokei-sync.sh'; echo '*/30 * * * * ~/.tokei/tokei-sync.sh >> ~/.tokei/sync.log 2>&1') | crontab -
```

## 数据来源

核心 Token、成本和项目统计来自 **本地日志文件**。额度查询使用对应工具已有的本机登录态或 Keychain API Key；需联网的额度功能会在下表标明。

| 工具 | 日志路径 |
|------|----------|
| Claude Code | `~/.claude/projects/<proj>/<session>.jsonl` |
| Codex CLI | `~/.codex/sessions/YYYY/MM/DD/*.jsonl` |
| Skydive | `~/Library/Application Support/com.openai.sky.dive/Tasks/*/primary.sqlite3`。按会话时间戳合并重叠时段，历史统计保存在 `~/.tokei/skydive_history.json`，不参与设备同步。独立消耗为估算值。 |
| Gemini / Antigravity CLI | `~/.gemini/antigravity-cli/conversations/*.db`、`~/.gemini/gemini-cli/conversations/*.json`、`${T3CODE_HOME:-~/.t3}/userdata/providers/antigravity/*/antigravity-acp/conversations/*.db`、Orca 应用数据目录下的 `agy-sessions/*/conversations/*.db` |
| Cursor | `~/Library/Application Support/Cursor/User/globalStorage/state.vscdb` 登录态 + Cursor usage summary / usage-events API（卡片默认关闭） |
| Zed | `~/.config/zed/settings.json` + Zed Keychain 登录态 + Cloud API（卡片默认关闭） |
| Sub2API | macOS Keychain API Key + 自定义 Base URL 的 `/v1/usage`（卡片默认关闭） |
| z.ai / GLM | macOS Keychain API Key + Global/BigModel CN quota / model-usage API（卡片默认关闭） |
| Grok Build | `${GROK_HOME:-~/.grok}/logs/unified.jsonl`（含真实 token + billing 额度）+ `sessions/*/*/{summary,signals}.json`；可选实时账单接口（设置里默认关闭） |
| Grok Bot | `~/Library/Application Support/Grok Bot/sand-client-persistence/*.blob`（本地活动）；可选 Sand 官方 usage-events / 额度接口（首次需授权 Grok Bot 钥匙串，设置里默认关闭） |
| Hermes | `~/.hermes/state.db` + `~/.hermes/profiles/*/state.db` |
| OpenClaw | `~/.openclaw/state/openclaw.sqlite` 动态发现 agent SQLite；兼容旧版 `agents/*/sessions/*.jsonl` |
| Pi Coding Agent CLI | `~/.pi/agent/sessions/<project>/*.jsonl` |
| Prime Agent | `~/.prime/agent/sessions/*.jsonl` + `session-artifacts/**/**/*.jsonl` |
| WorkBuddy | `~/.workbuddy/projects/<project>/*.jsonl` |
| WorkBuddy Intl. | `~/.workbuddy-ai/projects/<project>/*.jsonl` |
| CodeBuddy Code | `~/.codebuddy/projects/**/*.jsonl`（含 `subagents`） |
| DeepSeek Harness | `~/.dsh/sessions/**/session.jsonl.zstd`（App 内置 zstd 解压） |
| OpenCode | `~/.local/share/opencode/opencode.db`，旧版回退 `storage/message/` |
| Qwen Code | `~/.qwen/usage/token-usage-*.jsonl` + `~/.qwen/usage_record.jsonl` |
| 千问办公（QwenWork） | `~/.qwenworkcn/mcp-adaptor.config` + `.status.json` 文件元数据 + 官方桌面端 `127.0.0.1` MCP（默认关闭；需客户端运行且已登录） |
| Qoder | `~/.qodo-ai/sessions/*.jsonl` |
| QoderWork | `~/Library/Application Support/Qoder/SharedClientCache/cache/db/local.db` |
| Kimi Code | `${KIMI_CODE_HOME:-~/.kimi-code}/sessions/*/*/agents/*/wire.jsonl`；兼容旧版 `${KIMI_SHARE_DIR:-~/.kimi}/sessions/*/*/wire.jsonl`；额度读取 `credentials/kimi-code.json` 并查询官方 `/usages` |
| Muse 桌面版 | 在「设置 → 显示卡片」打开 Muse。首次使用在 Muse 主聊天发送一次 `/usage on`，已开启可跳过。Tokei 从本机缓存自动统计 Token 和速度，历史保存在 `~/.tokei/muse_history.sqlite3`。无需辅助功能权限，关闭卡片即停止采集。 |
| Muse Code | `${TOKEI_MUSE_DIR:-~/.local/share/muse}/sessions/*/*/*/session.jsonl` |
| Command Code | `${TOKEI_CMDCODE_DIR:-~/.commandcode}/projects/*/*.jsonl` |
| Qoder Desktop | `~/Library/Application Support/Qoder/SharedClientCache/cache/db/local.db` |
| QoderWork | `~/Library/Application Support/QoderWork/data/agents.db` |
| Qoder CLI | `~/.qoder/projects/**/*.jsonl` |
| Qoder CN | `~/.qoder-cn/projects/**/*.jsonl`（可用 `TOKEI_QODERCLI_CN_DIR` 覆盖） |
| ZCode | `~/.zcode/cli/db/db.sqlite` |
| MiMoCode | `~/Library/Application Support/mimocode/mimocode*.db` 或 `~/.local/share/mimocode/mimocode*.db` |
| DevEco Code | `~/.local/share/deveco/deveco*.db`（Windows：`%LOCALAPPDATA%\deveco`；可用 `TOKEI_DEVECO_DATA_DIR` 或 `DEVECO_STORAGE_ROOT` 覆盖） |
| Devin | Token：`~/.local/share/devin/cli/sessions.db`；额度：`~/Library/Application Support/{Devin,Windsurf}/User/globalStorage/state.vscdb`（桌面端启动时写入的套餐缓存，落款取自 `logs/` 目录名） |
| MiniMax Code | Token：`~/.minimax/v2/sqlite/runtime-state.sqlite`（`local_runtime_token_usage`）；模型：同级 `observability/logs/runtime-*.log`；额度：macOS Keychain Token Plan Key + 官方 `coding_plan/remains` 接口（填 Key 后才查询） |

### Gemini 多账户

运行多个已登录的 Antigravity 实例后，Gemini 卡片会显示每个可识别账户的额度和更新时间。同一账户的多个窗口共用一行。暂时离线的账户最多保留一小时的上次成功读数。多个账户同时显示期间，只有账户各自的额度可以直接比较，共用的周期曲线暂停记录。

如果不同 Gemini CLI 账户各有独立的日志目录，可在已有的 `~/.tokei/config.json` 中加入 `gemini_usage_profiles`。键是你想在卡片上看到的本机名称，值是该账户实际使用的日志目录。下例中的路径需要换成自己的路径。

```json
{
  "gemini_usage_profiles": {
    "工作": "~/profiles/work/.gemini/tmp",
    "个人": "~/profiles/personal/.gemini/tmp"
  }
}
```

每次刷新会按所选时段统计目录内的 Token。多个账户共用的会话、未绑定目录及仅存于历史账本的用量归入“未归属”。账户名称和分项用量仅保存在本机。


## 对比 CodexBar

| 功能 | Tokei | [CodexBar](https://github.com/steipete/CodexBar) |
|------|:-----:|:---------:|
| 支持工具 | 20+ | 40+ |
| Token 级用量分析 | ✅ | — |
| 成本估算（317 模型） | ✅ | 部分 |
| 数据面板（图表 + 热力图） | ✅ | — |
| 多时间维度 | 6 个 | — |
| 项目级追踪 | ✅ | — |
| 多设备同步 | ✅ | — |
| 年度回顾 | ✅ | — |
| 防休眠 / 久坐提醒 | ✅ | — |
| 需要联网 | 仅额度查询、更新等功能 | 是 |
| 需要登录 | 核心统计否；外部额度卡复用已有登录态/API Key | 是 |
| 数据来源 | 本地日志为主；可选额度 API | 远程 API |

> CodexBar 在提供商覆盖和配额可见性上表现出色。Tokei 更深入——核心 Token 分析、成本趋势、项目维度拆分与跨设备同步仍以本地日志为主；外部额度卡按需复用现有登录态。
> Cursor、Zed、Sub2API、z.ai 与 Antigravity 额度协议的实现参考了 CodexBar 对应 provider，并按 Tokei 的本地优先、显式开关和统一缓存模型重新实现。

## 更新日志

### Unreleased

### v1.0.64

- 合入上游 `v1.0.61`～`v1.0.63` 更新：
  - 新增 Codex Service Tier（服务档位）细拆、逐请求按档位与上下文长度计费、跨设备同步及 macOS 交互式费率卡。
  - 新增 macOS 本地 Muse 与 Skydive 卡片，以及 DevEco Code 只读用量统计与费用区分。
  - 大幅优化原生仪表盘、图表、项目浏览与额度历史缓存性能；支持 Antigravity 并发多账号采集、流式预览与按账号隔离周时间线；修复 macOS 设置页登录项初始化重入问题。
  - 增强 OpenAI 定价表分档（Standard / Fast / Ultrafast）解析与区间统计异常值校验。
- 保留 fork 专属能力与口径：继续支持 Kimi 官方 OAuth 额度与历史、喜鹊路由模型归集（与 Codex Service Tier 槽位解耦共存）、Antigravity 本机多账号恢复监控与 `agy` CLI daemon 凭据发现、Claude 本地只读缓存与 `showClaude` 控制以及首字后纯生成测速口径。

### v1.0.63

- 修复仅运行 Antigravity CLI（`agy`）未打开桌面端时额度持续停留在旧缓存、5h 窗口过期后菜单栏显示 `—` 的问题：支持扫描 `~/.gemini/antigravity-cli/daemon/cli_*.json` 并按存活 CLI 进程与监听端口校验后在内存中绑定 CSRF 凭据。

### v1.0.62

- 修复 OpenAI 官方定价页移除页面级 `Short context: ≤272K input tokens` 说明后自动核价报错失败的问题：回退从 Standard 节内行标签（如 `(<272K context length)`）读取统一的长上下文阈值，并在标签冲突时安全拒绝更新。
- 移除 macOS 菜单栏状态按钮的 `toolTip` 赋值，避免后台刷新后悬停提示窗滞留桌面遮挡其他应用（保留 `setAccessibilityLabel` 读屏摘要）。

### v1.0.61

- 修复 Tokei 从 `agy` 会话拉起后继承过期 `ANTIGRAVITY_CSRF_TOKEN` / `ANTIGRAVITY_LS_ADDRESS` 环境变量，导致短路 Antigravity 凭据发现、清空存活 `agy` 缓存并使菜单栏额度持续显示过期变灰的问题。
- 优化多进程 Antigravity 额度探测：优先请求已带有效凭据的进程，且不再因前置进程命中过期缓存而提前中断对其他存活进程的实时查询。

### v1.0.60

- 修复 OpenAI 官方定价表解析在遇到 Fast / Ultrafast 档位时覆盖 Standard 单价的问题，并拒绝同节重复报价；同时统一多设备同步下的版本化 GPT 模型 ID，避免不同价格目录导致同一模型拆行。
- 修复 Antigravity 流式输出速度（tok/s）漏算思考 token 的问题，使分子与含思考时长的流式耗时一致；补充发现通过 Orca 使用 Antigravity 产生的本地会话。
- 修复 macOS 启动自动核价时绕过 `auto_pricing_enabled` / `TOKEI_AUTO_PRICING` 关闭开关的问题。
- 新增 macOS 自定义起止日期查询（含首尾两天）：在主页时间栏和数据面板顶部点击日历入口，按本机日账本查看工具用量、成本、每日趋势与模型排行。
- 新增 macOS 额度轨迹交互导航：支持在 7 天快照范围内双指按指针位置缩放、横滑/拖拽平移、按钮微调以及双击恢复最近 24 小时。

### v1.0.59

- 修复仅运行 Antigravity CLI（`agy`）时 Tokei 无法获取额度的问题：仅检查已识别 `agy` 进程自身直接子进程环境以发现 CSRF 凭据，并按监听端口归属隔离多个 `agy` 实例，避免串用导致 `401`。
- Antigravity 进程运行中若短暂拉取失败或尚未拿到凭据，自动回退展示最近一次本机缓存快照（标记过期并隐藏「当前」徽章），菜单栏不再整项消失。
- 采集脚本新增 `--record-antigravity-credentials` 入口，支持由 `agy` hook 主动写入本机凭据缓存。

### v1.0.58

- 合入上游 v1.0.48 ～ v1.0.60 的 macOS 与采集器更新：新增 OpenCode Go／Go Plus 额度与测速、豆包工作会话统计与额度连接、T3 Code Antigravity 采集与新版 Hub 发现、Antigravity 新模型定价（Gemini 4 Argon／Carbon／Hydrogen／Neon）及菜单栏额度选项。
- 合入 Claude Code 辅助模型补采与续接去重、Codex 历史账本保留、Grok Build 逐轮测速、菜单栏额度／Token 用量切换、额度轨迹缓存读数标注与「用满额度约」，以及 macOS 滚动性能与弹窗点击收起优化。
- 保留 fork 既有能力与策略：不引入 Claude CLI 额度桥接（保持只读本地缓存），保留 Kimi OAuth／用量、喜鹊路由归集、Antigravity 多账号本机恢复监控、Codex 重置卡 1 小时刷新与 DeepSeek Harness 内嵌流测速；Windows 端保持 fork 现状。

### v1.0.57

- Antigravity 支持多账号本机快照与到点恢复提醒：切号后在「其他账号（本机快照）」展示订阅类型、打码邮箱与恢复状态，按已恢复、5h 冷却倒计时、周耗尽自动排序并默认限高 2 行，支持按需展开详情或移除，不保存 OAuth token、不进入多设备同步。
- 设置中新增「Antigravity 额度恢复通知」（默认开启），已切走的其他账号到达重置时间时弹出右上角提醒并持久化去重；切号或手动刷新时即时穿透缓存同步当前账号。

### v1.0.56

- Codex 重置卡查询失败后每小时重试。升级后，旧版留下的 6 小时等待会自动缩短。展开卡片可查看上次成功更新的时间。

### v1.0.55

- Codex 重置卡每小时自动更新数量和到期明细。升级后自动缩短旧缓存的等待时间。

### v1.0.54

- Codex 经喜鹊路由的请求可按实际作答模型查看用量、估算费用和输出速度。Token 数来自 Codex 会话，喜鹊日志晚到后会自动补正模型归属。无法匹配的请求显示“路由模型未识别”。

### v1.0.53

- DeepSeek Harness 卡片和模型明细支持从回复内嵌的流记录计算平均输出速度和首字延迟中位数。升级后会自动补算本机仍保留日志的会话。

### v1.0.52

- 恢复 Antigravity 2.34 的额度读取。macOS 可按 Gemini、Claude/GPT 和独立 Argon 周额度池查看用量、历史轨迹与基于本机会话的容量估算。
- 移除 agy 从无关进程查找额度凭据的旧兜底。依赖该方式的旧版 CLI 可能无法显示额度。
- macOS 额度卡片默认遮住账号中间的字符，点击可查看完整账号，关闭面板后恢复打码。
- 修正 Antigravity Orchestrator 和 Worker 的模型计价，并在模型明细中单列推理用量。
- Claude Code 补计会话结算中的辅助模型用量，与已记录的消息及子代理用量去重；更新搜索、长提示和 Fable 5.2 Fast 模式计费。
- 修复部分使用 SQLite WAL 的工具退出后，历史用量卡片消失的问题。

### v1.0.51

- 修复所有 Agent 的平均输出速度统计，统一使用首字后的生成耗时。缺少可靠计时的请求仍计入用量。

### v1.0.50

- feat: 吸收上游截至 v1.0.51 的 macOS 与采集器更新，支持 Codex 压缩历史日志和 OpenClaw 压缩事件，补齐 GitHub Copilot 本地输出及费用同步
- feat: 模型价格后台自动核对，保留自定义价格；额度卡增加本周期估算费用与月额度展示
- fix: Grok Bot 后台读取不再触发授权弹窗，升级保留已有助手与授权；登录项命令避免管道阻塞
- fix: 优化菜单栏弹窗锚点、单工具布局和样式预览，保留唤醒后菜单栏恢复、30/60 秒刷新、Claude 本地缓存与 Kimi OAuth 自动续期

### v1.0.49

- feat: 合入上游 v1.0.47 的 macOS 部分，用量卡片默认按当前时间范围的 Token 总量从高到低排列
- fix: 修复面板刷新后重复显示平均输出速度、TTFT 等指标；速度指标按「含等待」口径标注
- fix: TTFT 中位数跨直方图桶偏向较小值、Pi 速率改用日志记录的请求耗时与首字计时
- fix: 账本写入关闭节流时不再受未来文件时间影响；Grok 日志内容校验避免原地改写后缓存不刷新
- chore: Kimi 官方额度仍走 fork 的 OAuth 自动续期通道，Claude 额度保持只读本地缓存；本版不含 Windows 端改动

### v1.0.48

- feat: 合并上游 v1.0.46，卡片新增平均输出速度与 TTFT（首字延迟）中位数，修复启动即崩溃、采集器写盘从十几 MB 降到 1 MB 以内
- feat: 多设备同步可采用其他设备的 Claude 额度；Codex 重置卡按本地时区显示并带倒计时；模型归因按真正作答的模型合并
- chore: Claude 保持只读本地缓存口径，刷新间隔维持 30/60 秒

### v1.0.47

- feat: Claude 额度只读 Claude Desktop 本地缓存，移除 Claude Code CLI 额度查询接口与设置开关，不再向 Anthropic 发起请求
- perf: 面板自动刷新放宽为打开 30 秒、关闭 60 秒，保留按上次耗时退避

### v1.0.46

- fix: 系统或显示器唤醒、显示器配置变化后重新注册菜单栏入口，连续通知合并处理
- fix: 重新打开 Tokei 时恢复菜单栏入口，并等待窗口锚点就绪后打开面板
- fix: 面板正在使用时延后重建，保留当前操作；常规刷新仅在宽度变化时调整菜单栏占位
- test: 增加菜单栏重建、通知合并、弹窗锚点保护和恢复任务取消的回归验证

### v1.0.45

- perf: Dashboard 隐藏时不再每 30 秒空跑 python 进程；额度历史落盘改防抖 + 后台写
- perf: Grok 账单日志按签名缓存；Claude 日志无变化时跳过重聚合；scan_cache 每轮只写一次
- fix: scan_cache/账本写失败记入诊断错误；pricing.json 损坏时恢复上次有效定价，不再按内置价错误重算
- docs: 安装入口改指 lipf6/tokei；release.sh 打包前跑测试门禁

### v1.0.44

- feat: 「显示卡片」关掉 Claude 后，周额度 tab/卡片、额度轨迹、最近额度变化与菜单栏 Claude 额度来源一并隐藏，历史数据照常记录
- feat: 合并上游 v1.0.40，完善 Qoder 用量统计与模型定价

### v1.0.43

- feat: 合并上游 v1.0.39，模型定价刷新至 456 个模型（claude-fable-5.1 / sonnet-5 / gpt-5.6 系列 / qwen3.8-max / grok-4.6 等）
- feat: DeepSeek 官方直连 2026-08-16 起按工作日峰谷时段计价，新旧价按调用时间自动切换
- fix: Grok 4.6 提示达到 200K 后整请求按双倍价格计费
- fix: 模型价格表变化后按定价指纹自动重算成本缓存，不再沿用旧价
- chore: Codex 重置卡自动查询间隔从 24 小时缩短为 6 小时，最近一张卡到期后立即更新

### v1.0.42

- feat: 新增 Grok Bot 本地活动与授权后的官方 Token、模型、成本和额度统计
- feat: 新增 WorkBuddy Intl. 本地用量、成本、模型及项目统计
- feat: Claude Code 新增 CLI 额度采集，并完善额度历史记录
- fix: 修复 Grok Bot 模型用量未进入仪表盘、额度过期或授权回退后丢失的问题，并持久化模型历史
- fix: Codex 重置卡改用官方 App Server 读取，以 `availableCount` 为准，正确展示多张卡及到期时间

### v1.0.37

- feat(provider): 新增 Cursor、Zed、Sub2API、z.ai / GLM 额度卡
- feat(provider-usage): Cursor 与 z.ai 新增账号 Token、按模型统计及 Dashboard 独立账号模型区
- fix(antigravity): 兼容新版会话库把生成时间迁移到 `steps.metadata` 后的 Token 解析
- feat(antigravity): 在现有 Gemini / Antigravity 卡片中读取本机 language server 额度
- feat: 带回 Kimi Code 官方额度查询，支持周额度、5 小时额度、Extra Usage 与 OAuth 自动续期
- fix: 修复无用量周期 Kimi Code 卡片额度提示异常
- privacy: 外部 Provider 默认关闭，API Key 存入 macOS Keychain，账号额度不进入 Git 同步快照
- feat(sync): 多设备同步时采用其他设备的 Claude 额度（本机读不到时用 peer 的，两边都有取更新的一份，按当前时间重算过期标记）

### v1.0.19

- feat: Codex 卡片显示可用重置卡数量、最近到期时间及完整北京时间列表
- feat: Grok Build 显示周额度、重置时间和分产品用量，菜单栏可选择 Grok 作为额度来源
- feat: 新增最近 7 天额度历史轨迹，每分钟记录一次本地快照
- fix: 补齐 Hermes 0.19 迁移后的历史与辅助用量
- fix: Codex 额度活动基线跨扫描间隙保持稳定，事件缓存拆分后刷新性能更平稳
- privacy: 重置卡仅缓存数量和到期时间；按天或最近一张到期后更新，未登录及接口失败静默降级

#### 社区贡献

- [**CherryLover**](https://github.com/CherryLover)：贡献 [Grok 周额度、重置时间与菜单栏额度来源 #34](https://github.com/cclank/tokei/pull/34)
- [**刘巍峰**](https://github.com/liuweifeng)：修复 [Hermes 0.19 历史与辅助用量 #36](https://github.com/cclank/tokei/pull/36)
- [**AMortalsOdyssey**](https://github.com/AMortalsOdyssey)：贡献 [额度历史轨迹 #37](https://github.com/cclank/tokei/pull/37)

### v1.0.16
- chore: 自动检查更新频率从 24 小时缩短为 6 小时

### v1.0.15

本版本吸收了 **12 个社区 PR** 的贡献，并完成了一轮安全、同步与性能加固。

- feat: 新增 Qwen Code、ZCode、MiMoCode、Oh My Pi 和 Grok Build 真实 Token 数据采集
- feat: Codex 支持按真实模型统计，兼容新版 Gemini CLI、OpenCode SQLite、OpenClaw 任务数据库和 Windows 日志路径
- fix: 修正 Codex 分叉会话重复累计、Claude Code 用量少算和 OpenClaw 任务状态识别异常
- fix: 自动同步调整为每 30 分钟，增强多设备同时提交时的 Git 同步可靠性
- security: 更新包增加域名白名单、SHA-256 校验、随机临时目录和安装失败回滚
- perf: 优化刷新缓存、SQLite 数据读取、数据面板预热及菜单栏紧凑布局

#### 社区贡献

- [**易良**](https://github.com/yiliang114)：贡献 [Qwen Code 支持 #25](https://github.com/cclank/tokei/pull/25)
- [**Orime**](https://github.com/orime)：修复 [Codex 分叉会话重复统计 #24](https://github.com/cclank/tokei/pull/24)
- [**Vuri**](https://github.com/vurihuang)：补充 [Oh My Pi 数据采集 #21](https://github.com/cclank/tokei/pull/21)
- [**刘巍峰**](https://github.com/liuweifeng)：贡献 [Codex 模型明细及 ZCode、MiMoCode #17](https://github.com/cclank/tokei/pull/17)、[Claude Code 去重修复 #18](https://github.com/cclank/tokei/pull/18)、[OpenCode SQLite 支持 #20](https://github.com/cclank/tokei/pull/20)、[多设备同步可靠性优化 #28](https://github.com/cclank/tokei/pull/28)、[Grok Build 真实 Token 采集 #29](https://github.com/cclank/tokei/pull/29)、[设置页与菜单栏布局优化 #30](https://github.com/cclank/tokei/pull/30)、[OpenClaw 统计及面板修复 #31](https://github.com/cclank/tokei/pull/31)
- [**yanglinzhen**](https://github.com/yanglinzhen1022)：修复 [新版 Gemini CLI 统计 #14](https://github.com/cclank/tokei/pull/14)
- [**阿**](https://github.com/proffitteoy)：贡献 [Windows 日志路径发现 #11](https://github.com/cclank/tokei/pull/11)

### v1.0.13
- feat: WorkBuddy 本地 JSONL 用量采集（Token、缓存、模型、成本、项目）
- feat: WorkBuddy 数据接入卡片、Dashboard、回顾、项目足迹和多设备同步
- feat: 各工具 token 按小时追踪（hours/day_hours），扩展作息分析维度
- feat: 菜单栏新增 6 种可即时切换并持久保存的图标样式（含自绘星轨）
- feat: 菜单栏新增双额度、单额度和仅图标模式，兼顾信息量与占用宽度
- feat: 自绘 Tokei 菜单栏标记和额度刻度环，移除重复时钟与通用符号
- fix: WorkBuddy 推理 Token 保持包含在输出中，避免总量重复累计
- fix: 恢复合并中误删的 _recalc_costs（本地价格表重算，防 GLM 等价格回退）

### v1.0.12
- feat: 开机自启动（设置页「登录时启动」开关）
- fix: Codex token 快照去重，避免重复累计
- fix: 同步配置只更新同步字段，保留 qoder_ide_enabled 等其他配置
- fix: 启动时落盘 Qoder IDE 开关状态

### v1.0.11
- fix: Codex 跨 rollout 去重，避免子代理和分叉任务重复累计父任务 Token

### v1.0.10
- fix: Codex 实时配额抓取（plan / 周配额 / 重置时间）
- fix: Codex 按时长检测配额窗口，跳过重复 token 快照
- fix: 多设备同步稳定性

### v1.0.9
- fix: 多设备同步按日期边界对齐，修正跨设备采集时差导致的 range 串台

### v1.0.8
- feat: 点击模型行展开详情（输入/输出/缓存读写/命中率/单价）
- feat: 回顾新增「Loop Engineering !!」「Loop滴神」成就（连续 24/7 活跃）
- fix: GLM 5.2 价格映射修复（不再按 Opus 价计算）
- fix: 同步数据成本自动修正（本地价格表重算对端模型成本）

### v1.0.7
- feat: Qoder 拆分为 CLI 和 IDE 两张独立卡片
- feat: Qoder IDE 数据采集（支持 VS Code / JetBrains 插件用量）
- fix: Qoder 分拆后数据模型和同步适配

### v1.0.6
- perf: 脚本性能优化 10 倍（6.5s→0.6s），CPU 占用从 ~22% 降至 ~1%
- fix: 首次加载失败自动重试 3 次，不再直接显示错误
- fix: Python 路径探测，解决 GUI 应用 PATH 缺失问题

### v1.0.5
- fix: 彻底消除外部 zstd 二进制依赖，根治 Gatekeeper 拦截问题
- fix: Swift 内置 CZstd 解压修复（帧边界精确定位）
- feat: 设置关闭工具卡片后菜单栏同步隐藏对应额度
- feat: 设置页手动检查更新按钮
- fix: 移除过时的 zstd 安装提示

### v1.0.4
- feat: 回顾支持时间周期筛选（今日/本周/本月/今年/全部），模型用量联动
- feat: 新增「永动机」成就（24h 全时段活跃）
- fix: 成就命名优化（俱乐部→先生）
- fix: Claude 额度条缺失时显示 zstd 安装提示

### v1.0.3
- feat: 主页顶部动态升级按钮，有新版本自动显示，一键升级
- feat: 24 小时自动检查更新
- feat: 品牌升级「時計」→「知度」(Token + Insight = Tokei)
- fix: Claude Desktop 配额条不显示（zstd 路径发现 + 二进制打包）
- fix: 下载超时保护（5 分钟）+ 失败自动恢复

### v1.0.2
- feat: 久坐提醒语音播报
- feat: 按模型显示 token 总量 + 缓存命中率
- feat: Hermes 多 profile 支持（`~/.hermes/profiles/*/state.db`）
- feat: 设置页 GitHub 链接按钮
- fix: 菜单栏无配额时兜底显示今日总 token 或品牌图标
- fix: 3 处文件句柄泄漏（Claude/Gemini/Pi 扫描）
- fix: Hermes「上周」数据缺失
- fix: OpenCode 成本纳入每日汇总

### v1.0.1
- fix: Claude Code 按 message ID 去重，修复重复计数问题
- fix: Claude Code 扫描 subagent/workflow 日志（之前遗漏）
- fix: Codex 额度过期后自动归零，解决刷新不及时问题
- feat: 设置页增加「检查更新」按钮 + "已是最新"反馈
- fix: 应用内自动更新支持

## Star History

<p align="center">
  <a href="https://star-history.com/#cclank/tokei&Date">
    <img src="https://api.star-history.com/svg?repos=cclank/tokei&type=Date" width="600" alt="Star History Chart">
  </a>
</p>

---

<a id="english"></a>

## English

Tokei is a **macOS menu bar app** that tracks usage, cost, and quotas across **20+ AI coding tools** in real-time. Usage analytics are local-first; optional quota cards reuse an existing local sign-in or an API key explicitly stored in macOS Keychain.

**Features:** Real-time monitoring (30s refresh, seven menu bar styles, three density modes) · Cost estimation (317 models, OpenRouter pricing) · Dashboard (daily chart, weekly heatmap) · Time ranges (today/week/month/year) · Project-level tracking · Multi-device sync (Git-based, Mac + Linux) · Annual Wrapped · Keep awake · Sit reminder · Privacy-first (local usage logs, explicit quota controls) · [Compare with CodexBar](https://tokei.lanshuagent.com#compare)

**Supported tools:** Claude Code, Codex CLI, Skydive (macOS), Gemini CLI / Antigravity, Cursor, Zed, Sub2API, z.ai / GLM, Grok Build, Grok Bot, Doubao Work (cached Agent conversations and optional account quota), Qoder Desktop, QoderWork, Qoder CLI, Qoder CN, Hermes, ZCode, MiMoCode, DevEco Code, OpenClaw, Pi Coding Agent CLI, Prime Agent, WorkBuddy, WorkBuddy Intl., CodeBuddy Code, DeepSeek Harness, OpenCode, Qwen Code, Kimi Code, Muse desktop (macOS, opt-in via `/usage on`), Muse Code, Command Code, QwenWork, Devin, MiniMax Code

For full documentation, visit [tokei.lanshuagent.com](https://tokei.lanshuagent.com).

## License

MIT
