---
name: page-init
description: 初始化前端頁面的三個基礎檔案（API、Vue 頁面、Route）並產出開發計劃書。當使用者輸入模組路徑如 operationManagement/loginManagement，或說「新增頁面」、「建立頁面」、「初始化頁面」時觸發。
---

## 輸入格式

```
{MODULE}/{PAGE}
[可選] {METHOD} {API_PATH}
[可選] 功能描述
```

## 變數定義

- MODULE：路徑第一段，例如 operationManagement
- PAGE：路徑第二段，例如 loginManagement
- API_LIST：method + path 的列表，可為空
- DESCRIPTION：功能描述，可為空

## Method → Function 名稱對照

| Method | Function 名稱                           |
| ------ | --------------------------------------- |
| GET    | getList / getDetail（依 path 語意判斷） |
| POST   | create（若為匯出操作則改用 exportList） |
| PUT    | update                                  |
| DELETE | remove                                  |

## 執行流程

### 有 DESCRIPTION

Step 1 → 產出計劃書並寫入檔案，等待確認
Step 2 → 確認後，執行 script 建立空殼檔案
Step 3 → 將計劃書內容注入對應檔案，並新增 Route
Step 4 → 詢問「是否開始實作？」，等待確認
Step 5 → 確認後，照計劃書實作

### 無 DESCRIPTION

Step 2 → 執行 script 建立空殼檔案
Step 3 → 新增 Route
（不詢問實作，直接結束）

---

## Step 1 — 輸出計劃書（僅當有 DESCRIPTION）

依序執行以下動作：

1. 讀取 .claude/skills/project-resources/SKILL.md，根據 DESCRIPTION 比對可復用資產
2. 掃描 .claude/skills/ 目錄，列出與此頁面開發相關的 skill
3. 將計劃書寫入 `plans/{MODULE}/{PAGE}.md`（目錄不存在則建立）
4. 在 CLI 輸出計劃書內容後**立即停止，禁止繼續執行任何後續步驟**

必須等待使用者明確回覆以下其中一種才能繼續：

- 「確認」、「ok」、「yes」、「繼續」→ 進入 Step 2
- 修改意見 → 根據意見更新 plans/{MODULE}/{PAGE}.md 後再次停止等待確認

**在收到明確確認之前，不得執行 script 或建立任何檔案。**

計劃書格式：

```markdown
## 開發計劃：{MODULE}/{PAGE}

### 組件結構

- [列出頁面需要的組件]

### 狀態

- [列出需要管理的狀態]

### API

- [列出需要的 api functions]
- [若與 API_LIST 有落差，在此提出]

### 可復用資產

- [對照 project-resources，列出適合此頁面的資產]
- [有 skill 的標注 [skill: xxx]，沒有的只列名稱]

### 適用 Skills

- [掃描 .claude/skills/ 目錄，列出與此頁面開發相關的 skill]
- 例如：vue（寫 Vue SFC 時）、pinia（用到 store 時）
- 實作階段必須依照這些 skill 的規範執行
```

---

## Step 2 — 執行建檔 script

執行：

```bash
bash .claude/skills/page-init/init.sh {MODULE} {PAGE}
```

script 建立：

- `src/apis/{MODULE}/{PAGE}.ts`（空殼）
- `src/views/{MODULE}/{PAGE}/index.vue`（空殼）

---

## Step 3 — 注入內容並新增 Route

### 注入 API 內容

根據 API_LIST 將 function 寫入 `src/apis/{MODULE}/{PAGE}.ts`：

```ts
import request from "@/utils/request";

export const getList = (params: Record<string, unknown>) =>
  request({
    url: "/api/xxx/list",
    method: "get",
    params,
  });
```

規則：

- GET 用 params，其餘用 data
- 全部 named export
- 若 API_LIST 為空：保留空殼不動

### 新增 Route

路徑：`src/router/{MODULE}.ts`

若檔案不存在則建立，並在 `src/router/index.ts` 中 import。
新增內容：

```ts
{
  path: '/{PAGE字首大寫}',
  component: () => import('@/views/{MODULE}/{PAGE}/index.vue')
}
```

規則：

- path 只取 PAGE，不含 MODULE
- PAGE 轉為字首大寫的 camelCase
  例如 loginManagement → /LoginManagement

---

## Step 4 — 詢問是否實作（僅當有 DESCRIPTION）

輸出以下訊息後**立即停止**：

```
空殼檔案已建立完成。是否開始照計劃書實作？
回覆「確認 / ok / 繼續」開始實作，或直接關閉對話稍後再實作。
```

---

## Step 5 — 實作（僅當有 DESCRIPTION 且使用者確認）

根據 plans/{MODULE}/{PAGE}.md 的內容實作頁面。
依照計劃書「適用 Skills」章節載入對應 skill，並遵照其規範執行。
