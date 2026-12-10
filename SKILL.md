---
name: wangye-skill
description: 网页与应用界面设计技能（中文名"网页技能"）。当用户要做官网/Landing Page/后台管理台/ERP-CRM/小程序 H5/PWA/仪表盘/KPI 卡片/表单弹层/深色模式的视觉设计与前端实现时使用。内置 App Craft Pro V3.0「空间液态光学」十条铁律与 UI-UX Pro Max 设计系统检索库，产出可直接上线的高保真 HTML/CSS，并包含"只加皮肤层、不动业务逻辑"的存量系统改造法。
---

# wangye-skill · 网页技能

给网页与应用界面做视觉设计与落地实现。目标不是"看起来还行"，而是**有高级感、经得起放大看**的界面：真玻璃、柔光场、等宽数字、克制的动效。

两个上游已内置在本仓库：

| 目录 | 来源 | 作用 |
| --- | --- | --- |
| `upstream/app-craft-pro/` | GitUser-Ov/app-craft-pro (MIT) | V3.0「空间液态光学」设计系统、十条铁律、离线试玩页 `docs/iphone.html`、`scripts/audit.mjs` 视觉自检 |
| `upstream/ui-ux-pro-max/` | nextlevelbuilder/ui-ux-pro-max-skill | 60+ 设计知识 CSV（配色/字体/动效/行业风格）+ `scripts/search.py --design-system` 检索 |

## 何时用

- 从零做一个网站/落地页/后台/移动端页面，要求"高级感、别像模板"
- 改造存量系统（ERP、CRM、进销存、SaaS 后台）的界面，但**不能动业务逻辑**
- 需要深浅双主题、毛玻璃、数据可视化配色、设计令牌体系
- 需要视觉自检评分（audit）而不是靠感觉说"差不多"

## 工作流

### 1. 先定"气质"，再动 CSS

用 UI-UX Pro Max 先查一套设计系统，别凭感觉配色：

```bash
python3 upstream/ui-ux-pro-max/scripts/search.py "inventory dashboard kpi cards" --design-system
python3 upstream/ui-ux-pro-max/scripts/search.py "fintech dark mode glassmorphism" --design-system
```

命中的配色/字体/间距/动效曲线直接抄进令牌层。搜索引擎只给方向，**具体数值要在真实页面截图里调**。

### 2. 结构规约（十条铁律）

1. **四极柔光场**：页面底色不是纯白/纯灰，用 4 个超大半径径向渐变（主色 / 辅色 / 暖色 / 冷色）铺底，opacity 5%~12%，半径 ≥ 900px，永不抢内容。
2. **真玻璃**：卡片 `backdrop-filter: blur(20px) saturate(160%)` + 半透明底色 + 1px 内白高光（`inset 0 1px 0 rgba(255,255,255,.6)`）。透明度过高会"冲白"，卡片实测 0.54~0.74 之间调。
3. **同心圆角**：外 18px、内 12px；子元素圆角 = 父圆角 − 间距，视觉才不"顶角"。
4. **二八配色**：80% 中性（背景/文字/分隔），20% 品牌色只给主角卡、主按钮、激活态。全场只有一个"最亮的东西"。
5. **水滴张力**：悬停 0.2s、`transform: translateY(-1px) scale(1.005)`，禁止弹跳、旋转、位移超过 4px。
6. **零重影**：阴影用两层（近处 1px 极浅 + 远处大半径低透明），不要堆 5 层。
7. **禁横线**：表格与分区用 1px 发丝线（`rgba(0,0,0,.06)`）或留白，不用粗边框、不用双线。
8. **等宽数字**：所有金额/数量/日期 `font-variant-numeric: tabular-nums`，列表数字必须对齐。
9. **跨区飞珠**：状态变化用一次性的高光扫过 / 小圆点扩散，不做无限循环动画。
10. **开屏克制**：首屏动效 ≤ 1s（棱镜扩散 0.92s 可用），`prefers-reduced-motion` 时全关。

### 3. 存量系统改造法（关键）

改老系统界面，**加一层、不改旧代码**：

```
原 style.css  →  不动
+ skin-v3.css        （浅色皮肤，靠既有类名全覆盖）
+ skin-v3-dark.css   （深色皮肤，作用域 html[data-theme="dark"]）
```

- `index.html` 里在 `style.css` 之后按顺序引入两层皮肤，版本号 `?v=N` 便于强刷。
- 不改任何接口、字段、事件绑定；只在必要时替换图标（emoji → 线性 SVG，`viewBox 0 0 24 24`、`stroke-width 1.7`）与装饰性字符。
- 深浅切换：`<html data-theme>` + `localStorage`，`<head>` 内联脚本先定主题再加载 CSS（否则一定闪白），按钮只调 `toggleTheme()`。
- 深色三个真实坑：① 原生 checkbox 发灰 → `appearance:none` 自绘；② 浅色规则带 `!important` 的输入框会压住深色 → 提权到 `html[data-theme="dark"] body .inp`；③ JS 内联写死的浅色发丝线 → 用属性选择器统一压制。
- 有 Service Worker 的，缓存版本必须升号并把新皮肤加入 `SHELL`，否则老用户永远看到旧壳。
- 上线前先打回滚包，上线后**注册临时账号在真实环境截图验收**，验完清理。

### 4. 自检再交付

```bash
node upstream/app-craft-pro/scripts/audit.mjs dist/index.html   # 目标 95+ 分，FAIL=0
```

再补三件事：15 条主要路由冒烟（0 控制台报错）、桌面 1440 与手机 390 两个宽度的截图、打印样式回纸白。

## 交付标准

- 单文件或少量文件的 HTML/CSS 可直接打开，无外网 CDN 依赖（字体、图标、图表全部本地化）
- 设计令牌集中成 `:root` 变量，主题切换只换变量
- 移动端输入框 `font-size: 16px`（低于 16 iOS 会自动放大页面）
- 深色模式与浅色模式同级完整，不是"深色只改背景"

## 注意

- 不为了好看改数据口径、权限、计算逻辑。
- 不引入构建步骤（除非用户明确要 React/Vue 工程）；原生 CSS 能做的别上框架。
- 截图验收必须在**真实渲染**下做，不能靠读 CSS 推断效果。
