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
Step 2 → 確認後，建立 API 檔案
Step 3 → 建立頁面檔案
Step 4 → 新增 Route

### 無 DESCRIPTION

直接執行 Step 2 → Step 3 → Step 4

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

**在收到明確確認之前，不得建立任何其他檔案。**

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

## Step 2 — 建立 API 檔案

路徑：`src/apis/{MODULE}/{PAGE}.ts`

若 API_LIST 不為空：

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
- 若 API_LIST 為空：建立空檔案

---

## Step 3 — 建立頁面檔案

路徑：`src/views/{MODULE}/{PAGE}/index.vue`

```vue
<template>
  <div></div>
</template>

<script setup lang="ts">
// 若 Step 2 有生成 functions，在此 import
</script>
```

---

## Step 4 — 新增 Route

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
