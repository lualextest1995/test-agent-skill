---
name: base-table
description: 專案封裝的基礎表格組件 BaseTable，原生實作，支援分頁、loading、空狀態。當頁面需要顯示列表資料時使用。
---

## 基本用法

```vue
<template>
  <BaseTable
    :data="tableData"
    :loading="loading"
    :total="total"
    :page-size="pageSize"
    v-model:page="page"
    @page-change="fetchList"
  >
    <template #header>
      <th>帳號</th>
      <th>登入時間</th>
    </template>

    <template #default="{ row }">
      <td>{{ row.account }}</td>
      <td>{{ row.loginTime }}</td>
    </template>
  </BaseTable>
</template>

<script setup lang="ts">
import BaseTable from "@/components/BaseTable.vue";
</script>
```

## Props

| Prop     | 型別                        | 預設值  | 說明                        |
| -------- | --------------------------- | ------- | --------------------------- |
| data     | `Record<string, unknown>[]` | 必填    | 表格資料                    |
| loading  | `boolean`                   | `false` | 載入狀態，顯示「載入中...」 |
| total    | `number`                    | `0`     | 總筆數，用於計算總頁數      |
| pageSize | `number`                    | `10`    | 每頁筆數                    |

## v-model

| v-model | 型別     | 說明                |
| ------- | -------- | ------------------- |
| page    | `number` | 當前頁碼，從 1 開始 |

## Events

| Event      | 說明                     |
| ---------- | ------------------------ |
| pageChange | 換頁時觸發，重新呼叫 API |

## Slots

| Slot    | Props            | 說明                |
| ------- | ---------------- | ------------------- |
| header  | —                | 表頭，放 `<th>`     |
| default | `{ row, index }` | 每列資料，放 `<td>` |

## 規則

- 資料為空時自動顯示「暫無資料」
- loading 為 true 時隱藏 table，顯示「載入中...」
- 換頁只 emit pageChange，由父層自行呼叫 API 更新 data
