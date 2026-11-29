// 样例输入输出与参考代码区块。

#import "config.typ": book-config
#import "text.typ": hei

// 样例内容：接受字符串，也接受直接写出的三反引号代码块。
// 后者让多行样例按原文排版，不必把整组数据挤成一行 \n。
#let sample-text(body) = {
  let text = if body == none {
    ""
  } else if type(body) == str {
    body
  } else if type(body) == content and body.func() == raw {
    body.text
  } else {
    panic("sample-box 的内容只接受字符串或三反引号代码块")
  }
  if text == "" { " " } else { text }
}

// 样例表格（ICPC 经典双栏），标题做成贴在表格左上角的标签页。
#let sample-box(input-content, output-content, title: none) = context {
  let theme = book-config.get().theme
  block(above: 1.9em, below: 0.7em)[
    #set par(first-line-indent: 0em, spacing: 0.9em)
    #if title != none {
      block(above: 0pt, below: 0.85em, sticky: true)[
        #hei(title, size: 11.5pt, theme: theme)
      ]
    }
    #block(breakable: false)[
      #table(
        columns: (1fr, 1fr),
        stroke: 0.6pt + theme.color-border,
        fill: (x, y) => if y == 0 { theme.color-sample-head } else { rgb("#ffffff") },
        align: (left + top, left + top),
        inset: (x: 10pt, y: 6pt),
        table.header(
          text(weight: "bold", size: 9.5pt, font: (theme.mono, theme.mono-fallback))[standard input],
          text(weight: "bold", size: 9.5pt, font: (theme.mono, theme.mono-fallback))[standard output],
        ),
        raw(lang: "text", block: true, sample-text(input-content)),
        raw(lang: "text", block: true, sample-text(output-content)),
      )
    ]
  ]
}

// 题解参考代码框，允许跨页。
#let code-block(body, lang: "cpp") = context {
  let theme = book-config.get().theme
  block(
    width: 100%,
    breakable: true,
    fill: theme.color-code-fill,
    stroke: 0.4pt + theme.color-code-border,
    inset: (x: 10pt, y: 8pt),
    radius: 2pt,
    above: 0.8em,
    below: 0.8em,
  )[
    #set par(first-line-indent: 0em, leading: 0.7em)
    #set text(size: 8.5pt)
    #raw(body, lang: lang, block: true)
  ]
}
