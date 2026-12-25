// =====================================================================
// 图 6.8 —— ABS 类模具镶件的热硬化工艺曲线
// 原图：figures/fig6.8.jpg（677×378）
// 结构：温度（°C） 0–90 vs 时间（min） 0–450；蓝色折线为阶梯
//       升温—保温—降温曲线（20→60→70→80→30 °C）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 378
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(338, 16, [热固化工艺指南], size: 13pt, fill: black)

  // 绘图区 x 56..650，y 46..320；时间 0..450，温度 0..90
  let x0 = 56
  let x1 = 650
  let y0 = 320
  let y1 = 46
  let fx(t) = x0 + t / 450 * (x1 - x0)
  let fy(v) = y0 - v / 90 * (y0 - y1)
  // 网格
  for k in range(0, 10) {
    let v = k * 10
    ln((x0, fy(v)), (x1, fy(v)), stroke: st(rgb("#c8c8c8"), 0.8pt))
    txt(x0 - 8, fy(v), str(v), size: 9pt, anchor: "east")
  }
  for k in range(0, 10) {
    let t = k * 50
    ln((fx(t), y1), (fx(t), y0), stroke: st(rgb("#c8c8c8"), 0.8pt))
    txt(fx(t), y0 + 14, str(t), size: 9pt)
  }
  // 轴
  ln((x0, y1), (x0, y0), stroke: st(rgb("#333333"), 1pt))
  ln((x0, y0), (x1, y0), stroke: st(rgb("#333333"), 1pt))
  draw.content(P(20, 184), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt, fill: black, weight: "bold")[温度（°C）]))
  txt(353, 362, [时间（min）], size: 11pt, fill: black, weight: "bold")

  // 工艺折线
  let pts = ((0, 20), (25, 38), (50, 58), (56, 60), (150, 60), (170, 70), (270, 70), (290, 80), (345, 80), (400, 55), (415, 30))
  pl(pts.map(p => (fx(p.at(0)), fy(p.at(1)))), stroke: st(rgb("#2f6ac0"), 1.6pt))
})
