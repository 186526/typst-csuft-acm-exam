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

  book-config.update(cfg => (
    theme: theme,
    labels: labels,
    time-limit: time-limit,
    memory-limit: memory-limit,
  ))

  set document(title: title + " - " + subtitle, author: org)

  set page(
    paper: "a4",
    margin: (x: 2.45cm, top: 2.6cm, bottom: 2.5cm),
    header: context {
      if here().page() > 1 {
        block(width: 100%)[
          #set par(first-line-indent: 0em, spacing: 0em, leading: 1em)
          #align(center)[
            #hei(title + " - " + subtitle, size: 10.5pt, weight: "regular", theme: theme)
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

  // --- 封面 ---
  align(center)[
    #set par(first-line-indent: 0em, leading: 1.15em, spacing: 1.15em)
    #set text(font: theme.song)

    #v(1.25cm)
    #text(size: 18pt, weight: "bold")[#org]

    #v(0.95cm)
    #text(size: 21pt, weight: "bold")[#title]

    #v(0.6cm)
    #text(size: 20pt)[#subtitle]

    #v(0.9cm)
    #block(
      width: 64%,
      stroke: 0.6pt + theme.color-cover-border,
      inset: (x: 18pt, y: 11pt),
      radius: 2pt,
    )[
      #set par(first-line-indent: 0em, spacing: 0.5em)
      #align(center)[#text(size: 13pt, weight: "bold")[#cover-heading]]
      #v(0.4cm)
      #align(center)[
        #context {
          let problems = problem-list.final()
          table(
            columns: (1.2cm, auto),
            stroke: none,
            align: (center + horizon, left + horizon),
            row-gutter: 5.5pt,
            ..problems.map(p => (
              link(p.location, text(weight: "bold", size: 10.5pt)[#p.id]),
              link(p.location, text(size: 10.5pt)[#p.name]),
            )).flatten(),
          )
        }
      ]
    ]

    #v(0.8cm)
    #context {
      let total-pages = counter(page).final().at(0)
      let count = problem-list.final().len()
      text(size: 11pt)[
        #if cover-note == auto { (labels.cover-count)(count, total-pages) } else { cover-note }
      ]
    }

    #v(0.5cm)
    #text(size: 11pt)[#date]
  ]

  pagebreak()
  body
}
