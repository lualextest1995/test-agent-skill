<template>
  <div>
    <div class="search-bar">
      <input v-model="searchForm.startDate" type="date" placeholder="開始日期" />
      <input v-model="searchForm.endDate" type="date" placeholder="結束日期" />
      <input v-model="searchForm.account" type="text" placeholder="帳號" />
      <button @click="handleSearch">查詢</button>
      <button :disabled="exportLoading" @click="handleExport">
        {{ exportLoading ? "匯出中..." : "匯出" }}
      </button>
    </div>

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
        <td>{{ formatDate(row.loginTime, "YYYY-MM-DD HH:mm:ss") }}</td>
      </template>
    </BaseTable>
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import BaseTable from "@/components/BaseTable.vue";
import { formatDate } from "@/utils/formatDate";
import { getList, exportList } from "@/apis/operationManagement/loginManagement";

const searchForm = ref({
  startDate: "",
  endDate: "",
  account: "",
});

const tableData = ref<Record<string, unknown>[]>([]);
const loading = ref(false);
const total = ref(0);
const page = ref(1);
const pageSize = ref(10);
const exportLoading = ref(false);

const fetchList = async () => {
  loading.value = true;
  try {
    const res = await getList({
      startDate: searchForm.value.startDate,
      endDate: searchForm.value.endDate,
      account: searchForm.value.account,
      page: page.value,
      pageSize: pageSize.value,
    });
    tableData.value = res.data.list;
    total.value = res.data.total;
  } finally {
    loading.value = false;
  }
};

const handleSearch = () => {
  page.value = 1;
  fetchList();
};

const handleExport = async () => {
  exportLoading.value = true;
  try {
    await exportList({
      startDate: searchForm.value.startDate,
      endDate: searchForm.value.endDate,
      account: searchForm.value.account,
    });
  } finally {
    exportLoading.value = false;
  }
};

fetchList();
</script>
