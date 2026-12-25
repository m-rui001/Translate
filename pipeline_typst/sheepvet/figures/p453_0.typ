// =====================================================================
// p453_0 —— 毒力增强（Virulence increasing）与病变评分（Score 2/3/4）分布及检测敏感性示意
// 原图：p453_0.jpg（846×572）
// 内容：上方面积图：纵轴 Prevalence of lesions 0–100%，横轴毒力增强；
//       三个填色区域：Score 2（青）、Score 3（绿）、Score 4（橙棕）；
//       左上 "Field expression"；下方四行文字配红色条：
//       Gelatin gel U / Gelatin gel S / Eradication possible / Eradication justified。
// 说明：区域边界按原图像素近似描点（示意面积图）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 846
#let H = 572
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let c-cyan = rgb("#7ce8e8")
#let c-green = rgb("#8eea4a")
#let c-orange = rgb("#c04020")
#let c-red = rgb("#f01010")

// 三条边界（像素坐标）
#let top = ((278, 98), (360, 96), (460, 90), (560, 82), (660, 72), (760, 64))
#let mid = ((278, 98), (300, 100), (340, 106), (380, 112), (420, 118), (460, 130), (500, 150), (540, 180), (580, 215), (620, 250), (660, 280), (700, 298), (730, 306), (760, 311))
#let low = ((278, 135), (320, 145), (360, 163), (400, 190), (440, 225), (480, 260), (520, 290), (560, 306), (600, 314), (650, 317), (700, 317), (760, 316))
#let base-y = 318

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 面积区域 ----------------
  // 橙棕（Score 4）：mid 以上至 top
  draw.line(..mid.map(p => P(p.at(0), p.at(1))), ..top.rev().map(p => P(p.at(0), p.at(1))), close: true, fill: c-orange, stroke: none)
  // 绿色（Score 3）：low 以上至 mid
  draw.line(..low.map(p => P(p.at(0), p.at(1))), ..mid.rev().map(p => P(p.at(0), p.at(1))), close: true, fill: c-green, stroke: none)
  // 青色（Score 2）：low 以下至基线
  draw.line(..low.map(p => P(p.at(0), p.at(1))), P(760, base-y), P(278, base-y), close: true, fill: c-cyan, stroke: none)
  // 分界线（黑色）
  draw.line(..low.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt))
  draw.line(..mid.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt))
  draw.line(..top.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt))
  // 左右边界与基线
  draw.line(P(278, 96), P(278, base-y), stroke: st(ink, 1.4pt))
  draw.line(P(760, 62), P(760, base-y), stroke: st(ink, 1.4pt))
  draw.line(P(278, base-y), P(760, base-y), stroke: st(ink, 1.4pt))

  // ---------------- 坐标刻度与文字 ----------------
  let pct = ("0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%")
  for i in range(0, 11) {
    let y = base-y - i * 2.18 * 10
    txt(262, y, pct.at(i), size: 7pt, anchor: "east", weight: "bold")
  }
  txt(215, 210, [病变患病率], size: 7.8pt, weight: "bold", angle: -90deg)
  txt(135, 60, [田间], size: 9.5pt, weight: "bold")
  txt(135, 86, [表现], size: 9.5pt, weight: "bold")
  txt(345, 253, [评分 2], size: 8.4pt, weight: "bold")
  txt(520, 225, [评分 3], size: 8.4pt, weight: "bold")
  txt(695, 185, [评分 4], size: 8.4pt, weight: "bold", fill: white)

  // Virulence increasing 箭头
  txt(510, 362, [毒力递增], size: 8pt, weight: "bold")
  draw.line(P(585, 356), P(680, 356), stroke: st(ink, 1.6pt), mark: (end: "stealth", scale: 0.8, fill: ink))

  // ---------------- 下方四行文字与红条 ----------------
  let rows = (("明胶 U 组", 408, 288, 405), ("明胶 S 组", 448, 355, 760), ("可根除", 488, 405, 760), ("根除合理", 528, 455, 760))
  for r in rows {
    txt(78, r.at(1), r.at(0), size: 8.6pt, anchor: "west")
    draw.rect(P(r.at(2), r.at(1) - 7), P(r.at(3), r.at(1) + 7), fill: c-red, stroke: none)
  }
})
