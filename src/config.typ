// 文档级配置：默认主题参数，以及 exam() 与题目环境之间传递配置的状态。

// 主题参数。exam(theme: (...)) 只需写出要改的键，其余沿用这里的值。
// 想恢复默认排版时，改这里而不是改模板代码。
#let default-theme = (
  // 字体。song 用于正文，heading 是小节标题在 ctyp 里的字体，
  // hei 是 hei() 使用的汉字字体族，按顺序回退。
  song: "Noto Serif CJK SC",
  heading: "Sarasa Gothic SC",
  hei: ("FandolHei", "Noto Sans CJK SC"),
  mono: "Sarasa Mono SC",
  mono-fallback: "Sarasa Term SC",
  latin-serif: "Libertinus Serif",
  latin-sans: "Noto Sans CJK SC",

  // 正文网格：字号、基线距离、段间距与首行缩进。
  // Typst 的实际基线距离 = 字体固有高度 + par.leading，故 leading 取行距的增量部分。
  body-size: 10pt,
  leading: 1.11em,
  paragraph-spacing: 1.40em,
  indent: 2em,

  // 颜色
  color-rule: rgb("#333333"), // 页眉横线
  color-border: rgb("#b4b4b4"), // 样例表格边框
  color-fill: rgb("#f6f7f9"), // 时限栏底色
  color-cover-border: rgb("#9aa0a6"), // 封面题目列表边框
  color-meta-border: rgb("#a8a8a8"), // 时限栏边框
  color-meta-text: rgb("#444444"), // 时限栏文字
  color-sample-head: rgb("#eef2f6"), // 样例表头底色
  color-code-fill: rgb("#f8f9fa"), // 参考代码底色
  color-code-border: rgb("#e1e4e8"), // 参考代码边框
)

// 当前文档的配置，由 exam() 写入。
#let book-config = state("csuft-acm-exam/config", (
  theme: default-theme,
  labels: (:),
  time-limit: "1.0s",
  memory-limit: "256MB",
))

// 封面题目列表，由 problem() 按文档顺序追加。
#let problem-list = state("csuft-acm-exam/problems", ())

// 把默认主题与文档覆盖项合并成完整主题。
#let resolve-theme(overrides) = {
  let theme = default-theme
  for (key, value) in overrides {
    if key not in default-theme {
      panic("未知的主题参数 " + repr(key) + "，可用参数见 default-theme")
    }
    theme.insert(key, value)
  }
  theme
}

// 读取当前生效的主题。只能在 context 中调用。
#let theme-now() = resolve-theme(book-config.get().theme)
