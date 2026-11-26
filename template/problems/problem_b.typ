// 带插图的题目示例。
//
// 图片路径写成 path("...")，才会按本文件所在目录解析；
// 直接写字符串会按模板包内目录解析，找不到你的图片。
#import "@preview/csuft-acm-exam:0.1.0": *

#problem(id: "B", name: "矩形面积", time-limit: "2.0s", memory-limit: "512MB")[
  给定一个矩形的长 $a$ 与宽 $b$，求它的面积。

  #problem-figure(path("../images/example.png"), width: 40%)

  #problem-section("输入格式")
  一行两个正整数 $a, b$（$1 <= a, b <= 10^4$）。

  #problem-section("输出格式")
  输出一个整数，表示矩形面积。

  #sample-box("3 4", "12")
]
