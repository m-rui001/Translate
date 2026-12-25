// =====================================================================
// 图 5-4 —— 沉积岩形成与岩石循环概念示意图
// 原图：figures/ch5_fig4.png（1200×796）
// 露头 → 碎屑/生物碎屑 与 溶解元素 → 沉积物/沉积岩 的搬运与成岩过程。
// 仅示意概念关系，椭圆/箭头位置按原图比例还原。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 796
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, ellipse, curve, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.curve, kit.circle)
#let u = kit.u

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let brown = rgb("#7a5a3a")
#let c-out = rgb("#8a5a3a")
#let c-life = rgb("#3f9a4a")
#let c-sed = rgb("#e08a3a")
#let c-diss = rgb("#9a9a9a")

// 粗曲线箭头：Catmull 平滑路径 + 三角形箭头头部
#let head(x, y, ang, size, col) = {
  let a = ang * 1deg
  let p1 = (x - size * calc.cos(a) + size * 0.45 * calc.sin(a), y - size * calc.sin(a) - size * 0.45 * calc.cos(a))
  let p2 = (x - size * calc.cos(a) - size * 0.45 * calc.sin(a), y - size * calc.sin(a) + size * 0.45 * calc.cos(a))
  pl(((x, y), p1, p2), fill: col, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // Outcrop 椭圆
  ellipse(160, 130, 160, 73, fill: c-out, stroke: st(rgb("#2a1a0a"), 2.2pt))
  txt(160, 130, [露头], size: 17pt, fill: rgb("#f2e6d8"))

  // Life 椭圆
  ellipse(885, 32, 108, 38, fill: c-life, stroke: st(rgb("#1a4a20"), 2.0pt))
  txt(885, 32, [生命], size: 16pt, fill: white)

  // Clasts and Bioclasts 椭圆：白底 + 散点颗粒
  ellipse(795, 205, 160, 88, fill: white, stroke: st(ink, 3.0pt))
  let grains = ((685, 160, 9, rgb("#7a6a5a")), (705, 205, 8, rgb("#b0a090")), (745, 140, 10, rgb("#6a5a4a")), (780, 150, 8, rgb("#c0b0a0")), (820, 145, 9, rgb("#5a9a5a")), (855, 160, 10, rgb("#8a7a6a")), (885, 150, 8, rgb("#4a8a4a")), (905, 175, 11, rgb("#7a6a5a")), (930, 160, 7, rgb("#a89888")), (740, 220, 8, rgb("#8a9aaa")), (760, 265, 9, rgb("#b8a898")), (800, 270, 10, rgb("#7a6a5a")), (850, 265, 9, rgb("#9a8a7a")), (890, 255, 8, rgb("#c8b8a8")), (915, 235, 9, rgb("#6a5a4a")), (700, 240, 8, rgb("#6a9a5a")), (880, 270, 8, rgb("#8a7a6a")), (825, 185, 7, rgb("#b0a090")), (670, 190, 7, rgb("#7a6a5a")), (955, 205, 8, rgb("#8a7a6a")))
  for g in grains { circle(g.at(0), g.at(1), g.at(2), fill: g.at(3)) }
  // 两颗绿色星状生物碎屑
  for (sx, sy, r) in ((688, 172, 16), (905, 240, 15)) {
    let pts = ()
    for i in range(12) {
      let a = i * calc.pi / 6
      let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
      pts.push((sx + rr * calc.cos(a), sy + rr * calc.sin(a)))
    }
    pl(pts, fill: rgb("#4aa04a"), stroke: st(rgb("#2a6a2a"), 0.6pt), close: true)
  }
  txt(795, 185, [碎屑与], size: 15pt)
  txt(795, 225, [生物碎屑], size: 15pt)

  // Dissolved Elements 椭圆：灰色颗粒底
  ellipse(590, 320, 155, 78, fill: rgb("#a8a8a8"), stroke: st(ink, 3.0pt))
  for i in range(70) {
    let a = i * 2.399
    let r = 0.9 * calc.sqrt(i / 70)
    circle(590 + 140 * r * calc.cos(a), 320 + 66 * r * calc.sin(a), 2.2, fill: if calc.rem(i, 3) == 0 { rgb("#7a7a7a") } else { rgb("#d0d0d0") })
  }
  txt(590, 300, [溶解], size: 15pt)
  txt(590, 340, [元素], size: 15pt)

  // Sediment 椭圆
  ellipse(885, 460, 160, 58, fill: c-sed, stroke: st(ink, 2.4pt))
  txt(885, 460, [沉积物], size: 15pt)

  // Sedimentary Rock 矩形：沉积层理示意
  rect(722, 660, 1060, 780, fill: rgb("#c8bca8"), stroke: st(ink, 2.0pt))
  for i in range(12) {
    let y = 666 + i * 9.5
    let c = if calc.rem(i, 3) == 0 { rgb("#b09a80") } else if calc.rem(i, 3) == 1 { rgb("#a89478") } else { rgb("#d8ccb8") }
    draw.line(P(726, y), P(1056, y + 3 * calc.sin(i * 1.7)), stroke: (paint: c, thickness: 3.2pt + 0.6pt * calc.rem(i, 2)))
  }
  for i in range(6) {
    circle(760 + i * 48, 745 - (i * 5), 7 - calc.rem(i, 2), fill: rgb("#e8e0d0").transparentize(40%))
  }
  txt(885, 692, [沉积], size: 15pt)
  txt(885, 732, [岩石], size: 15pt)

  // 连接箭头（棕色粗线）
  // Outcrop → Clasts（风化侵蚀）
  curve(((308, 148), (420, 160), (530, 175), (610, 195), (655, 212)), stroke: st(brown, 6pt))
  head(670, 218, 25, 46, brown)
  txt(500, 85, [风化], size: 11pt)
  txt(500, 118, [与侵蚀], size: 11pt)
  // Life → Clasts（绿色）
  curve(((885, 78), (888, 95), (888, 108)), stroke: st(rgb("#2a7a3a"), 3.6pt))
  head(888, 118, 90, 26, rgb("#2a7a3a"))
  // Clasts → Sediment（搬运沉积）
  curve(((830, 280), (850, 320), (862, 360), (866, 386)), stroke: st(brown, 6pt))
  head(868, 400, 80, 44, brown)
  txt(960, 330, [交通], size: 11pt)
  txt(960, 362, [与沉积作用], size: 11pt)
  // Dissolved → Sedimentary Rock（搬运沉淀）
  curve(((630, 396), (700, 500), (790, 580), (880, 630), (905, 645)), stroke: st(brown, 6pt))
  head(912, 660, 65, 44, brown)
  txt(676, 500, [交通], size: 11pt, angle: 52deg)
  txt(648, 546, [与降水], size: 11pt, angle: 52deg)
  // Sediment → Sedimentary Rock（埋藏压实胶结）
  curve(((915, 520), (918, 570), (920, 610), (918, 645)), stroke: st(brown, 6pt))
  head(918, 660, 90, 44, brown)
  txt(955, 590, [埋藏、压实、], size: 11pt)
  txt(975, 622, [与胶结作用], size: 11pt)
})
