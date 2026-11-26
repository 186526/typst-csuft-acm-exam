// 一道题的完整题面。文件开头导入模板包，正文全部写在 #problem[...] 里。
//
// 编号、名称、时限与内存都写在这一行；省略时限或内存时沿用 main.typ 中
// exam(...) 的设置。
#import "@preview/csuft-acm-exam:0.1.0": *

#problem(id: "A", name: "两数之和")[
  给定两个整数 $a$ 和 $b$，求它们的和。

  #problem-section("输入格式")
  一行两个整数 $a, b$（$-10^9 <= a, b <= 10^9$），用空格分隔。

  #problem-section("输出格式")
  输出一个整数，表示 $a + b$。

  #sample-box("1 2", "3")

  #note-box[
    注意答案可能超出 32 位整数范围，请使用 `long long` 保存。
  ]
]
