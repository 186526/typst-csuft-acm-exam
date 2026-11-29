// 试题册外壳：页面、页眉页脚、正文样式与封面。

#import "@preview/ctyp:0.3.2": ctyp

#import "config.typ": resolve-theme, book-config, problem-list
#import "text.typ": hei

// 封面与页脚文案，可整体替换，也可只覆盖其中几项。
#let default-labels = (
  problem: "题目",
  time-limit: "时限",
  memory-limit: "内存",
  page: (current, total) => "第 " + str(current) + " 页，共 " + str(total) + " 页",
  cover-count: (count, pages) => [
    本试题册共 #count 题，#pages 页。\
    如果您的试题册不完整，请立即通知志愿者。
  ],
)

// 把 ctyp 配置成主题指定的字体组合。
#let make-ctyp(theme) = ctyp(
  fontset-cjk: (
    family: (
      song: (name: theme.song, variants: ("bold",)),
      hei: (name: theme.heading, variants: ("bold",)),
      mono: (name: theme.mono),
    ),
    map: (
      text: (cjk: "song", latin: "serif"),
      strong: (cjk: "song:bold", latin: "serif"),
      emph: (cjk: "song", latin: "serif"),
      raw: (cjk: "mono", latin: "mono"),
      heading: (cjk: "hei:bold", latin: "serif"),
      title: (cjk: "song:bold", latin: "serif"),
    ),
  ),
  font-latin: (serif: theme.latin-serif, mono: theme.mono),
  reset-strong-delta: 0,
  fix-first-line-indent: false,
  fix-list-enum: false,
)

// 整个文档的入口。用 #show: exam.with(...) 套住正文。
#let exam(
  title: "",
  subtitle: "",
  org: "",
  location: "",
  date: "",
  short-date: "",
  logo: none,
  logo-height: 2.2cm,
  cover-heading: "题目列表",
  cover-note: auto,
  time-limit: "1.0s",
  memory-limit: "256MB",
  theme: (:),
  labels: (:),
  body,
) = {
  let theme = resolve-theme(theme)
  let labels = {
    let merged = default-labels
    for (key, value) in labels { merged.insert(key, value) }
    merged
  }
  let (ctypset, cjk) = make-ctyp(theme)

  // 将可能包含手动换行的字符串/数组规范为单行纯文本（用于 PDF 元数据与页眉）
  // 以及多行居中内容（用于封面展示）。
  let to-plain(val, sep: "") = {
    if type(val) == array {
      val.join(sep)
    } else if type(val) == str {
      val.replace("\n", sep)
    } else {
      ""
    }
  }
  let to-lines(val) = {
    if type(val) == array {
      val.join(linebreak())
    } else if type(val) == str {
      val.split("\n").join(linebreak())
    } else {
      val
    }
  }

  let plain-title = to-plain(title, sep: "")
  let plain-org = to-plain(org, sep: " ")

  book-config.update(cfg => (
    theme: theme,
    labels: labels,
    time-limit: time-limit,
    memory-limit: memory-limit,
  ))

  set document(title: plain-title + " - " + subtitle, author: plain-org)

  set page(
    paper: "a4",
    margin: (x: 2.45cm, top: 2.6cm, bottom: 2.5cm),
    header: context {
      if here().page() > 1 {
        block(width: 100%)[
          #set par(first-line-indent: 0em, spacing: 0em, leading: 1em)
          #align(center)[
            #hei(plain-title + " - " + subtitle, size: 10.5pt, weight: "regular", theme: theme)
            #linebreak()
            #hei(location + "，" + short-date, size: 10.5pt, weight: "regular", theme: theme)
          ]
          #v(6pt)
          #line(length: 100%, stroke: 0.4pt + theme.color-rule)
        ]
      }
    },
    footer: context {
      if here().page() > 1 {
        let total-pages = counter(page).final().at(0)
        align(center)[
          #set par(first-line-indent: 0em, spacing: 0em)
          #hei(
            (labels.page)(here().page(), total-pages),
            size: 10pt,
            weight: "regular",
            theme: theme,
          )
        ]
      }
    },
  )

  show: ctypset

  set text(size: theme.body-size, lang: "zh", region: "cn", cjk-latin-spacing: none)
  set par(
    justify: true,
    leading: theme.leading,
    spacing: theme.paragraph-spacing,
    first-line-indent: (amount: theme.indent, all: true),
  )

  // 标题、列表、表格与插图不参与首行缩进
  show heading: set par(first-line-indent: 0em, leading: 0.9em, spacing: 0.9em)
  show heading: set text(font: theme.hei)
  show list: set par(first-line-indent: 0em)
  show enum: set par(first-line-indent: 0em)
  show table: set par(first-line-indent: 0em)
  show math.equation.where(block: true): set par(first-line-indent: 0em)

  // 列表：与正文同缩进，条目内行距与正文一致，条目之间保持一行基线距离
  set list(indent: theme.indent, body-indent: 0.9em, spacing: 1.32em, marker: text("•"))
  set enum(indent: theme.indent, body-indent: 0.9em, spacing: 1.32em)
  show list: set block(above: theme.paragraph-spacing, below: theme.paragraph-spacing)
  show enum: set block(above: theme.paragraph-spacing, below: theme.paragraph-spacing)

  show raw: set text(
    font: (theme.mono, theme.mono-fallback),
    size: 9.5pt,
    cjk-latin-spacing: none,
  )

  // --- 封面（保留原卡片式目录特色，严格单页）---
  block(width: 100%, height: 100%, breakable: false)[
    #set align(center)
    #set par(first-line-indent: 0em, leading: 0.9em, spacing: 0.9em)
    #set text(font: theme.song)

    #v(0.3fr)

    #if logo != none {
      if type(logo) == content {
        logo
      } else {
        image(logo, height: logo-height)
      }
      v(0.55cm)
    }

    #if plain-org != "" {
      block(above: 0pt, below: 0pt)[
        #set par(leading: 0.7em)
        #text(size: 12.5pt, fill: luma(50))[#to-lines(org)]
      ]
      v(0.55cm)
    }

    #block(above: 0pt, below: 0pt)[
      #set par(leading: 0.8em)
      #text(size: 19.5pt, weight: "bold")[#to-lines(title)]
    ]

    #v(0.45cm)
    #text(size: 15pt, fill: luma(40))[#subtitle]

    #v(0.75cm)
    #block(
      width: 74%,
      stroke: 0.6pt + theme.color-cover-border,
      inset: (x: 18pt, y: 12pt),
      radius: 2pt,
    )[
      #set par(first-line-indent: 0em, spacing: 0.5em)
      #align(center)[#text(size: 12.5pt, weight: "bold")[#cover-heading]]
      #v(0.35cm)
      #align(center)[
        #context {
          let problems = problem-list.final()
          let row-gap = if problems.len() > 14 { 3.5pt } else { 5pt }
          table(
            columns: (1.1cm, auto),
            stroke: none,
            align: (center + horizon, left + horizon),
            row-gutter: row-gap,
            ..problems.map(p => (
              link(p.location, text(weight: "bold", size: 10.5pt)[#p.id]),
              link(p.location, text(size: 10.5pt)[#p.name]),
            )).flatten(),
          )
        }
      ]
    ]

    #v(1fr)
    #context {
      let total-pages = counter(page).final().at(0)
      let count = problem-list.final().len()
      text(size: 10.5pt, fill: luma(60))[
        #if cover-note == auto { (labels.cover-count)(count, total-pages) } else { cover-note }
      ]
    }

    #if date != "" {
      v(0.35cm)
      text(size: 10.5pt, fill: luma(60))[#date]
    }
    #v(0.25fr)
  ]

  pagebreak()
  body
}
