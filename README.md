# GitHub 同步码云工具 v1.0.0

GitHub 仓库一推送，自动镜像同步到码云同名仓（分支+标签全同步，实时）。

## 填法（每仓一次，3 步）
1. 码云生成私人令牌：码云头像 → 设置 → 私人令牌 → 生成，勾 `projects` 权限，复制令牌（只显示一次）。
2. GitHub 仓加 Secret：仓库 → Settings → Secrets and variables → Actions → New repository secret，Name 填 `GITEE_TOKEN`，Secret 粘贴令牌。
3. 把 `.github/workflows/sync-to-gitee.yml` 放进仓库并推送。之后每次 push 自动同步；也可 Actions 页手动运行；每天凌晨 2 点定时兜底同步一次。

码云同名仓不存在时自动创建公开仓。只同步源码（分支/标签），Release 附件不搬。

## 批量给所有仓加
把所有仓克隆到同一目录，运行 `bash 批量添加同步.sh <目录>`，再逐仓提交推送；每个仓都要加 GITEE_TOKEN secret（或用 GitHub 组织级 secret 一次配好）。

## 说明
- 令牌等于密码，只放 GitHub Secrets，不要写进代码、不要发聊天。
- 同步是镜像推送：码云仓内容以 GitHub 为准，码云上别直接改代码，会被覆盖。
