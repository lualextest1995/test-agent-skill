# Agent Skill 完整規格文件

## 專案結構

```
專案根目錄/
├── CLAUDE.md                        ← Karpathy 四原則（行為準則）
├── setup-ai.sh                      ← 互動式適配其他 AI 工具
└── .claude/
    └── skills/
        ├── vue/
        │   └── SKILL.md             ← Vue 3 語法層（antfu 原版）
        ├── page-init/
        │   ├── SKILL.md             ← 頁面預處理流程
        │   └── init.sh              ← 建空殼 script
        ├── project-resources/
        │   └── SKILL.md             ← 專案可復用資產清單
        ├── base-table/
        │   └── SKILL.md             ← BaseTable 組件用法
        └── format-date/
            └── SKILL.md             ← formatDate 工具用法
```

---

## 三層職責

| 來源                    | 層次   | 職責                       |
| ----------------------- | ------ | -------------------------- |
| Karpathy（`CLAUDE.md`） | 行為層 | agent 怎麼思考和行動       |
| antfu（`vue` skill）    | 語法層 | Vue 3 語法怎麼寫           |
| 專案 skill              | 結構層 | 這個專案的結構、資產和慣例 |

---

## 完整開發流程

### 有功能描述

```
使用者輸入需求
        ↓
page-init 觸發
        ↓
Step 1 — 讀 project-resources + 掃 .claude/skills/
        ↓
產出計劃書 → 寫入 plans/{MODULE}/{PAGE}.md
        ↓
停止，等待使用者確認
        ↓
使用者確認
        ↓
Step 2 — 執行 init.sh 建立空殼檔案
        ↓
Step 3 — 注入 API functions + 新增 Route
        ↓
Step 4 — 詢問「是否開始實作？」
        ↓
使用者確認
        ↓
Step 5 — 照計劃書實作
         按需載入對應 skill（vue、base-table、format-date...）
        ↓
完成
```

### 無功能描述

```
使用者輸入模組路徑
        ↓
page-init 觸發
        ↓
執行 init.sh 建立空殼檔案
        ↓
注入 API functions + 新增 Route
        ↓
完成（不產計劃書，不詢問實作）
```

---

## 提示詞格式

### 有計劃書

```
新增頁面 {MODULE}/{PAGE}
{METHOD}    {API_PATH}
{METHOD}    {API_PATH}
功能描述
```

範例：

```
新增頁面 reportManagement/dailyReport
GET    /api/report/daily/list
POST   /api/report/daily/export
這個頁面顯示每日報表列表，可以搜尋日期範圍，表格顯示日期、總交易筆數、總金額，並支援匯出
```

### 無計劃書（只建檔案）

```
新增頁面 {MODULE}/{PAGE}
```

---

## CLAUDE.md（Karpathy 四原則）

```markdown
# Coding Guidelines

## 1. Think Before Coding

- State assumptions explicitly before starting
- If uncertain, ask rather than guess
- Present multiple interpretations when ambiguity exists
- Stop when confused — name what's unclear and ask

## 2. Simplicity First

- Write the minimum code that solves the problem
- No features beyond what was asked
- No abstractions for single-use code
- If 200 lines could be 50, rewrite it

## 3. Surgical Changes

- Touch only what you must
- Don't refactor code that isn't broken
- Match existing style, even if you'd do it differently
- If you notice unrelated dead code, mention it — don't delete it

## 4. Goal-Driven Execution

- Define success criteria before starting
- For multi-step tasks, state a brief plan first
- Loop until the criteria are verifiably met
```

---

## setup-ai.sh

放在專案根目錄，用於將 Claude 的 skill 適配到其他 AI 工具。

```bash
chmod +x setup-ai.sh
./setup-ai.sh
```

選單：

```
1) Codex    → AGENTS.md + .agents/skills/
2) Copilot  → .github/copilot-instructions.md + .github/skills/
3) Gemini   → GEMINI.md + .agents/skills/
4) 全部
0) 離開
```

支援複選，例如輸入 `1 2` 同時設定 Codex 和 Copilot。

---

## page-init/SKILL.md 重點

### Method → Function 名稱對照

| Method | Function 名稱                           |
| ------ | --------------------------------------- |
| GET    | getList / getDetail（依 path 語意判斷） |
| POST   | create（若為匯出操作則改用 exportList） |
| PUT    | update                                  |
| DELETE | remove                                  |

### 確認點

1. 計劃書產出後 → 停止等待確認
2. 空殼建立完成後 → 詢問是否實作

### 計劃書格式

```markdown
## 開發計劃：{MODULE}/{PAGE}

### 組件結構

### 狀態

### API

### 可復用資產

### 適用 Skills
```

---

## project-resources/SKILL.md 格式

```markdown
---
name: project-resources
description: 列出專案中所有可復用的資產清單。供其他 Skill 在產出計劃書時參考。
user-invocable: false
disable-model-invocation: true
---

## Components

- `BaseTable` — 基礎表格，支援分頁、loading、空狀態｜[skill: base-table]

## Composables

（目前無）

## Utils

- `formatDate` — 日期格式化，原生實作｜[skill: format-date]

## Directives

（目前無）

## Pinia

（目前無）

## External Packages

（目前無）
```

### 填寫規則

- 有對應 skill：`` `名稱` — 一行說明｜[skill: skill名稱] ``
- 無對應 skill：`` `名稱` — 一行說明 ``
- 只列「真的可以用」的資產，待報廢或無用的不列入
- skill 命名使用 kebab-case

---

## 官方格式規範

### 資料夾結構

```
.claude/skills/
└── skill-name/
    ├── SKILL.md       ← 必要，500 行以內
    ├── reference.md   ← 可選
    └── examples.md    ← 可選
```

### YAML Front Matter

```yaml
---
name: skill-name # 小寫、連字號，無空格
description: ... # 最重要，決定觸發時機，須含觸發詞
user-invocable: false # 可選，隱藏於斜線選單
disable-model-invocation: true # 可選，禁止 agent 自動觸發
context: fork # 可選，獨立 sub-agent 環境執行
---
```

### description 撰寫原則

必須回答：這個 Skill 做什麼 + 什麼時候觸發（包含觸發詞）。

```yaml
# 不好
description: Helps with page creation

# 好
description: 初始化前端頁面的三個基礎檔案（API、Vue 頁面、Route）並產出開發計劃書。
             當使用者輸入模組路徑如 operationManagement/loginManagement，
             或說「新增頁面」、「建立頁面」、「初始化頁面」時觸發。
```

---

## 注意事項

### project-resources 維護

新增可復用資產時，更新 `project-resources/SKILL.md` 是開發流程的一部分，不是可選的。清單滯後會導致計劃書推薦不到新資產。

### exportList 命名

POST 方法對應 `create`，但若語意是匯出檔案，改用 `exportList`。agent 會自動判斷並在計劃書中提出落差。

### Blob 下載

`exportList` 目前只呼叫 API，沒有處理瀏覽器下載。需要下載功能時在提示詞加上：「匯出後觸發瀏覽器下載檔案」。
