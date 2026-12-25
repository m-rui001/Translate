// 图 A.1 Anaconda 安装程序下载页面（Windows / MacOS / Linux 三栏）。
// 浅青底色，顶部标题，三栏各含系统名、系统标志、Python 3.8 与安装包链接。
#set page(width: 15cm, height: 5.29cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1199
#let Hpx = 423
#let u = 15cm / Wpx

#let c-bg = rgb("#dcf0ef")
#let c-dark = rgb("#0a2629")
#let c-gray = rgb("#a2b0bb")
#let c-link = rgb("#0b6fa4")
#let afont = ("Arial", "Noto Sans SC")

// 链接文字（左对齐）
#let link(x, y, body, size: 6.4pt) = lbl(x, y, body, size: size, fill: c-link, anchor: "west", font: afont)
// 栏标题
#let head(x, y, body) = lbl(x, y, body, size: 8.3pt, fill: c-dark, anchor: "west", font: afont, weight: "bold")

#context canvas(length: u, {
  // 页面浅青色底板
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: c-bg, stroke: none)

  // 页面标题（居中）
  lbl(610, 44, [Anaconda 安装包], size: 16pt, fill: c-dark, font: afont)

  // ---------- 第一栏：Windows ----------
  head(24, 187, [Windows])
  // Windows 四格透视标志
  let wc = rgb("#161616")
  poly(((142, 176), (153, 175), (153, 185), (142, 186)), fill: wc, stroke-color: none)
  poly(((155, 174), (167, 172), (167, 184), (155, 185)), fill: wc, stroke-color: none)
  poly(((142, 188), (153, 188), (153, 197), (142, 198)), fill: wc, stroke-color: none)
  poly(((155, 187), (167, 186), (167, 198), (155, 197)), fill: wc, stroke-color: none)

  lbl(24, 278, [Python 3.8], size: 6pt, fill: c-gray, anchor: "west", font: afont)
  link(24, 310, [64 位图形界面安装程序 (457 MB)])
  link(24, 354, [32 位图形界面安装程序 (403 MB)])

  // ---------- 第二栏：MacOS ----------
  head(429, 187, [MacOS])
  // 苹果标志（带缺口、叶片与果柄）
  circ(530, 191, 13.5, fill: wc, stroke-color: none)
  circ(544, 187, 7.5, fill: c-bg, stroke-color: none)   // 右侧缺口
  circ(531, 178, 3.5, fill: c-bg, stroke-color: none)   // 顶部凹口
  poly(((533, 176), (539, 169), (543, 171), (537, 178)), fill: wc, stroke-color: none) // 叶片
  seg(530, 176, 529, 167, color: wc, thick: 1.1pt)

  lbl(429, 278, [Python 3.8], size: 6pt, fill: c-gray, anchor: "west", font: afont)
  link(429, 310, [64 位图形界面安装程序 (435 MB)])
  link(429, 354, [64 位命令行安装程序 (428 MB)])

  // ---------- 第三栏：Linux ----------
  head(834, 187, [Linux])
  // Tux 企鹅（简化：黑身、白腹、橙喙与脚）
  let pc = rgb("#171717")
  oval(913, 192, 12, 10, fill: pc, stroke-color: none)
  oval(913, 180, 8.5, 7, fill: pc, stroke-color: none)
  oval(913, 194, 7.5, 7.5, fill: rgb("#f4f4f0"), stroke-color: none)
  oval(909, 179, 1.8, 2.2, fill: rgb("#f4f4f0"), stroke-color: none)
  oval(917, 179, 1.8, 2.2, fill: rgb("#f4f4f0"), stroke-color: none)
  poly(((909, 182), (917, 182), (913, 186)), fill: rgb("#e8a33a"), stroke-color: none)
  oval(904, 201, 5, 2, fill: rgb("#e8a33a"), stroke-color: none)
  oval(922, 201, 5, 2, fill: rgb("#e8a33a"), stroke-color: none)

  lbl(834, 278, [Python 3.8], size: 6pt, fill: c-gray, anchor: "west", font: afont)
  link(834, 310, [64 位 (x86) 安装程序 (529 MB)])
  link(834, 354, [64-Bit (Power8 and Power9) Installer (279])
  link(834, 381, [MB)])
})
