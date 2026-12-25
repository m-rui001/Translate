// =====================================================================
// 图 12.3 —— 射线束会聚：(a) 振幅按幂律 A ∝ x^{2n} 增长 (b) 焦点 C 与焦距 ξ
// 原图：figures/fig_12.3.png（802×212 px）
//   (a) 左：会聚射线束在 x=x₊ 处的截面与振幅；轴 x
//   (b) 右：射线过焦线 C 后的发散，标注 ξ 与坐标 x、z 方向
// 坐标沿用原图像素（左上原点，y 向下）；曲线用采样折线绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 802
#let H = 212
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  // 轴 x（点划线）
  draw.line(P(10, 77), P(300, 77), stroke: (paint: black, thickness: 1.1pt, dash: (8pt, 4pt, 2pt, 4pt)))
  draw.line(P(300, 77), P(342, 77), stroke: 1.1pt)
  draw.line(P(342, 77), P(328, 71), stroke: 1.1pt)
  draw.line(P(342, 77), P(328, 83), stroke: 1.1pt)
  draw.content(P(352, 77), text(size: 11pt, style: "italic")[x], anchor: "west")

  // 会聚的上/下边界
  let top = ()
  let bot = ()
  for i in range(0, 101) {
    let t = i / 100
    let x = 15 + 285 * t
    let spread = calc.exp(-0.9 * t)
    top.push((x, 77 - 62 * spread - 2 * (1 - spread)))
    bot.push((x, 77 + 62 * spread + 2 * (1 - spread)))
  }
  draw.line(..top.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  draw.line(..bot.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)

  // x = x+ 处竖直虚线
  draw.line(P(64, 28), P(64, 126), stroke: (paint: black, thickness: 1.2pt, dash: (6pt, 4pt)))
  draw.content(P(74, 178), text(size: 11pt)[x = x#sub[+]], anchor: "west")
  draw.content(P(210, 34), text(size: 11.5pt)[A ∝ x#super[2n]], anchor: "center")
  draw.content(P(170, 196), text(size: 12pt)[(a)], anchor: "center")

  // ================= (b) =================
  // 轴 x（向右箭头，在焦点线右侧）
  draw.line(P(760, 120), P(810, 120), stroke: 1.1pt)
  draw.line(P(810, 120), P(796, 114), stroke: 1.1pt)
  draw.line(P(810, 120), P(796, 126), stroke: 1.1pt)
  draw.content(P(820, 120), text(size: 11pt, style: "italic")[x], anchor: "west")
  // 两束射线：交叉于焦点线 C
  draw.line(P(585, 30), P(895, 105), stroke: 1.8pt)
  draw.line(P(585, 98), P(895, 30), stroke: 1.8pt)
  // 焦点线 C（竖线）
  draw.line(P(760, 12), P(760, 160), stroke: 2.2pt)
  draw.content(P(760, 2), text(size: 11pt)[C], anchor: "center")
  // 左侧截面竖直虚线
  draw.line(P(625, 35), P(625, 100), stroke: (paint: black, thickness: 1.2pt, dash: (6pt, 4pt)))
  // 焦距 ξ 双箭头
  draw.line(P(625, 112), P(760, 112), stroke: 1.1pt)
  draw.line(P(625, 112), P(638, 107), stroke: 1.1pt)
  draw.line(P(625, 112), P(638, 117), stroke: 1.1pt)
  draw.line(P(760, 112), P(747, 107), stroke: 1.1pt)
  draw.line(P(760, 112), P(747, 117), stroke: 1.1pt)
  draw.content(P(690, 100), text(size: 11pt)[ξ], anchor: "center")
  draw.content(P(720, 190), text(size: 12pt)[(b)], anchor: "center")
})
