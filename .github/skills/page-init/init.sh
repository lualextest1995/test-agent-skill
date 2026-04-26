#!/bin/bash
# Usage: bash .claude/skills/page-init/init.sh {MODULE} {PAGE}

MODULE=$1
PAGE=$2

if [ -z "$MODULE" ] || [ -z "$PAGE" ]; then
  echo "❌ 缺少參數：bash init.sh {MODULE} {PAGE}"
  exit 1
fi

PAGE_CAPITALIZED="$(tr '[:lower:]' '[:upper:]' <<< ${PAGE:0:1})${PAGE:1}"

# 建立 API 空殼
mkdir -p src/apis/$MODULE
cat > src/apis/$MODULE/$PAGE.ts << 'EOF'
import request from '@/utils/request'

EOF
echo "✓ src/apis/$MODULE/$PAGE.ts"

# 建立頁面空殼
mkdir -p src/views/$MODULE/$PAGE
cat > src/views/$MODULE/$PAGE/index.vue << 'EOF'
<template>
  <div></div>
</template>

<script setup lang="ts">
</script>
EOF
echo "✓ src/views/$MODULE/$PAGE/index.vue"

echo ""
echo "✓ 空殼建立完成：$MODULE/$PAGE"
echo "  Route 路徑將為：/$PAGE_CAPITALIZED"