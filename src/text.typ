// 中西文混排的标题字体工具。

#import "config.typ": default-theme

// 把字符串切成连续 ASCII 与非 ASCII 片段。
#let split-script(s) = {
  let runs = ()
  let buf = ""
  let cur = none
  for c in s.clusters() {
    let a = c.to-unicode() < 128
    if cur == none { cur = a }
    if a == cur { buf += c } else { runs.push((cur, buf)); buf = c; cur = a }
  }
  if buf != "" { runs.push((cur, buf)) }
  runs
}

// 标题文字：汉字用 hei 字体族，ASCII 用无衬线西文。
// 西文按 0.94 倍字号排，让大写字母高度与汉字高度相称。
#let hei(s, size: none, weight: "bold", theme: default-theme) = {
  let args = if size == none { (weight: weight) } else { (size: size, weight: weight) }
  let latin-args = if size == none { (weight: weight) } else {
    (size: size * 0.94, weight: weight)
  }
  split-script(s)
    .map(((is-ascii, t)) => if is-ascii {
      text(font: theme.latin-sans, ..latin-args)[#t]
    } else {
      text(font: theme.hei, ..args)[#t]
    })
    .join()
}
