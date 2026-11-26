// 试题册入口。套用模板后，按顺序引入题目文件即可。
//
// 每题的文件里自带编号、名称与时限；封面题目列表和页数统计会自动生成，
// 不需要在这里重复登记。
#import "@preview/csuft-acm-exam:0.1.0": *

#show: exam.with(
  title: "2026 届第一次新生赛暨集训队选拔赛",
  subtitle: "正式赛",
  org: "中南林业科技大学 ACM 编程爱好者协会",
  location: "中南林业科技大学",
  date: "2026 年 11 月 14 日",
  short-date: "2026/11/14",
  // 全卷默认时限与内存；个别题目在自己的 #problem(...) 里覆盖即可
  time-limit: "1.0s",
  memory-limit: "256MB",
)

#include "problems/problem_a.typ"
#include "problems/problem_b.typ"
