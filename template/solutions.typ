// 题解册入口。与试题册共用同一套题目环境，只是封面说明替换为题解册措辞。
//
// cover-note 传 auto 时显示默认的「本试题册共 N 题」提示；题解册通常改写它。
#import "@preview/csuft-acm-exam:0.1.0": *

#show: exam.with(
  title: "2026 届第一次新生赛暨集训队选拔赛",
  subtitle: "题解",
  org: "中南林业科技大学 ACM 编程爱好者协会",
  location: "中南林业科技大学",
  date: "2026 年 11 月 14 日",
  short-date: "2026/11/14",
  cover-note: [
    本题解册对应本次比赛 A、B 两题，参考代码见 `solves/code` 目录。
  ],
)

#include "solutions/problem_a.typ"
#include "solutions/problem_b.typ"
