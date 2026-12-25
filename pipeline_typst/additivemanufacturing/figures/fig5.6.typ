// =====================================================================
// 图 5.6 —— 左：被模型几何填充 70% 的体素；右：填充 15% 的体素
// 原图：figures/fig5.6.jpg（610×324）
// 结构：两幅正方形框，内部蓝色区域表示体素被模型占据的部分：
//       左图蓝色约 70%（大弧）、右图约 15%（小弧），下方标注百分比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 610
#let H = 324
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3a4a9a")
#let blue2 = rgb("#2a3a7a")
#let bg = rgb("#e6e6e6")

// 正方形框：左/右
#let sq(x0, y0, size) = {
  draw.rect(P(x0, y0), P(x0 + size, y0 + size), fill: bg, stroke: st(rgb("#b0b0b0"), 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：70% =================
  let s = 292
  let lx = 8
  let ly = 8
  // 背景浅灰
  sq(lx, ly, s)
  // 蓝色占据曲线下方（从左边底部 (8,240) 到顶部 (220,8) 的大弧）
  // 圆弧：圆心在 (lx+s, ly+s)，半径 300，从左侧 (lx, ly+208) 向上弯到顶部 (lx+220, ly)
  let arcL = ()
  for i in range(0, 25) {
    let t = i / 24
    let a = 180 - t * 90
    arcL.push((lx + s + 300 * calc.cos(a * 1deg), ly + s - 300 * calc.sin(a * 1deg)))
  }
  let ptsL = arcL + ((lx + s, ly), (lx + s, ly + s), (lx, ly + s))
  pl(ptsL, close: true, fill: blue, stroke: none)
  // 蓝区边缘黑线（与灰区交界）
  pl(arcL, stroke: st(rgb("#1a2a1a"), 1.0pt))
  // 边框
  draw.rect(P(lx, ly), P(lx + s, ly + s), fill: none, stroke: st(rgb("#b0b0b0"), 1.0pt))
  txt(lx + s / 2, ly + s + 20, [70%], size: 13pt, fill: black)

  // ================= 右：15% =================
  let rx = 316
  // 15%：小弧在右下角（从底部 (394,300) 到右侧 (608,214)）
  // 15%：圆心在 (rx+s, ly+s)，半径约 120 的四分之一圆弧（仅右下角小块）
  let arcR = ()
  for i in range(0, 17) {
    let t = i / 16
    let a = 180 - t * 90
    arcR.push((rx + s + 118 * calc.cos(a * 1deg), ly + s - 118 * calc.sin(a * 1deg)))
  }
  let ptsR = arcR + ((rx + s, ly + s),)
  pl(ptsR, close: true, fill: blue, stroke: none)
  pl(arcR, stroke: st(rgb("#1a2a1a"), 1.0pt))
  draw.rect(P(rx, ly), P(rx + s, ly + s), fill: none, stroke: st(rgb("#b0b0b0"), 1.0pt))
  txt(rx + s / 2, ly + s + 20, [15%], size: 13pt, fill: black)
})
