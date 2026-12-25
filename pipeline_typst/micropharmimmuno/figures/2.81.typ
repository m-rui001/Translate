// =====================================================================
// 图 2.81 —— 一步生长曲线（one-step growth curve）：潜伏期、裂解期、爆发量
// 原图：2.81.jpg（648×402）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 648
#let H = 402
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let purple = rgb("#8a4a8a")
#let boxbg = rgb("#fbeeda")
#let boxbd = rgb("#f0e0b8")

#let numbox(x, y, w, h, n, head, lines) = {
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(boxbd, 0.6pt))
  circle(x + 20, y + 20, 13, fill: rgb("#fbe8c8"), stroke: st(rgb("#5a4a2a"), 1.2pt))
  txt(x + 20, y + 19, str(n), size: 9pt, weight: "bold")
  for i in range(head.len()) {
    txt(x + 40, y + 10 + i * 17, head.at(i), size: 8.4pt, weight: "bold", anchor: "west")
  }
  let yy = y + 10 + head.len() * 17
  for i in range(lines.len()) {
    txt(x + 40, yy + i * 16, lines.at(i), size: 8.2pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(40, 360), P(636, 360), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.8))
  draw.line(P(40, 360), P(40, 8), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.8))
  txt(338, 390, [小时], size: 10pt, weight: "bold")
  txt(12, 180, [感染性病毒粒子数的对数], size: 9.4pt, weight: "bold", angle: -90deg)

  // ---- 一步生长曲线 ----
  let pts = ((40, 316), (72, 342), (108, 368), (132, 372), (154, 368), (174, 376), (210, 376),
             (250, 376), (286, 376), (302, 372), (324, 354), (352, 322), (382, 280), (410, 236),
             (436, 190), (458, 154), (474, 130), (490, 120), (530, 118), (580, 110), (636, 104))
  curve(pts, stroke: st(purple, 5pt))

  // ---- 四个编号说明框 ----
  numbox(48, 168, 240, 60, 1, ("接种：接种物中的",), ("病毒与细胞结合。",))
  draw.line(P(124, 228), P(92, 326), stroke: st(ink, 1.4pt))
  numbox(140, 254, 214, 58, 2, ("隐蔽期：病毒粒子",), ("穿入细胞。",))
  draw.line(P(240, 312), P(240, 372), stroke: st(ink, 1.4pt))
  numbox(170, 78, 240, 46, 3, ("裂解：宿主细胞释放",), ("大量病毒颗粒。",))
  draw.line(P(338, 124), P(420, 224), stroke: st(ink, 1.4pt))
  numbox(404, 4, 236, 72, 4, ("裂解量：每个", "细菌释放的", "病毒粒子数",), ())
  draw.line(P(538, 76), P(538, 112), stroke: st(ink, 1.4pt))
})
