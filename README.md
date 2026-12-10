# wangye-skill · 网页技能

给网页与应用界面做视觉设计与落地实现的技能包。核心是 **App Craft Pro V3.0「空间液态光学」十条铁律** + **UI-UX Pro Max 设计系统检索库**，外加一套**存量系统只加皮肤层、不动业务逻辑**的改造方法（在 crm888 多租户 SaaS 上实战验证过：浅色 + 深色双主题一次上线）。

## 里面有什么

```
SKILL.md                     技能本体：何时用、工作流、十条铁律、改造法、交付标准
install.sh                   安装到 doubao skills 目录（自动补上游）
upstream/app-craft-pro/      V3.0 设计系统、参考稿、audit.mjs 自检、docs/iphone.html 离线试玩
upstream/ui-ux-pro-max/      60+ 设计知识 CSV + scripts/search.py 设计系统检索
```

`upstream/` 由 GitHub Actions（`.github/workflows/vendor-upstream.yml`）从原始仓库自动同步，只读，不要手改——要改就改 `SKILL.md`。

## 安装

```bash
# 已经 clone 到本地的话
bash install.sh                 # 默认装到 ~/.doubao/skills/wangye-skill
bash install.sh /自定义/目录
```

Windows（PowerShell）直接复制目录即可：`C:\Users\<你>\Doubao\skills\wangye-skill`。

安装后自检：

```bash
cd ~/.doubao/skills/wangye-skill/upstream/app-craft-pro
node scripts/setup.mjs --check          # 三个板块应全部「已就绪」
node scripts/audit.mjs docs/iphone.html # 应 100/100，FAIL 0 / WARN 0
```

## 速用

```bash
# 查一套设计系统
python3 upstream/ui-ux-pro-max/scripts/search.py "saas dashboard dark glass" --design-system

# 交付前做视觉自检
node upstream/app-craft-pro/scripts/audit.mjs out/index.html
```

## 授权

- 本仓库的 `SKILL.md` / `README.md` / `install.sh`：MIT
- `upstream/app-craft-pro`：MIT（GitUser-Ov/app-craft-pro）
- `upstream/ui-ux-pro-max`：遵循上游 nextlevelbuilder/ui-ux-pro-max-skill 的授权
