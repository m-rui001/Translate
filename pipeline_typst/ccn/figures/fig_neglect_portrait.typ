// 单侧忽略症患者肖像画示意：四幅头部素描（矢量近似）
#set page(width: 11cm, height: 14.18cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let K = kit(440, 567, wcm: 11.0)
#let (P, txt, rect, ln, curve, circle) = (K.P, K.txt, K.rect, K.ln, K.curve, K.circle)
// 画一个人头草图
#let head(cx, cy, s, detail: true) = {
  // 脸轮廓
  curve(((cx - 40 * s, cy - 55 * s), (cx - 52 * s, cy - 10 * s), (cx - 44 * s, cy + 40 * s), (cx - 15 * s, cy + 70 * s),
         (cx + 18 * s, cy + 68 * s), (cx + 48 * s, cy + 35 * s), (cx + 52 * s, cy - 20 * s), (cx + 30 * s, cy - 60 * s)), stroke: st(ink, 1.4pt))
  // 头发/帽
  curve(((cx - 50 * s, cy - 45 * s), (cx - 35 * s, cy - 80 * s), (cx + 10 * s, cy - 88 * s), (cx + 45 * s, cy - 65 * s), (cx + 40 * s, cy - 35 * s)), stroke: st(ink, 1.8pt))
  if detail {
    // 眼、鼻、嘴
    curve(((cx - 30 * s, cy - 12 * s), (cx - 18 * s, cy - 18 * s), (cx - 8 * s, cy - 12 * s)), stroke: st(ink, 1.2pt))
    curve(((cx + 8 * s, cy - 12 * s), (cx + 20 * s, cy - 18 * s), (cx + 32 * s, cy - 12 * s)), stroke: st(ink, 1.2pt))
    circle(cx - 18 * s, cy - 10 * s, 2.5 * s, fill: ink); circle(cx + 20 * s, cy - 10 * s, 2.5 * s, fill: ink)
    curve(((cx + 2 * s, cy - 8 * s), (cx - 4 * s, cy + 14 * s), (cx + 8 * s, cy + 18 * s)), stroke: st(ink, 1.1pt))
    curve(((cx - 18 * s, cy + 32 * s), (cx, cy + 38 * s), (cx + 18 * s, cy + 32 * s)), stroke: st(ink, 1.2pt))
    // 粗眉/额头纹
    ln((cx - 34 * s, cy - 24 * s), (cx - 6 * s, cy - 22 * s), stroke: st(ink, 1.8pt))
    ln((cx + 6 * s, cy - 22 * s), (cx + 34 * s, cy - 24 * s), stroke: st(ink, 1.8pt))
  } else {
    // 简略草图（左侧残缺）
    curve(((cx - 20 * s, cy - 12 * s), (cx - 4 * s, cy - 14 * s)), stroke: st(ink, 1.2pt))
    curve(((cx + 10 * s, cy - 10 * s), (cx + 28 * s, cy - 14 * s)), stroke: st(ink, 1.2pt))
    curve(((cx - 8 * s, cy + 34 * s), (cx + 12 * s, cy + 36 * s)), stroke: st(ink, 1.2pt))
  }
}
#context canvas({
  draw.rect(P(0,0), P(440,567), fill: white, stroke: none)
  // 2x2 四幅肖像
  rect(10, 10, 210, 270, fill: rgb("#f5f2ec"), stroke: st(lgray, 0.5pt))
  rect(225, 10, 430, 270, fill: rgb("#f0ece4"), stroke: st(lgray, 0.5pt))
  rect(10, 290, 210, 555, fill: rgb("#f0ece4"), stroke: st(lgray, 0.5pt))
  rect(225, 290, 430, 555, fill: rgb("#f2e8e0"), stroke: st(lgray, 0.5pt))
  head(105, 140, 1.1, detail: false)
  head(330, 140, 1.25, detail: true)
  head(110, 420, 1.15, detail: true)
  head(325, 420, 1.15, detail: true)
  // 黄色水彩笔触
  for (x, y) in ((30, 500), (40, 470), (165, 500), (385, 520), (395, 480)) {
    curve(((x, y), (x + 10, y - 30), (x + 20, y - 10)), stroke: st(rgb("#e8c840"), 4pt))
  }
})
