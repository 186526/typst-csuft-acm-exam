#import "@preview/csuft-acm-exam:0.1.0": *

#problem(id: "B", name: "矩形面积")[
  考点：读入与乘法、溢出处理。

  #problem-section("思路")
  读入 $a$ 与 $b$ 后直接相乘。两者上限均为 $10^4$，乘积最大 $10^8$，仍在 32 位范围内，
  但沿用 `long long` 可以避免以后调整范围时出错。

  #problem-section("复杂度")
  时间复杂度 $O(1)$，空间复杂度 $O(1)$。

  #problem-section("参考代码")
  #code-block(read("../solves/code/B.cpp"))
]
