// =====================================================================
// 图 1.26 —— 巨噬细胞借助 Fc 受体识别被抗体（IgG）包被的病原体
// 原图：1.26.jpg（478×256）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 478
#let H = 256
#let k = kit(W, H, wcm: 12.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let mac-fill = rgb("#fbe8c6")
#let mac-edge = rgb("#e0b06a")
#let inner = rgb("#f4cfa8")
#let green = rgb("#8cb84a")
#let green-d = rgb("#5a7a26")
#let purple = rgb("#8a6ab0")
#let purple-d = rgb("#5a407a")
#let bact = rgb("#b09a70")
#let bact-d = rgb("#6e5c38")

// 小 Y 抗体（两臂方向 ang）
#let ab(cx, cy, ang, s: 1.0) = {
  let a = ang / 1rad
  let arm = 17 * s
  let stem = 14 * s
  for sgn in (-1, 1) {
    let aa = a + sgn * 0.6
    draw.line(P(cx, cy), P(cx + arm * calc.cos(aa), cy + arm * calc.sin(aa)),
              stroke: (paint: purple, thickness: 3.4pt * s, cap: "round"))
    let nx = -calc.sin(aa) * sgn
    let ny = calc.cos(aa) * sgn
    draw.line(P(cx + 6 * s * calc.cos(aa) + 4.2 * s * nx, cy + 6 * s * calc.sin(aa) + 4.2 * s * ny),
              P(cx + arm * calc.cos(aa) + 4.2 * s * nx, cy + arm * calc.sin(aa) + 4.2 * s * ny),
              stroke: (paint: green, thickness: 2.2pt * s, cap: "round"))
  }
  draw.line(P(cx, cy), P(cx - stem * calc.cos(a), cy - stem * calc.sin(a)),
            stroke: (paint: purple, thickness: 3.4pt * s, cap: "round"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 巨噬细胞胞体（变形虫状，带伪足）----
  let body = ((56, 86), (92, 76), (126, 72), (150, 58), (176, 46), (196, 30), (210, 44),
              (206, 64), (232, 70), (256, 60), (280, 44), (298, 34), (312, 48), (320, 70),
              (344, 74), (368, 62), (398, 50), (426, 44), (444, 58), (438, 84), (448, 104),
              (470, 112), (464, 130), (446, 142), (456, 160), (476, 170), (456, 182),
              (432, 186), (446, 208), (438, 226), (414, 216), (392, 206), (366, 214),
              (352, 228), (330, 216), (300, 220), (262, 222), (224, 216), (196, 204),
              (162, 214), (126, 212), (96, 200), (76, 182), (60, 164), (42, 158),
              (46, 140), (62, 128), (50, 112))
  curve(body, fill: mac-fill, stroke: st(mac-edge, 2.2pt), close: true)
  // 中央较深的胞质区
  let p2 = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    (270 + 48 * calc.cos(t), 132 + 78 * calc.sin(t))
  })
  curve(p2, fill: inner, stroke: none, close: true)
  // 细胞核（紫）
  circle(376, 126, 27, fill: purple, stroke: purple-d + 1.4pt)
  for i in range(5) {
    let a = i * 1.25
    curve(((376 + 14 * calc.cos(a), 126 + 14 * calc.sin(a)),
           (376 + 20 * calc.cos(a + 0.5), 126 + 20 * calc.sin(a + 0.5)),
           (376 + 8 * calc.cos(a + 1), 126 + 8 * calc.sin(a + 1))),
          stroke: st(rgb("#b39cd4"), 1.3pt))
  }

  // ---- 膜表面 Fc 受体（绿色小方块，沿轮廓分布）----
  for (x, y, rot) in (
    (62, 74, -20deg), (100, 68, -10deg), (140, 56, -25deg), (188, 32, -15deg),
    (240, 56, -20deg), (296, 36, -10deg), (348, 62, 15deg), (392, 48, -20deg),
    (430, 50, 10deg), (440, 100, 60deg), (464, 126, 20deg), (448, 164, 60deg),
    (444, 204, 70deg), (404, 212, 20deg), (352, 224, 10deg), (300, 222, 0deg),
    (222, 218, 0deg), (160, 214, 10deg), (92, 198, 40deg), (60, 168, 60deg),
    (44, 146, 60deg), (68, 116, -30deg),
  ) {
    let p = 4.2
    let a = rot / 1rad
    let q = ((-p, -p), (p, -p), (p, p), (-p, p)).map(pt => (x + pt.at(0) * calc.cos(a) - pt.at(1) * calc.sin(a),
                                                         y + pt.at(0) * calc.sin(a) + pt.at(1) * calc.cos(a)))
    pl(q, fill: green, stroke: st(green-d, 1pt), close: true)
  }

  // ---- 被吞噬的病原体（棕色杆状）----
  let bp = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    (156 + 19 * calc.cos(t), 140 + 43 * calc.sin(t))
  })
  curve(bp, fill: bact, stroke: st(bact-d, 1.8pt), close: true)
  curve(((150, 112), (146, 140), (152, 168)), stroke: st(rgb("#d0be9a"), 5pt))

  // ---- 抗体桥接：抗体 Fab 结合病原体，Fc 结合绿色受体 ----
  // 上方左侧
  ab(120, 112, -155deg, s: 0.95)
  draw.line(P(120, 116), P(132, 132), stroke: st(purple, 2.6pt))
  // 上方右侧
  ab(188, 118, -25deg, s: 0.95)
  // 下方左侧
  ab(130, 178, 160deg, s: 0.95)
  // 下方右侧
  ab(200, 182, 20deg, s: 0.95)

  // ---- 标注 ----
  txt(52, 12, [Fc 受体], size: 8.8pt)
  draw.line(P(68, 22), P(78, 64), stroke: st(ink, 1.4pt))
  txt(40, 142, [病原体], size: 8.8pt)
  draw.line(P(82, 142), P(134, 140), stroke: st(ink, 1.4pt))
  txt(404, 16, [巨噬细胞], size: 8.8pt)
  draw.line(P(394, 28), P(346, 72), stroke: st(ink, 1.4pt))
})
