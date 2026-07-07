# Verifier Architecture

Verifier Architecture 是一個用於 AI 協作開發的 Codex skill，用來在實作前設計專案化的驗證標準與流程。

它協助 agent 從 Proposal、Design、Specs、Tasks、ADR、repo rules、現有測試與 CI 中，產生適合該 repo 或 split workspace 的 Verifier Profile。

Verifier Architecture is a Codex skill for designing project-specific verification standards and workflows before implementation.

It helps agents translate SDD artifacts, repository rules, existing tests, and CI into a practical verifier profile that humans and AI agents can follow.

## 它做什麼 / What It Does

這個 skill 不會把所有測試都強制套到每個 task。它會先盤點現有驗證能力，再依風險選擇合適的 verifier。

This skill does not force every test type onto every task. It inventories the current verification surface and selects verifiers by risk.

常見輸出包含：

- 現有 verification inventory
- Project / Feature / Component / Task verifier 分層
- verifier 類型、用途、自動化適合度、CI 適合度與人工 review 需求
- SDD 與 TDD 串接方式
- split-repo 的 verifier ownership
- 建議的 repo-local `verifier.md` 或 Spectra artifact

## 適用情境 / When To Use

使用在：

- 想把 SDD 從 `Specs -> Tasks` 擴充成 `Specs -> Verifier -> Tasks`
- 想讓每個 repo 產生自己的驗證標準，而不是通用 checklist
- 想分析目前測試、CI、hook、review 流程缺口
- 想把 TDD 的 failing test 連回 spec 與 verifier
- 想替 split workspace 設計 workspace-level 與 child-repo-level verification

## 安裝 / Installation

一鍵安裝只會安裝 Codex skill，不會修改你的專案檔案。

The install script installs the Codex skill only. It does not modify your repositories.

```sh
curl -fsSL https://raw.githubusercontent.com/gcake119/verifier-architecture-skill/main/scripts/install.sh | sh
```

安裝後：

```text
~/.codex/skills/verifier-architecture/SKILL.md
```

如果已經安裝過舊版，腳本會先備份再覆蓋。

```text
~/.codex/skills/verifier-architecture.backup-YYYYMMDD-HHMMSS
```

## 建議用法 / Suggested Usage

```text
請使用 verifier-architecture，針對目前 Spectra change 建立 Verifier Profile。
不要開始實作。請先讀 repo rules、Proposal、Design、Specs、Tasks、ADR、現有測試與 CI。
```

```text
請使用 verifier-architecture，分析這個 split workspace 每個子 repo 目前已有與缺少的 verifier。
最後整理成 Verifier Architecture Proposal。
```

## 與 SDD / TDD 的關係

建議流程：

```text
Proposal
-> Design
-> Specs
-> Verifier Profile
-> Tasks
-> TDD Implementation
-> Review
```

Verifier Profile 決定「哪些行為需要哪些驗證」。TDD 則用來實作 deterministic verifier 的 red -> green -> refactor loop。

## Verifier ID 慣例 / Verifier ID Convention

Verifier Profile 應使用穩定 ID，讓 tasks、review notes 與 evidence 可以追蹤同一個驗證義務。

建議格式：

```text
<scope>-<type>-<number>
```

範例：

- `PROJECT-TYPE-001`
- `COORD-ARCH-001`
- `FE-E2E-001`
- `BE-CONTRACT-001`
- `TASK-MANUAL-001`

不要在 review 開始後重排 ID。若 verifier 不再需要，請標成 superseded、not-needed，並保留原因。

## 發佈與貢獻 / Release and Contribution

這個 repo 採小核心維護：`SKILL.md` 定義 agent 行為，`references/` 提供判斷框架，`templates/` 提供可複製的輸出骨架。

維護原則：

- 先保持 skill contract 清楚，再增加新的 reference 或 template。
- 不把特定專案的私有流程寫死進核心 skill。
- 新增 verifier 類型時，同步更新 taxonomy、template 欄位與 README 範例。
- 發佈前至少確認 `scripts/install.sh` 可以從 GitHub clone 並安裝 `skills/verifier-architecture/SKILL.md`。

## Repo 內容 / Repository Layout

```text
skills/verifier-architecture/
  SKILL.md
  agents/openai.yaml
  references/
    verifier-taxonomy.md
    sdd-integration.md
    split-repo-verifier-patterns.md
  templates/
    verifier-profile.md
    verifier-inventory.md
    task-verifier-mapping.md
scripts/
  install.sh
```

## 授權 / License

MIT License. See [LICENSE](./LICENSE).
