// =====================================================================
// 图 2.22 —— 细菌生长曲线四阶段：延滞期、对数期、稳定期、衰亡期
// 原图：2.22.jpg（602×446）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 602
#let H = 446
#let k = kit(W, H, wcm: 12.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 12.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let green = rgb("#8eb84a")
#let beige = rgb("#fbe8c8")
#let beige-d = rgb("#e8cfa0")
#let num-c = rgb("#b86a1c")

// 编号圆圈
#let numc(x, y, n) = {
  circle(x, y, 10, fill: rgb("#f6d8a8"), stroke: st(num-c, 1.2pt))
  txt(x, y - 1, str(n), size: 9pt, weight: "bold")
}
// 指示箭头（黑色细线 + 实心三角）
#let ptr(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, 1.6pt))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  let s = 8
  pl((b, (b.at(0) - ux * s + px * s * 0.7, b.at(1) - uy * s + py * s * 0.7),
      (b.at(0) - ux * s - px * s * 0.7, b.at(1) - uy * s - py * s * 0.7)),
     fill: ink, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(48, 430), P(600, 430), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.8))
  draw.line(P(48, 430), P(48, 10), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.8))
  txt(320, 444, [时间], size: 9pt)
  txt(14, 220, [活菌数的对数], size: 9pt, angle: -90deg)

  // ---- 生长曲线（绿色粗线）----
  let growth = ((48, 396), (80, 396), (112, 395), (126, 392), (140, 380), (152, 350), (163, 300),
                (174, 244), (184, 222), (200, 218), (240, 216), (300, 216), (360, 216), (398, 218),
                (410, 224), (428, 244), (448, 274), (472, 310), (498, 338), (520, 356))
  curve(growth, stroke: st(green, 5pt))

  // ================= 四个说明框 =================
  // Box 2：Log phase（左上）
  rect(56, 8, 216, 152, fill: beige, stroke: st(beige-d, 0.8pt))
  numc(74, 24, 2)
  txt(92, 20, [对数期：], size: 9pt, weight: "bold", anchor: "west")
  txt(78, 42, [活菌数量], size: 8.6pt, anchor: "west")
  txt(78, 62, [呈指数增加。], size: 8.6pt, anchor: "west")
  ptr((152, 152), (140, 290))

  // Box 3：Stationary phase（中上）
  rect(226, 8, 456, 132, fill: beige, stroke: st(beige-d, 0.8pt))
  numc(246, 24, 3)
  txt(262, 20, [稳定期：], size: 9pt, weight: "bold", anchor: "west")
  txt(266, 42, [活菌数量稳定；], size: 8.6pt, anchor: "west")
  txt(266, 62, [细胞分裂与死亡], size: 8.6pt, anchor: "west")
  txt(266, 82, [大致相等。], size: 8.6pt, anchor: "west")
  ptr((322, 132), (322, 214))

  // Box 4：Death or decline phase（右上）
  rect(466, 8, 600, 152, fill: beige, stroke: st(beige-d, 0.8pt))
  numc(486, 24, 4)
  txt(502, 20, [衰亡期：], size: 9pt, weight: "bold", anchor: "west")
  txt(490, 54, [活菌数目], size: 8.6pt, anchor: "west")
  txt(490, 74, [呈指数], size: 8.6pt, anchor: "west")
  txt(490, 94, [减少。], size: 8.6pt, anchor: "west")
  ptr((520, 152), (456, 272))

  // Box 1：Lag phase（中下）
  rect(220, 348, 440, 432, fill: beige, stroke: st(beige-d, 0.8pt))
  numc(242, 364, 1)
  txt(258, 360, [滞后期：], size: 9pt, weight: "bold", anchor: "west")
  txt(258, 382, [活菌数量], size: 8.6pt, anchor: "west")
  txt(258, 400, [无增加。], size: 8.6pt, anchor: "west")
  ptr((254, 350), (128, 390))
})
