// ============================================================
// 练习题图(p240 第 1 题)-- 2006-2008 年 Facebook 态度调查评分表
// 表格:Year of survey | F | 2006 Mean/Std. Dev. | 2007 Mean/Std. Dev. |
// 2008 Mean/Std. Dev.,共 9 条态度陈述与带 1/2 上标显著性标记的均值。
// 原图:figures/fig_ex_p240_1.png(1405×695 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1405
#let H = 695
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 8pt)
#set par(leading: 0.08em)

// 表格列边界(8 列)
#let cx = (12, 658, 762, 858, 952, 1046, 1140, 1236, 1398)
// 行高与 y 边界: 表头两行 + 9 数据行
#let ry = (14, 50, 106) + range(0, 9).map(i => 106 + (i + 1) * 52)

// 居中/左对齐文本工具
#let ctxt(x, y, body, size: 9.5pt, anchor: "center") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, fill: ink, body))
}
// 带上标的数值文本
#let val(x, y, base, sup) = {
  draw.content(P(x, y), anchor: "center",
    text(size: 8.4pt)[#base#super[#sup]])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 底纹:表头行灰色 ----------
  draw.rect(P(cx.at(0), ry.at(0)), P(cx.at(cx.len() - 1), ry.at(1)),
    fill: rgb("#a9a9a9"), stroke: none)

  // ---------- 网格线 ----------
  let line(p1, p2, th: 0.8pt) = draw.line(P(..p1), P(..p2), stroke: (paint: ink, thickness: th))
  // 外框与横线
  line((cx.at(0), ry.at(0)), (cx.at(cx.len() - 1), ry.at(0)), th: 1.2pt)
  line((cx.at(0), ry.at(ry.len() - 1)), (cx.at(cx.len() - 1), ry.at(ry.len() - 1)), th: 1.2pt)
  // 顶部两行横线:ry[1] 只在第 1..2 列间(Year 单元格跨两行)
  line((cx.at(1), ry.at(1)), (cx.at(cx.len() - 1), ry.at(1)))
  line((cx.at(0), ry.at(2)), (cx.at(cx.len() - 1), ry.at(2)))
  for k in range(3, ry.len()) {
    line((cx.at(0), ry.at(k)), (cx.at(cx.len() - 1), ry.at(k)))
  }
  // 竖线
  line((cx.at(0), ry.at(0)), (cx.at(0), ry.at(ry.len() - 1)), th: 1.2pt)
  line((cx.at(cx.len() - 1), ry.at(0)), (cx.at(cx.len() - 1), ry.at(ry.len() - 1)), th: 1.2pt)
  // 全部列分隔线(第 0 列左边界除外)
  for k in range(1, cx.len()) {
    line((cx.at(k), ry.at(0)), (cx.at(k), ry.at(ry.len() - 1)))
  }

  // ---------- 表头 ----------
  ctxt(cx.at(0) + 10, (ry.at(0) + ry.at(1)) / 2, [Year of survey], size: 8.6pt, anchor: "west")
  // 年份标题(跨两列)
  for (k, yr) in ((2, "2006"), (4, "2007"), (6, "2008")) {
    ctxt((cx.at(k) + cx.at(k + 2)) / 2, (ry.at(0) + ry.at(1)) / 2, yr, size: 8.6pt)
  }
  // 第二行表头: F / Mean / Std. Dev.
  ctxt((cx.at(1) + cx.at(2)) / 2, ry.at(2) - 15, [F], size: 8.0pt)
  for k in (2, 4, 6) {
    ctxt((cx.at(k) + cx.at(k + 1)) / 2, ry.at(2) - 20, [Mean], size: 7.8pt)
    draw.content(P((cx.at(k + 1) + cx.at(k + 2)) / 2, ry.at(2) - 28), anchor: "center",
      align(center, text(size: 7.8pt)[Std. \ Dev.]))
  }

  // ---------- 数据行 ----------
  // 每行: (陈述, F, 06均值, 06标准差, 07均值, 07上标, 07标准差, 08均值, 08上标, 08标准差)
  let rows = (
    ("Facebook is part of my everyday activity", "36.12", "3.12", "1.26", "3.75", "1", "1.11", "3.85", "2", "1.12"),
    ("Facebook has become part of my daily routine", "35.82", "2.96", "1.32", "3.70", "1", "1.16", "3.66", "2", "1.19"),
    ("I am proud to tell people I am on Facebook", "2.90", "3.24", "0.89", "3.40", "1", "0.87", "3.34", "", "0.85"),
    ("Facebook is just a fad", "12.15", "3.14", "1.03", "2.96", "", "1.09", "2.75", "1,2", "1.00"),
    ("I would be sorry if Facebook shut down", "5.21", "3.45", "1.14", "3.69", "1", "1.19", "3.72", "2", "1.34"),
    ("I use Facebook to get useful information", "78.51", "2.55", "1.10", "3.39", "1", "1.02", "3.54", "2", "1.00"),
    ("I use Facebook to find out about things going on at MSU", "56.59", "2.59", "1.08", "3.34", "1", "1.18", "3.51", "2", "1.10"),
    ("My Facebook use has caused me problems", "22.51", "1.67", "0.89", "2.14", "1", "1.10", "2.20", "2", "1.12"),
    ("I spend time on Facebook when I should be doing other things", "9.44", "3.16", "1.15", "3.52", "1", "1.23", "3.54", "2", "1.18"),
  )
  for (i, r) in rows.enumerate() {
    let yc = (ry.at(2 + i) + ry.at(3 + i)) / 2
    // 陈述(左对齐,可能换行)
    draw.content(P(cx.at(0) + 10, yc), anchor: "west",
      block(width: (cx.at(1) - cx.at(0) - 22) * u * 1cm, text(size: 8.2pt, r.at(0))))
    let colx(k) = (cx.at(k) + cx.at(k + 1)) / 2
    ctxt(colx(1), yc, r.at(1), size: 8.4pt)
    ctxt(colx(2), yc, r.at(2), size: 8.4pt)
    ctxt(colx(3), yc, r.at(3), size: 8.4pt)
    // 2007 均值(可能带上标)
    if r.at(5) != "" { val(colx(4), yc, r.at(4), r.at(5)) } else { ctxt(colx(4), yc, r.at(4), size: 8.4pt) }
    ctxt(colx(5), yc, r.at(6), size: 8.4pt)
    // 2008 均值
    if r.at(8) != "" { val(colx(6), yc, r.at(7), r.at(8)) } else { ctxt(colx(6), yc, r.at(7), size: 8.4pt) }
    ctxt(colx(7), yc, r.at(9), size: 8.4pt)
  }

  // ---------- 表注(两行粗体衬线) ----------
  draw.content(P(W / 2, 626), anchor: "center",
    text(size: 8.0pt, weight: "bold")[
      Table 6: Ratings of attitudes towards Facebook. A mean reported with a “1” superscript indicates a significant (p\<.05 or better)
    ])
  draw.content(P(W / 2, 653), anchor: "center",
    text(size: 8.0pt, weight: "bold")[
      difference with the year before. A “2” indicates a significant difference between 2006 and 2008.
    ])
}, length: 1cm)
