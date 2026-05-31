# Marp Slides

基于 [Marp](https://marp.app/) 的课程幻灯片模板。用 Markdown 写幻灯片，构建为 HTML / PDF / PPTX。

## 特性

- Markdown 编写，`make` 一键构建 HTML、PDF、PPTX
- 自定义主题 `course`：中文友好、蓝色系配色、代码高亮
- 内置常用组件：章节标题页、课程大纲页、居中展示、显著事实、警告文字
- 模块化目录结构，每个课程模块独立管理
- 支持 VS Code Marp 插件实时预览

## 快速开始

### 安装依赖

```bash
npm install -g @marp-team/marp-cli
```

### 创建模块

```bash
# 复制示例模块作为起点
cp -r modules/01-example modules/02-my-topic
```

在 `modules/02-my-topic/slides/` 下编写 `.md` 文件即可。

### VS Code 预览

1. 安装 VS Code 扩展：[Marp for VS Code](https://marketplace.visualstudio.com/items?itemName=marp-team.marp-vscode)（扩展 ID: `marp-team.marp-vscode`）
2. 打开 `.md` 文件，点击编辑器右上角的 Marp 预览图标即可实时预览
3. 自定义主题 `course` 已在 `.vscode/settings.json` 中注册，预览时自动加载

### 命令行预览

```bash
make watch MOD=01
```

### 构建

```bash
make build                    # 构建所有模块（HTML + PDF + PPTX）
make html                     # 所有模块导出 HTML
make html MOD=01              # 指定模块导出 HTML
make pdf MOD=01               # 指定模块导出 PDF
make pptx MOD=01              # 指定模块导出 PPTX
make pptx-editable MOD=01     # 导出可编辑 PPTX
make clean                    # 清除 output/
```

## 目录结构

```
.
├── .marprc.yml              # Marp CLI 全局配置
├── .vscode/settings.json    # VS Code Marp 插件主题注册
├── Makefile                 # 构建脚本
├── themes/
│   └── course.css           # 自定义主题
└── modules/
    └── 01-example/
        └── slides/
            ├── 01-example.md
            └── images/
                └── example.png
```

新建模块遵循 `modules/{序号}-{名称}/slides/*.md` 的命名规则，Makefile 会自动发现。

## 编写幻灯片

每个 `.md` 文件以如下 frontmatter 开头：

```markdown
---
marp: true
theme: course
paginate: true
---
```

用 `---` 分隔每一页幻灯片。

### 内置组件

**章节标题页** — 深蓝色背景 + 白色文字：

```markdown
<!-- _class: lead -->

# 章节标题
```

**课程大纲页** — 左侧蓝色色块 + 右侧列表：

```markdown
<!-- _class: agenda -->

# 课程内容

* 主题一
  * 子主题
* 主题二
```

**居中展示**：

```markdown
<div class="center">

![image w:600](images/example.png)

</div>
```

**显著事实** — 突出核心观点：

```markdown
<div class="standalone-fact">
  <div>核心观点</div>
  <div>说明文字</div>
</div>
```

**警告文字**：

```markdown
<span class="warn">警告信息</span>
```

### 图片

图片放在模块目录下的 `images/` 文件夹中，使用英文文件名：

```
modules/01-example/
├── slides/
│   └── 01-example.md
└── images/
    └── example.png
```

```markdown
![bg right 40%](images/example.png)      # 分栏布局
![image w:600](images/example.png)        # 指定宽度
```

## 自定义主题

编辑 `themes/course.css` 修改配色、字体、组件样式。主题名由文件顶部的 `@theme course;` 声明。

## License

MIT
