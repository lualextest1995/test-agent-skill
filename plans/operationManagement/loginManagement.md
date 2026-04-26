## 開發計劃：operationManagement/loginManagement

### 組件結構

- 搜尋列：日期範圍選擇器（起始日 / 結束日）、帳號輸入框、查詢按鈕、匯出按鈕
- `BaseTable`：顯示登入記錄列表，支援分頁、loading、空狀態

### 狀態

- `searchForm`：搜尋條件（dateRange: [string, string]、account: string）
- `tableData`：列表資料（陣列）
- `pagination`：current、pageSize、total
- `loading`：table loading 狀態
- `exportLoading`：匯出按鈕 loading 狀態

### API

- `getList(params)` — GET /api/login-manage/list，取得登入記錄列表
- `exportList(data)` — POST /api/login-manage/export，匯出登入記錄

### 可復用資產

- `BaseTable` — 用於呈現登入記錄列表，支援分頁與 loading｜[skill: base-table]
- `formatDate` — 用於格式化列表中的登入時間欄位｜[skill: format-date]

### 適用 Skills

- `vue` — 撰寫 Vue 3 SFC（script setup、defineProps 等）
- `base-table` — 使用 BaseTable 組件規範
- `format-date` — 使用 formatDate 工具函數
