# Obsidian 知識總控台 · 公開骨架

本地端 Obsidian 知識庫的規則、Skill、視圖與模板（不含私人筆記）。

## 內容

- `AGENTS.md`：權限表、停止條件與寫入安全
- `歸檔與拆卡規則.md`：領域、拆卡標準與屬性欄
- `.agents/skills/obsidian-architect/SKILL.md`：清掃、早餐、入盒、體檢、日記
- `視圖/`：三個 Bases 視圖
- `說明/`：每日呈報模板、三端同步避坑清單、示範資料
- `Templates/`：日記模板、入盒卡片模板
- `講義/`：02 單文件通用版、03 一頁作戰卡、04 完整講義
- `scripts/`：`init-vault.sh`（初始化）與 `check-sanitize.sh`（提交前檢查）

## 使用

```bash
bash scripts/init-vault.sh ~/Vault
bash scripts/check-sanitize.sh
```

私人筆記（`00_收件箱/`、`01_每日呈報/`、`02_卡片盒/`、`03_創作與項目/`、`日記/`）不在公開 Repo，僅保留 `.gitkeep`。
