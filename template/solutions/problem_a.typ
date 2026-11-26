// 一篇题解。结构与题面相同，把「输入格式」换成「思路」「复杂度」等小节，
// 最后用 code-block 嵌入参考代码。
//
// read() 的路径以本文件为基准，所以从 solutions/ 出发要写 ../solves/code/。
#import "@preview/csuft-acm-exam:0.1.0": *

#problem(id: "A", name: "两数之和")[
  考点：整数读入、溢出处理。

  #problem-section("思路")
  直接读入 $a$ 与 $b$ 后相加并输出。数据范围给到 $10^9$，两数之和可能超过
  32 位有符号整数的上限，因此用 `long long` 保存。

  #problem-section("复杂度")
  时间复杂度 $O(1)$，空间复杂度 $O(1)$。

  #problem-section("参考代码")
  #code-block(read("../solves/code/A.cpp"))
]
