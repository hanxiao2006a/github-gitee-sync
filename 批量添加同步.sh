#!/usr/bin/env bash
# 批量给本机克隆的每个 GitHub 仓添加同步 workflow（需先 git clone 各仓到同一目录）
# 用法：bash 批量添加同步.sh <仓库父目录>
set -e
BASE="${1:-.}"
for d in "$BASE"/*/; do
  [ -d "$d/.git" ] || continue
  mkdir -p "$d/.github/workflows"
  cp "$(dirname "$0")/.github/workflows/sync-to-gitee.yml" "$d/.github/workflows/sync-to-gitee.yml"
  echo "已添加：$d （提交推送后生效）"
done
