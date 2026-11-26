// 模板入口。用户文档只需 #import "@preview/csuft-acm-exam:0.1.0": *。

#import "src/config.typ": default-theme
#import "src/book.typ": exam, default-labels
#import "src/problem.typ": problem, problem-section, problem-figure, note-box
#import "src/sample.typ": sample-box, code-block

// 正文字体族。题目内容需要显式指定字体（例如在居中块里强调某段文字）时用它，
// 与 ctyp 分配给正文的字体一致。
#let font-body = (default-theme.song,)
