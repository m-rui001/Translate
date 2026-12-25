// =====================================================================
// 图 11-11 —— 减排、二氧化碳移除与太阳辐射管理的示意对比
// 原图：figures/ch11_fig11.png（1200×454）
// 左：常规路径、减排 + CDR 与太阳辐射管理（蓝色箭头/阴影）；
// 右：仅太阳辐射管理掩蔽持续上升的排放。曲线为概念示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 454
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse, circle, arr, dot) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.circle, kit.arr, kit.dot)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let c-red = rgb("#e23b2a")
#let c-blue = rgb("#2f7abf")
#let c-green = rgb("#2f9a4a")

// 蓝色斜线填充区域（用细线近似阴影）
#let hatch(x0, y0, x1, y1, step: 14) = {
  for i in range(0, int((x1 - x0 + y1 - y0) / step) + 1) {
    let xa = x0 + i * step
    let a = (calc.max(x0, xa - (y1 - y0)), y1)
    let b = (calc.min(x1, xa), calc.max(y0, y1 - (xa - x0)))
    if a.at(0) < b.at(0) and a.at(1) > b.at(1) {
      ln(a, b, stroke: st(rgb("#8fb8d8"), 1.2pt))
    }
  }
}

// 向下箭头（蓝色，象征降温/掩蔽）
#let down-arrow(x, y0, y1) = {
  arr((x, y0), (x, y1), col: c-blue, t: 3.0pt, scale: 0.75)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左面板 =================
  // 坐标轴
  ln((80, 395), (80, 45), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  ln((80, 395), (585, 395), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  // 常规路径（红）
  pl(((80, 380), (150, 350), (220, 290), (300, 215), (380, 140), (460, 85), (540, 50)), stroke: st(c-red, 4.0pt))
  // 减排 + CDR 路径（黑）
  pl(((80, 380), (150, 350), (210, 300), (265, 228), (320, 260), (390, 318), (460, 350), (540, 372)), stroke: st(ink, 3.8pt))
  // 蓝色阴影（两路径之间右段）
  for i in range(9) {
    let x = 285 + i * 30
    let ytop = 250 - i * 22
    let ybot = 300 + i * 8
    ln((x, ytop), (x + 18, ybot), stroke: st(rgb("#9fc4e0"), 1.6pt))
  }
  // 蓝色向下箭头
  down-arrow(340, 235, 305)
  down-arrow(400, 205, 275)
  down-arrow(460, 170, 240)
  // CDR 绿色隆起（基线下方）
  pl(((330, 395), (380, 430), (450, 445), (520, 428), (575, 395)), stroke: st(c-green, 3.6pt))
  // 标注
  txt(470, 105, [常规路径], size: 14pt, fill: c-red, anchor: "east")
  txt(430, 318, [CO₂ 移除], size: 12.5pt, fill: c-green, anchor: "west")
  txt(95, 432, [太阳地球工程？], size: 13.5pt, fill: c-blue, anchor: "west")

  // ================= 右面板 =================
  ln((680, 395), (680, 45), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  ln((680, 395), (1185, 395), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  // 常规路径（红）
  pl(((680, 380), (750, 350), (820, 290), (900, 215), (980, 140), (1060, 85), (1140, 50)), stroke: st(c-red, 4.0pt))
  // 红线下方的蓝色斜线阴影
  for i in range(13) {
    let x = 760 + i * 28
    let ytop = 345 - i * 23
    ln((x, ytop), (x + 20, 385), stroke: st(rgb("#9fc4e0"), 1.6pt))
  }
  // 蓝色向下箭头
  down-arrow(820, 220, 290)
  down-arrow(900, 165, 240)
  down-arrow(980, 115, 195)
  down-arrow(1060, 80, 160)
  // 标注
  txt(1070, 115, [常规路径], size: 14pt, fill: c-red, anchor: "east")
  txt(700, 432, [太阳地球工程？], size: 13.5pt, fill: c-blue, anchor: "west")
})
