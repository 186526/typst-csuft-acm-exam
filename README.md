# csuft-acm-exam

中南林业科技大学 ACM 新生赛的 Typst 排版模板，用于生成试题册与题解册 PDF。

## 效果

![封面](thumbnail.png)

## 快速开始

需要 [Typst CLI](https://github.com/typst/typst) 0.15 或更新版本，使用 `make` 还需要 GNU Make。

模板依赖字体：正文 Noto Serif CJK SC、标题 Sarasa Gothic SC、等距内容 Sarasa Mono SC、西文 Libertinus Serif。运行 `typst fonts` 查看已识别字体，缺少字体时 Typst 会警告并回退，可能影响分页。

用模板初始化一个新项目。模板尚未发布到 Typst Universe，`typst init` 需要先读取本机包目录，因此先克隆仓库并安装：

```bash
git clone https://github.com/186526/typst-csuft-acm-exam
cd typst-csuft-acm-exam
make install
```

`make install` 把仓库软链到 Typst 的包目录，之后在本机任意位置都能按包名使用模板。然后：

```bash
typst init @preview/csuft-acm-exam:0.1.0 my-contest
cd my-contest
typst compile main.typ
```

会得到这样的结构：

```text
main.typ            试题册入口
solutions.typ       题解册入口
problems/           每题一个文件，放题面
solutions/          每题一个文件，放题解
solves/code/        题解引用的参考代码
images/             题面插图
```

## 写一道题

每道题一个文件，开头的 `#problem(...)` 写上编号、名称与时限，正文写在方括号里。

```typ
#import "@preview/csuft-acm-exam:0.1.0": *

#problem(id: "A", name: "两数之和")[
  给定两个整数 $a$ 和 $b$，求它们的和。

  #problem-section("输入格式")
  一行两个整数 $a, b$。

  #problem-section("输出格式")
  输出一个整数，表示 $a + b$。

  #sample-box("1 2", "3")

  #note-box[
    答案可能超出 32 位整数范围。
  ]
]
```

时限与内存默认取 `main.typ` 中 `exam(...)` 的设置，个别题目需要不同限制时直接写在 `#problem` 里：

```typ
#problem(id: "J", name: "天天打卡", time-limit: "2.0s", memory-limit: "512MB")[
  ...
]
```

编号与名称只需在题目文件里写一次，封面题目列表与总页数自动统计，不要在入口文件里重复登记。

样例有两个参数，依次是标准输入与标准输出。单行样例直接写字符串；多行样例用三反引号代码块，按原文排版：

```typ
#sample-box("1 2", "3")

#sample-box(
  ```
  3
  2
  1 1
  ```,
  ```
  小香
  小香
  ```,
)
```

左右两栏逐行对齐，所以样例格式和真实数据保持一致即可，不需要手工补空格。

## 写一篇题解

题解与题面用同一套区块，把「输入格式」换成「思路」「复杂度」等小节，最后嵌入参考代码：

```typ
#import "@preview/csuft-acm-exam:0.1.0": *

#problem(id: "A", name: "两数之和")[
  考点：整数读入、溢出处理。

  #problem-section("思路")
  直接相加，用 `long long` 保存结果。

  #problem-section("复杂度")
  时间复杂度 $O(1)$，空间复杂度 $O(1)$。

  #problem-section("参考代码")
  #code-block(read("../solves/code/A.cpp"))
]
```

`read()` 的路径以题解文件为基准，所以从 `solutions/` 出发写 `../solves/code/`。

## 插图

图片路径要写成 `path(...)`：

```typ
#problem-figure(path("../images/graph.png"), width: 40%)
```

`path()` 让 Typst 以**题目文件所在目录**为基准解析路径。直接写字符串 `"../images/graph.png"` 会以模板包内部目录为基准，找不到你的图片。

## 版式参数

`exam(...)` 接收文档级参数；`theme` 字典用于覆盖默认字体、字号、行距与颜色，只写要改的键，其余沿用默认值。

```typ
#show: exam.with(
  title: "2026 届第一次新生赛暨集训队选拔赛",
  subtitle: "正式赛",
  org: "中南林业科技大学 ACM 编程爱好者协会",
  location: "中南林业科技大学",
  date: "2026 年 11 月 14 日",
  short-date: "2026/11/14",
  time-limit: "1.0s",
  memory-limit: "256MB",
  theme: (hei: ("Source Han Sans SC",)),
)
```

| 参数                          | 说明                                        |
| ----------------------------- | ------------------------------------------- |
| `title` / `subtitle`          | 赛事名称与文档类型，显示在封面与页眉        |
| `org` / `location`            | 主办方与地点                                |
| `date` / `short-date`         | 封面日期与页眉日期                          |
| `cover-heading`               | 封面题目列表的标题                          |
| `cover-note`                  | 封面说明；`auto` 使用默认的题数与页数提示   |
| `time-limit` / `memory-limit` | 全卷默认限制                                |
| `theme`                       | 覆盖 `default-theme` 中的排版参数           |
| `labels`                      | 覆盖界面文案，例如把「题目」换成「Problem」 |

可用的主题键见 [`src/config.typ`](src/config.typ) 中的 `default-theme`。写入不存在的键会直接报错并提示。

## 仓库结构

```text
lib.typ             包入口，再导出下列函数
typst.toml          包元数据与 typst init 模板信息
LICENSE             MIT 许可证
thumbnail.png       封面预览图
src/config.typ      默认主题参数与文档级状态
src/text.typ        中西文混排的标题字体
src/book.typ        页面、页眉页脚、正文样式与封面
src/problem.typ     题目环境与题面区块
src/sample.typ      样例表与参考代码框
template/           typst init 用的起步脚手架
```

## 构建与校验

```bash
make                       # 编译 template/ 下的试题册与题解册，输出到 build/
make check                 # 用 typst init 生成独立项目并编译，校验包可分发
make install               # 把仓库软链到本机包目录，typst init 才能按包名使用
make uninstall             # 删除上一步的软链
make clean                 # 删除 build/ 下的生成文件
```

## 许可

MIT
