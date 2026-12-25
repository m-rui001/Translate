// =====================================================================
// 图 1.13 —— 含穿孔素颗粒(perforin-containing granules)的大颗粒淋巴细胞
//   （NK 细胞/细胞毒性 T 细胞）血涂片示意：深紫大核 + 淡蓝胞质内含
//   细小的紫红色嗜天青颗粒（穿孔素/颗粒酶）
// 原图：1.13.jpg（475×385）；显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 475
#let H = 385
#let k = kit(W, H, wcm: 10.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 10.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let cyto = rgb("#c8d8ec")
#let cyto-d = rgb("#8aa0c0")
#let nucl = rgb("#7a2468")
#let nucl-d = rgb("#4a1040")
#let nucl-l = rgb("#a84890")
#let gran = rgb("#8a2a48")

// 淋巴细胞：大核 + 淡蓝胞质环 + 颗粒
#let lymph(cx, cy, r: 28, ngr: 10) = {
  // 胞质（淡蓝，边缘不规则）
  let cp = ()
  for i in range(18) {
    let a = i * 20deg
    let rr = r * (1 + 0.06 * calc.sin(i * 1.7 + cx * 0.1))
    cp.push((cx + rr * calc.cos(a), cy + rr * 0.95 * calc.sin(a)))
  }
  curve(cp, fill: cyto, stroke: st(cyto-d, 1.4pt), close: true)
  // 大核（深紫，略偏位，圆/卵圆）
  let np = ()
  for i in range(18) {
    let a = i * 20deg
    let rr = r * 0.68 * (1 + 0.07 * calc.sin(i * 2.3 + cy * 0.1))
    np.push((cx + rr * calc.cos(a), cy + rr * 0.94 * calc.sin(a)))
  }
  curve(np, fill: nucl, stroke: st(nucl-d, 1.6pt), close: true)
  // 染色质团块（浅紫）
  for i in range(5) {
    let a = i * 72deg + cx * 1deg
    circle(cx + r * 0.3 * calc.cos(a), cy + r * 0.28 * calc.sin(a), r * 0.14, fill: nucl-l, stroke: none)
  }
  circle(cx - r * 0.08, cy - r * 0.05, r * 0.16, fill: rgb("#8a3080"), stroke: none)
  // 胞质颗粒（紫红小点，分布于核周胞质）
  for i in range(ngr) {
    let a = i * 360 / ngr * 1deg + cx * 0.7deg
    let rr = r * 0.82
    circle(cx + rr * calc.cos(a), cy + rr * calc.sin(a), 1.8, fill: gran, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#fbf8f2"), stroke: none)

  // ================= 细胞群（大颗粒淋巴细胞）=================
  for (cx, cy, r, ng) in (
      (22, 40, 26, 9), (98, 68, 26, 10), (224, 62, 27, 11), (274, 62, 26, 10),
      (180, 108, 26, 10), (232, 110, 27, 11), (290, 104, 26, 9),
      (350, 130, 27, 10), (306, 155, 26, 10), (160, 152, 26, 9),
      (230, 162, 26, 10), (262, 200, 27, 10), (330, 190, 26, 10),
      (402, 178, 27, 11), (360, 226, 26, 10), (290, 258, 26, 10),
      (340, 274, 27, 10), (420, 246, 26, 10), (396, 310, 27, 11),
      (338, 330, 27, 10), (250, 310, 26, 10), (204, 274, 26, 10),
      (30, 172, 26, 10), (18, 236, 27, 10), (76, 278, 26, 10),
      (40, 322, 26, 10), (110, 310, 27, 10), (128, 356, 26, 10),
      (182, 344, 27, 10), (254, 362, 26, 10), (300, 372, 26, 10),
      (58, 364, 26, 10), (124, 220, 24, 9), (196, 212, 25, 9),
      (380, 368, 26, 10), (428, 366, 24, 9), (450, 280, 23, 9),
      (398, 66, 24, 9), (150, 44, 22, 8), (448, 96, 22, 8)) {
    lymph(cx, cy, r: r, ngr: ng)
  }

  // ================= 标注：perforin-containing granules =================
  txt(274, 10, [含穿孔素颗粒], size: 9.4pt)
  draw.line(P(310, 26), P(266, 84), stroke: st(ink, 1.5pt))
  draw.line(P(330, 26), P(306, 100), stroke: st(ink, 1.5pt))
})
