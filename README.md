# 🎯 Context Optimizer for Claude Code

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill-blue)](https://docs.anthropic.com/claude-code)

**Diagnose and optimize your Claude Code CLI context window usage.**

## ⚡ One-Line Install

```bash
curl -fsSL https://raw.githubusercontent.com/reallygood83/context-optimizer/main/install.sh | bash
```

Then restart Claude Code and run: `context-optimizer:`

---

[English](#english) | [한국어](#한국어)

---

## English

### 🚀 What is this?

Context Optimizer is a Claude Code skill that helps you:
- **Diagnose** your current context window usage
- **Identify** unused, redundant, or heavy MCP servers
- **Optimize** by removing or project-separating unnecessary items
- **Visualize** before/after comparison with fun metaphors!

### 📊 The Problem

Claude Code loads all MCP tools, custom agents, and skills into the context window at session start. With many tools, this can consume 30-50% of your available context, leaving less room for actual work.

```
Before optimization:
████████████████░░░░░░░░░░░░░░  76k/200k (38%)

After optimization:
████████░░░░░░░░░░░░░░░░░░░░░░  45k/200k (22.5%)
         ▲
         └── +31k tokens freed up!
```

### 📦 Installation

1. **Download the skill file:**
```bash
curl -o ~/.claude/commands/context-optimizer.md \
  https://raw.githubusercontent.com/reallygood83/context-optimizer/main/context-optimizer.md
```

2. **Or manually copy:**
   - Download `context-optimizer.md` from this repository
   - Place it in `~/.claude/commands/`

3. **Restart Claude Code** to load the new skill

### 🎮 Usage

```bash
# Basic usage (diagnose first, then choose optimization level)
context-optimizer:

# Start directly with Moderate optimization
context-optimizer: moderate

# Start directly with Extreme optimization  
context-optimizer: extreme

# Diagnose only (no changes)
context-optimizer: diagnose
```

### ⚡ Optimization Levels

| Level | Description | Expected Savings |
|-------|-------------|------------------|
| 🟨 **Moderate** | Remove only clearly unnecessary items (unused, redundant, empty configs) | 5-15k tokens |
| 🟥 **Extreme** | Keep only essentials, aggressively use project separation | 20-40k tokens |

### 🔍 What Gets Analyzed?

- **MCP Servers**: Notion, Playwright, Puppeteer, filesystem, etc.
- **Custom Agents**: `~/.claude/agents/*.md`
- **Skills/Commands**: `~/.claude/commands/*.md`
- **Memory Files**: `CLAUDE.md` files

### 🛡️ Safety Features

- ✅ Backup recommendation before any changes
- ✅ User confirmation for each deletion
- ✅ Core MCP protection (filesystem, memory)
- ✅ Recovery instructions provided

### 📸 Example Output

```
╔══════════════════════════════════════════════════════════════╗
║  🎉 OPTIMIZATION COMPLETE!                                   ║
╠══════════════════════════════════════════════════════════════╣
║  Before: ████████████████░░░░░░░░░░░░░░  76k/200k (38.0%)   ║
║  After:  ████████░░░░░░░░░░░░░░░░░░░░░░  45k/200k (22.5%)   ║
║                                                              ║
║  🚀 "Rocket stage 1 separation successful!                   ║
║      Now you have enough fuel to reach the moon!"            ║
╚══════════════════════════════════════════════════════════════╝
```

---

## 한국어

### ⚡ 원라인 설치

```bash
curl -fsSL https://raw.githubusercontent.com/reallygood83/context-optimizer/main/install.sh | bash
```

Claude Code 재시작 후 실행: `context-optimizer:`

---

### 🚀 이게 뭔가요?

Context Optimizer는 Claude Code 스킬로 다음을 도와줍니다:
- 현재 context window 사용량 **진단**
- 미사용, 중복, 무거운 MCP 서버 **식별**
- 불필요한 항목 삭제 또는 프로젝트 분리로 **최적화**
- Before/After 비교를 재미있는 비유와 함께 **시각화**!

### 📊 문제점

Claude Code는 세션 시작 시 모든 MCP 도구, 커스텀 에이전트, 스킬을 context window에 로드합니다. 도구가 많으면 사용 가능한 context의 30-50%를 소비할 수 있어, 실제 작업에 사용할 공간이 줄어듭니다.

### 📦 설치 방법

1. **스킬 파일 다운로드:**
```bash
curl -o ~/.claude/commands/context-optimizer.md \
  https://raw.githubusercontent.com/reallygood83/context-optimizer/main/context-optimizer.md
```

2. **또는 수동으로 복사:**
   - 이 저장소에서 `context-optimizer.md` 다운로드
   - `~/.claude/commands/`에 배치

3. **Claude Code 재시작**하여 새 스킬 로드

### 🎮 사용법

```bash
# 기본 사용 (먼저 진단 후 최적화 레벨 선택)
context-optimizer:

# Moderate 최적화로 바로 시작
context-optimizer: moderate

# Extreme 최적화로 바로 시작
context-optimizer: extreme

# 진단만 (변경 없음)
context-optimizer: diagnose
```

### ⚡ 최적화 레벨

| 레벨 | 설명 | 예상 절약량 |
|------|------|------------|
| 🟨 **Moderate** | 명확히 불필요한 항목만 제거 (미사용, 중복, 빈 설정) | 5-15k 토큰 |
| 🟥 **Extreme** | 핵심만 남기고 프로젝트 분리 적극 활용 | 20-40k 토큰 |

### 🔍 분석 대상

- **MCP 서버**: Notion, Playwright, Puppeteer, filesystem 등
- **커스텀 에이전트**: `~/.claude/agents/*.md`
- **스킬/명령어**: `~/.claude/commands/*.md`
- **메모리 파일**: `CLAUDE.md` 파일들

### 🛡️ 안전 기능

- ✅ 변경 전 백업 권장
- ✅ 각 삭제 전 사용자 확인
- ✅ 핵심 MCP 보호 (filesystem, memory)
- ✅ 복구 방법 안내 제공

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Built for [Claude Code CLI](https://docs.anthropic.com/claude-code)
- Inspired by the need to manage growing MCP tool libraries

---

Made with ❤️ by [@reallygood83](https://github.com/reallygood83)
