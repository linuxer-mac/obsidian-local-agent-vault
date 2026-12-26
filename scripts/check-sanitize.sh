#!/usr/bin/env bash
# 公開 Repo 檢查：掃描絕對路徑、email 與真實 token 格式（排除規則/腳本中的 grep 模式定義）
set -u
cd "$(dirname "$0")/.."

fail=0

# 絕對路徑（私人路徑）
if grep -RnE '/home/[^/]+/|/Users/[^/]+/' --exclude-dir=.git --exclude-dir=scripts . >/dev/null 2>&1; then
  echo "FAIL: 發現絕對路徑"; fail=1
fi

# Email：只報告出現檔案（不輸出內容）
if grep -RniE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' --exclude-dir=.git --exclude-dir=scripts . >/dev/null 2>&1; then
  echo "FAIL: 發現 email（只檢查，勿輸出內容）"; fail=1
fi

# 真實 token 格式：grep 模式定義（ghp_[A-Za-z0-9_]）不在此命中
if grep -RnE 'ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}' --exclude-dir=.git . >/dev/null 2>&1; then
  echo "FAIL: 發現 token 格式"; fail=1
fi

if [ "$fail" -eq 0 ]; then
  echo "OK: sanitize 檢查通過"
else
  echo "sanitize 檢查未通過，請處理後再提交"
  exit 1
fi
