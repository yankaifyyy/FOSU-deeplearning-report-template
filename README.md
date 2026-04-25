# 《深度学习》课程实践报告模板

佛山大学《深度学习》课程考核实践报告的 XeLaTeX 模板。

## 目录结构

```bash
report-template/
├── main.tex          # 主模板文件（封面 + 正文 + 声明 + 参考文献）
├── refs.bib          # 参考文献数据库
├── Makefile          # Make 编译脚本
├── .latexmkrc        # latexmk 配置
├── figures/          # 图片目录（Logo、结构图等）
│   └── logo.png      # 校徽 Logo
├── .gitignore        # Git 忽略规则
└── README.md         # 本文件
```

## 编译方法

本模板使用 **XeLaTeX** 编译，提供三种编译方式：

### 方式一：latexmk（推荐，自动检测依赖）

```bash
latexmk main.tex
```

项目已包含 `.latexmkrc` 配置文件，`latexmk` 会自动选择 XeLaTeX 并处理多轮编译。

### 方式二：Makefile

```bash
make            # 编译生成 PDF
make view       # 编译后打开 PDF
make clean      # 清理编译产物（保留 PDF）
make allclean   # 清理所有生成文件（含 PDF）
```

### 方式三：手动编译

```bash
xelatex main
bibtex main
xelatex main
xelatex main
```

## 使用说明

### 1. 修改个人信息

在 `main.tex` 顶部找到以下命令并修改对应内容：

```latex
\newcommand{\reporttitle}{Transformer 在视觉任务中的应用研究}  % 报告主题
\newcommand{\reportclass}{软件工程X班}                          % 班级
\newcommand{\reportsubject}{软件工程/智能科学与技术}              % 专业
\newcommand{\reportauthor}{张三}                                 % 姓名
\newcommand{\reportid}{202XXXXXXXX}                              % 学号
```

### 2. 撰写正文

按章节填写内容，每个章节均有写作提示：

| 章节 | 内容 | 建议篇幅 |
|------|------|----------|
| §1 研究动机 | 问题背景、研究意义 | 约 0.5 页 |
| §2 核心方法原理 | 数学表达、结构图、关键直觉 | 约 2 页 |
| §3 代表性论文分析 | 精读 2-3 篇论文 | 约 2 页 |
| §4 应用场景 | 实际/潜在应用案例 | 约 1 页 |
| §5 结论 | 独立判断、局限、改进方向 | 约 1 页 |

### 3. 参考文献

在 `refs.bib` 中添加参考文献条目，正文中使用 `~\cite{key}` 进行引用。

### 4. AI 使用声明

在声明部分，勾选你实际使用的 AI 辅助项目（将 `\(\square\)` 改为 `\(\checkmark\)`）。

## 扩展功能

模板已加载 `amsmath`、`booktabs`、`graphicx`、`float`、`multirow` 等常用宏包，可直接使用数学公式、三线表、图片插入等功能。如需额外功能，在导言区添加对应宏包即可：

| 功能 | 添加宏包 |
|------|----------|
| 伪代码 | `\usepackage{algorithm}` + `\usepackage{algorithmic}` |
| 代码高亮 | `\usepackage{listings}` |
| 子图（并排图） | `\usepackage{subcaption}` |
| 跨页长表格 | `\usepackage{longtable}` |

## 系统要求

- TeX 发行版：TeX Live 2020+ 或 MiKTeX
- 编译器：XeLaTeX

## License

本模板仅供课程教学使用。
