// 多元分析方法的组织框架：数据变换—变量变换—距离选择（手写 CeTZ 示意图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8.4cm, height: 10.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 8.4 / 2002
#let box(u, x0, y0, x1, y1, fill, body, size: 13pt) = {
  draw.rect(P(u, x0, y0), P(u, x1, y1), fill: fill, stroke: 1.4pt + rgb("#555555"), radius: 14pt * u)
  txt(u, (x0 + x1) / 2, (y0 + y1) / 2, body, size: size)
}
#context canvas({
  bg(u, 2002, 2391)
  // 顶部：数据矩阵
  box(u, 660, 250, 1280, 470, rgb("#F4B183"), [DATA#linebreak()Species × Variables], size: 18pt)
  // 三条下行箭头
  arw(u, 820, 480, 440, 640, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  arw(u, 970, 480, 960, 640, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  arw(u, 1120, 480, 1520, 640, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  // 第二层：三类变换
  box(u, 220, 650, 660, 830, rgb("#BDD7EE"), [Change of Data#linebreak()Center / Scale], size: 15pt)
  box(u, 760, 650, 1190, 830, rgb("#C6E0B4"), [Change of Variables#linebreak()Select / Weight], size: 15pt)
  box(u, 1290, 650, 1760, 830, rgb("#FFD966"), [Change of Distance#linebreak()Metrics], size: 15pt)
  // 再下行箭头
  arw(u, 440, 840, 440, 960, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  arw(u, 970, 840, 970, 960, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  arw(u, 1520, 840, 1520, 960, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  // 第三层：具体选项
  box(u, 220, 970, 660, 1140, rgb("#DEEBF7"), [Standardize#linebreak()Log / Center], size: 14pt)
  box(u, 760, 970, 1190, 1140, rgb("#E2F0D9"), [Select variables#linebreak()Ordination axes], size: 14pt)
  box(u, 1290, 970, 1760, 1140, rgb("#FFF2CC"), [Euclidean#linebreak()Chi-square / Hellinger], size: 14pt)
  // 汇合到“Choice”菱形
  pl(u, ((440, 1150), (440, 1240), (1000, 1240)), stroke: 1.4pt + rgb("#555555"))
  pl(u, ((970, 1150), (970, 1240)), stroke: 1.4pt + rgb("#555555"))
  pl(u, ((1520, 1150), (1520, 1240), (1000, 1240)), stroke: 1.4pt + rgb("#555555"))
  let cx = 1000; let cy = 1400; let dx = 230; let dy = 130
  draw.line(..((cx, cy - dy), (cx + dx, cy), (cx, cy + dy), (cx - dx, cy)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#F8CBAD"), stroke: 1.6pt + rgb("#555555"))
  txt(u, cx, cy, "Choice", size: 18pt)
  // 底部：三种排序方法
  arw(u, 820, 1500, 470, 1640, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  arw(u, 1000, 1540, 1000, 1640, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  arw(u, 1180, 1500, 1530, 1640, stroke: 1.6pt + rgb("#555555"), fill: rgb("#555555"), scale: 0.6)
  box(u, 180, 1650, 740, 1810, rgb("#FCE4D6"), "PCA / PCoA", size: 17pt)
  box(u, 800, 1650, 1200, 1810, rgb("#E2F0D9"), "CA", size: 17pt)
  box(u, 1260, 1650, 1840, 1810, rgb("#DDEBF7"), "MDS", size: 17pt)
  // 底部说明：三组双标图示意（坐标轴与散点）
  for (px, label, col) in ((420, "PCA", "#F4B183"), (1000, "CA", "#A9D18E"), (1560, "MDS", "#9DC3E6")) {
    ln(u, px - 110, 2220, px + 130, 2060, stroke: 1.2pt + rgb("#777777"))
    ln(u, px - 110, 2060, px + 130, 2220, stroke: 1.2pt + rgb("#777777"))
    txt(u, px, 2250, label, size: 15pt)
    for i in range(0, 18) {
      let a = 2 * calc.pi * rnd(i, seed: 5); let rr = 70 * rnd(i, seed: 7)
      dot(u, px + rr * calc.cos(a), 2140 + rr * calc.sin(a) * 0.7, r: 5, fill: rgb(col))
    }
  }
})
