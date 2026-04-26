<template>
  <div class="base-table">
    <div v-if="loading" class="base-table__loading">載入中...</div>
    <table v-else class="base-table__table">
      <thead>
        <tr>
          <slot name="header" />
        </tr>
      </thead>
      <tbody>
        <tr v-if="data.length === 0">
          <td colspan="100%" class="base-table__empty">暫無資料</td>
        </tr>
        <tr v-for="(row, index) in data" :key="index">
          <slot :row="row" :index="index" />
        </tr>
      </tbody>
    </table>
    <div class="base-table__pagination">
      <button :disabled="page <= 1" @click="changePage(page - 1)">上一頁</button>
      <span>{{ page }} / {{ totalPages }}</span>
      <button :disabled="page >= totalPages" @click="changePage(page + 1)">下一頁</button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from "vue";

const props = defineProps<{
  data: Record<string, unknown>[];
  loading?: boolean;
  total?: number;
  pageSize?: number;
}>();

const page = defineModel<number>("page", { default: 1 });

const emit = defineEmits<{
  pageChange: [];
}>();

const totalPages = computed(() => Math.ceil((props.total ?? 0) / (props.pageSize ?? 10)));

const changePage = (newPage: number) => {
  page.value = newPage;
  emit("pageChange");
};
</script>

<style scoped>
.base-table__table {
  width: 100%;
  border-collapse: collapse;
}
.base-table__loading,
.base-table__empty {
  text-align: center;
  padding: 24px;
  color: #999;
}
.base-table__pagination {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-top: 16px;
  justify-content: flex-end;
}
</style>
