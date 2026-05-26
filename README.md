# Paid Creative Analysis Agent Skills

一组用于小红书 / 聚光 / 客资投放素材分析的 `SKILL.md` agent skills。

这套 skills 的核心目标是：先用投放数据定位漏斗掉点，再把素材问题拆到正确层级，避免把点击率、进线、开口、留资混在一起分析。

## Skills

| Skill | Purpose |
|---|---|
| `ad-creative-analysis-agent` | 总控型投放素材分析 agent。先分析投放数据漏斗，再路由到专项 skill。 |
| `ad-cover-title-audit` | 分析封面与标题，判断点击率、用户关联、产品识别和激发态。 |
| `ad-body-copy-audit` | 分析正文，判断进线、开口、留资能力。 |
| `ad-supporting-images-audit` | 分析非封面图片，判断信任证据链和咨询前决策辅助。 |

## Core Attribution Model

```text
封面 + 标题 -> 点击率 / 初始意向率 / 激发态
正文 -> 进线率 / 开口率 / 留资率
非封面图片 -> 信任证据链 / 决策辅助 / 咨询阻力降低
私信承接 -> 留资质量 / 成交可能
```

## Compatible Agents

These skills use the common directory format:

```text
<skill-name>/
├── SKILL.md
└── agents/
    └── openai.yaml
```

They can be installed into SKILL.md-compatible agent runtimes, including:

- Codex: `~/.codex/skills`
- Claude Code: `~/.claude/skills`
- OpenClaw: `~/.openclaw/skills`
- WorkBuddy: `~/.workbuddy/skills`
- Trae: `~/.trae/skills`
- Generic agents: `~/.agents/skills`

If your runtime uses another skills directory, copy the skill folders into that directory.

## Install

### Install All Skills

```bash
git clone https://github.com/Coreycore123/paid-creative-analysis-agent-skills.git
cd paid-creative-analysis-agent-skills
./install.sh codex
```

Available targets:

```bash
./install.sh codex
./install.sh claude
./install.sh openclaw
./install.sh workbuddy
./install.sh trae
./install.sh agents
```

### Manual Install

Codex:

```bash
git clone https://github.com/Coreycore123/paid-creative-analysis-agent-skills.git
mkdir -p ~/.codex/skills
cp -R paid-creative-analysis-agent-skills/ad-creative-analysis-agent ~/.codex/skills/
cp -R paid-creative-analysis-agent-skills/ad-cover-title-audit ~/.codex/skills/
cp -R paid-creative-analysis-agent-skills/ad-body-copy-audit ~/.codex/skills/
cp -R paid-creative-analysis-agent-skills/ad-supporting-images-audit ~/.codex/skills/
```

Claude Code:

```bash
git clone https://github.com/Coreycore123/paid-creative-analysis-agent-skills.git
mkdir -p ~/.claude/skills
cp -R paid-creative-analysis-agent-skills/ad-creative-analysis-agent ~/.claude/skills/
cp -R paid-creative-analysis-agent-skills/ad-cover-title-audit ~/.claude/skills/
cp -R paid-creative-analysis-agent-skills/ad-body-copy-audit ~/.claude/skills/
cp -R paid-creative-analysis-agent-skills/ad-supporting-images-audit ~/.claude/skills/
```

OpenClaw:

```bash
git clone https://github.com/Coreycore123/paid-creative-analysis-agent-skills.git
mkdir -p ~/.openclaw/skills
cp -R paid-creative-analysis-agent-skills/ad-creative-analysis-agent ~/.openclaw/skills/
cp -R paid-creative-analysis-agent-skills/ad-cover-title-audit ~/.openclaw/skills/
cp -R paid-creative-analysis-agent-skills/ad-body-copy-audit ~/.openclaw/skills/
cp -R paid-creative-analysis-agent-skills/ad-supporting-images-audit ~/.openclaw/skills/
```

WorkBuddy:

```bash
git clone https://github.com/Coreycore123/paid-creative-analysis-agent-skills.git
mkdir -p ~/.workbuddy/skills
cp -R paid-creative-analysis-agent-skills/ad-creative-analysis-agent ~/.workbuddy/skills/
cp -R paid-creative-analysis-agent-skills/ad-cover-title-audit ~/.workbuddy/skills/
cp -R paid-creative-analysis-agent-skills/ad-body-copy-audit ~/.workbuddy/skills/
cp -R paid-creative-analysis-agent-skills/ad-supporting-images-audit ~/.workbuddy/skills/
```

Trae:

```bash
git clone https://github.com/Coreycore123/paid-creative-analysis-agent-skills.git
mkdir -p ~/.trae/skills
cp -R paid-creative-analysis-agent-skills/ad-creative-analysis-agent ~/.trae/skills/
cp -R paid-creative-analysis-agent-skills/ad-cover-title-audit ~/.trae/skills/
cp -R paid-creative-analysis-agent-skills/ad-body-copy-audit ~/.trae/skills/
cp -R paid-creative-analysis-agent-skills/ad-supporting-images-audit ~/.trae/skills/
```

## Usage

Full paid creative diagnosis:

```text
Use $ad-creative-analysis-agent to analyze this campaign data and optimize the note creatives.
```

Only inspect cover and title:

```text
Use $ad-cover-title-audit to review this cover and title.
```

Only inspect body copy:

```text
Use $ad-body-copy-audit to evaluate whether this note body can drive inquiry, opening, and lead submission.
```

Only inspect non-cover images:

```text
Use $ad-supporting-images-audit to evaluate whether this image set builds trust and supports inquiry.
```

## Data Workflow

The full agent follows this SOP:

```text
User provides campaign data
-> calculate funnel metrics
-> locate the drop-off
-> request complete note information
-> compare with industry high-opening benchmarks when available
-> route to specialist skills
-> output diagnosis and optimization plan
-> record optimization hypotheses and update decisions when feedback arrives
```

## Industry Benchmark Support

The agent can adapt to different industries if users provide high-performing notes from that industry, especially 14-day high read-to-opening examples:

```text
cover
non-cover images
title
body copy
read / click / inquiry / opening / form metrics if available
```

The agent uses these as benchmarks to extract structural patterns, not to copy wording.

## License

MIT License

