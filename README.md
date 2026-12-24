# HangTodo · Bookmark Edition（书签挂绳待办）

一款轻量、高颜值的 macOS 原生**书签挂绳待办**工具（Apple Silicon · SwiftUI + AppKit · 纯本地保存）。  
将每日待办做成一枚枚带金属打孔环、左侧象限丝带和底部燕尾缺口的手作纸质书签，挂在屏幕顶边的编织麻绳上——**鼠标停在菜单栏 0.3 秒或按 `Option + T` 呼出，点空白自动收起**。

> 本项目基于 MIT 开源项目 [HangTodo](https://github.com/miles-zha0/HangTodo)（衍生自 [Tendedero](https://github.com/alejandrobujan/tendedero)）二次定制开发，保留上游 MIT 许可与署名声明，详见 [LICENSE](LICENSE) 与 [NOTICE](NOTICE)。

---

## 核心特色与新增功能

### 1. 手作书签视觉与编织麻绳
- **燕尾书签卡片（`BookmarkShape`）**：暖纸质毛玻璃底色、左侧四象限丝带色条、细腻虚线缝边与经典底部 V 形燕尾缺口，自动适配浅色 / 深色模式。
- **金属打孔环 & 彩色绳结（`BookmarkHanger`）**：每张书签通过金属打孔圈和丝线绳结挂在抛物线垂度的暖色编织麻绳上。

### 2. 绳间动态氛围引擎（`Ambience.swift`）
内置 GPU 加速 60fps 粒子与光效画布，**挂绳收起时自动暂停渲染（0% 后台开销）**，并自动尊重系统“减少动态效果”设置。顶栏一键切换，也可在设置中固定主题：

| 氛围模式 | 视觉效果 | 自动应季触发 |
| :--- | :--- | :---: |
| **自动应季 / 节日（默认）** | 按当前月份与节日自动切换四季/节日特效 | 默认开启 |
| **❄️ 圣诞初雪** | 多层景深飘雪（含前景六角雪晶）＋ 沿着麻绳曲线呼吸闪烁的圣诞彩灯串 ＋ 每张书签顶沿可爱小雪帽 | 12 月 |
| **🏮 新春星火** | 绳上轻摇的迷你红灯笼 ＋ 缓缓升腾闪烁的暖金色星芒 | 1 月 – 2 月 20 日 |
| **🌸 春风落樱** | 樱花花瓣随春风翻飞飘落 ＋ 麻绳淡粉花蕾 | 3 月 – 5 月 |
| **✨ 夏夜萤火** | 暖黄与淡翠萤火虫在书签四周柔和游弋明灭 ＋ 绳上微光 | 6 月 – 8 月 |
| **🍁 秋日落叶** | 枫红与琥珀金落叶打旋飘下 | 9 月 – 11 月 |
| **🌌 极光星尘** | 顶边流动极光幕帘 ＋ 柔和星光闪烁（深夜自习专属） | 手动切换 |
| **○ 纯净无特效** | 极简零特效模式 | 手动切换 |

### 3. 灵动微交互物理
- **微风拂签摆动**：鼠标横向划过一排书签时，依据滑动方向与速度触发真实弹簧摆动（像轻拨风铃），飘雪与花瓣也会随鼠标微风轻轻偏转。
- **打卡星芒彩纸礼花**：点击书签左上角圆圈勾选完成时，书签位置炸开应季礼花粒子（圣诞为金银红绿星芒，樱花为粉白花瓣雨），8 秒内支持撤销。

### 4. 外部 JSON 热重载（AI Agent / 脚本无缝联动）
- 本地任务保存在 `~/Library/Application Support/HangTodo/tasks.json`。
- 每次展开挂绳或收到分布式通知 `app.hangtodo.reload` 时，App 自动检测文件修改时间并**无感热刷新**书签，无需重启，极适合接入 AI 备考/日程 Agent 自动同步每日任务。

---

## 构建与运行

需要 Apple Silicon Mac、macOS 14.0+ 及 Swift 工具链（Command Line Tools 或 Xcode）：

```bash
git clone https://github.com/zhenghuiyu06/HangTodo-Bookmark.git
cd HangTodo-Bookmark
bash scripts/build-app.sh release
cp -R build/HangTodo.app /Applications/HangTodo.app
open /Applications/HangTodo.app
```

---

## 常用操作

| 操作 | 效果 |
| :--- | :--- |
| 鼠标停在屏幕顶边菜单栏 0.3 秒 | 展开书签挂绳 |
| `Option + T` | 随时展开 / 收起（可在设置中修改） |
| 点击顶栏最右侧氛围图标（如 `❄️`） | 实时切换 6 种动态氛围 / 自动应季 / 纯净模式 |
| 鼠标划过一排书签 | 触发微风涟漪摆动 |
| 点击书签左上角圆圈 | 勾选完成并触发彩纸星芒礼花（8 秒内可撤销） |
| 拖动书签卡片 | 同象限排序，或拖到上方象限/已完成、底部分类切换归属 |
| 菜单栏图标 → 设置… | 调整书签大小、氛围特效、微风摆动、中英语言与开机自启 |

---

## 致谢与许可

- 本项目遵循 [MIT License](LICENSE) 开源。
- 衍生自 [miles-zha0/HangTodo](https://github.com/miles-zha0/HangTodo)（MIT）与 Alejandro Buján 的 [Tendedero](https://github.com/alejandrobujan/tendedero)（MIT），完整上游版权声明见 [NOTICE](NOTICE)。
