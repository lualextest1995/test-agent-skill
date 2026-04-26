---
name: format-date
description: 日期格式化工具函數 formatDate，原生實作，不依賴任何套件。當需要顯示日期或時間時使用。
---

## 基本用法

```ts
import { formatDate } from "@/utils/formatDate";

formatDate("2024-01-01T00:00:00Z"); // '2024-01-01'
formatDate("2024-01-01T00:00:00Z", "YYYY/MM/DD HH:mm"); // '2024/01/01 00:00'
formatDate(null); // '-'
formatDate(undefined); // '-'
formatDate(""); // '-'
```

## 簽名

```ts
formatDate(value: string | number | null | undefined, format?: string): string
```

## 支援的格式 Token

| Token | 說明            | 範例 |
| ----- | --------------- | ---- |
| YYYY  | 四位年份        | 2024 |
| MM    | 兩位月份        | 01   |
| DD    | 兩位日期        | 01   |
| HH    | 兩位小時（24h） | 23   |
| mm    | 兩位分鐘        | 59   |
| ss    | 兩位秒數        | 00   |

## 規則

- 預設格式：`YYYY-MM-DD`
- 值為 null / undefined / 空字串：回傳 `-`
- 無效日期字串：回傳 `-`
- 直接 import 使用，不需要全局註冊
