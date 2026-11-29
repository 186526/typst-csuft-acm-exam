// 题目环境与题面常用区块。

#import "config.typ": book-config, problem-list
#import "text.typ": hei

// 一题的环境。id 与 name 会同时写入封面题目列表，不必在文档入口重复登记。
// 时限与内存默认取 exam() 的设置，个别题目直接覆盖即可。
#let problem(id: "A", name: "", time-limit: auto, memory-limit: auto, body) = {
  pagebreak(weak: true)

  context {
    let loc = here()
    let config = book-config.get()
    let theme = config.theme
    let labels = config.labels
    let time-limit = if time-limit == auto { config.time-limit } else { time-limit }
    let memory-limit = if memory-limit == auto { config.memory-limit } else { memory-limit }

    problem-list.update(list => list + ((id: id, name: name, location: loc),))

    block(above: 0pt, below: 1.4em)[
      #set par(first-line-indent: 0em, spacing: 0em, leading: 0.85em)
      #stack(
        dir: ttb,
        hei(labels.problem + " " + id + ". " + name, size: 17pt, theme: theme),
        v(10pt),
        text(size: 9pt, fill: theme.color-meta-text)[
          #labels.time-limit：#time-limit #h(1.4em) #labels.memory-limit：#memory-limit
        ],
        v(7pt),
        line(length: 100%, stroke: 0.4pt + luma(210)),
      )
    ]
  }

  body
}

// 小节标题：输入格式、输出格式等。
#let problem-section(title) = context {
  let theme = book-config.get().theme
  block(above: 1.6em, below: 1.6em, sticky: true)[
    #set par(first-line-indent: 0em, spacing: 0.9em, leading: 0.9em)
    #hei(title, size: 14pt, theme: theme)
  ]
}

// 题面插图。路径写成 path("images/x.png")，才按调用文件所在目录解析；
// 直接传字符串会按模板文件所在目录解析，只适用于包内自带的图。
#let problem-figure(path, width: 52%) = block(
  width: 100%,
  above: 1.1em,
  below: 1.1em,
  breakable: false,
)[
  #set par(first-line-indent: 0em)
  #align(center)[#image(path, width: width)]
]

// 说明 / 备注区块
#let note-box(title: "说明", breakable: true, body) = [
  #problem-section(title)
  #block(breakable: breakable)[#v(0pt)#body]
]
