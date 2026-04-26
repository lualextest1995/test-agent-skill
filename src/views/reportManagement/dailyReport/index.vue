<template>
  <div class="daily-report">
    <div class="search-bar">
      <label>
        起始日期
        <input v-model="searchForm.startDate" type="date" />
      </label>
      <label>
        結束日期
        <input v-model="searchForm.endDate" type="date" />
      </label>
      <button :disabled="loading" @click="handleSearch">查詢</button>
      <button :disabled="exportLoading" @click="handleExport">
        {{ exportLoading ? '匯出中...' : '匯出' }}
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
        <th>日期</th>
        <th>總交易筆數</th>
        <th>總金額</th>
      </template>

      <template #default="{ row }">
        <td>{{ formatDate(row.date as string) }}</td>
        <td>{{ row.totalCount }}</td>
        <td>{{ row.totalAmount }}</td>
      </template>
    </BaseTable>
  </div>
</template>

<script setup lang="ts">
import { reactive, ref, onMounted } from 'vue'
import BaseTable from '@/components/BaseTable.vue'
import { formatDate } from '@/utils/formatDate'
import { getList, exportList } from '@/apis/reportManagement/dailyReport'

const searchForm = reactive({
  startDate: '',
  endDate: '',
})

const tableData = ref<Record<string, unknown>[]>([])
const loading = ref(false)
const exportLoading = ref(false)
const page = ref(1)
const pageSize = 10
const total = ref(0)

const fetchList = async () => {
  loading.value = true
  try {
    const res = await getList({
      startDate: searchForm.startDate,
      endDate: searchForm.endDate,
      page: page.value,
      pageSize,
    })
    tableData.value = res.data?.list ?? []
    total.value = res.data?.total ?? 0
  } finally {
    loading.value = false
  }
}

const handleSearch = () => {
  page.value = 1
  fetchList()
}

const handleExport = async () => {
  exportLoading.value = true
  try {
    await exportList({
      startDate: searchForm.startDate,
      endDate: searchForm.endDate,
    })
  } finally {
    exportLoading.value = false
  }
}

onMounted(fetchList)
</script>
