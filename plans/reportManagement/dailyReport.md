## 開發計劃：reportManagement/dailyReport

### 組件結構

- 搜尋區：日期範圍選擇器（起訖日期）+ 查詢按鈕 + 匯出按鈕
- 列表區：BaseTable 顯示日期、總交易筆數、總金額
- 分頁區：BaseTable 內建分頁

### 狀態

- `searchForm`：{ startDate, endDate }
- `tableData`：報表列表資料
- `loading`：列表載入狀態
- `exportLoading`：匯出按鈕 loading 狀態
- `pagination`：{ page, pageSize, total }

### API

- `getList(params)` → GET `/api/report/daily/list`（傳入日期範圍與分頁參數）
- `exportList(data)` → POST `/api/report/daily/export`（傳入日期範圍，回傳檔案）
- 與 API_LIST 完全對應，無落差

### 可復用資產

- `BaseTable` — 列表呈現 [skill: base-table]
- `formatDate` — 日期欄位格式化、預設搜尋日期 [skill: format-date]

### 適用 Skills

- vue（撰寫 Vue SFC、Composition API、script setup）
- base-table（使用 BaseTable 組件）
- format-date（日期格式化處理）
