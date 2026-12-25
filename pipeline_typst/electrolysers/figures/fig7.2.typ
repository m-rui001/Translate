// 图 7.2：多孔电极流场构型（俯视图 parallel / serpentine / interdigitated，侧视图 flow-by / interdigitated）
// 顶部示意 flow fields 与 porous electrode 的 flow-through 关系。原图 1332 × 1087 px
#set page(width: 15cm, height: 15 * 1087 / 1332 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 19pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1332
#let H = 1087
#let CW = 15
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-bg = rgb("#ebebeb")
#let c-blue = rgb("#bcd6ed")

// 实心箭头
#let _arrow(a, b, thickness: 3.0pt, scale: 1.6) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
// 小箭头
#let _sarrow(a, b, thickness: 1.8pt, scale: 1.0) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
// 圆内叉号 ⊗
#let cross(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 3.2pt + c-ink)
  draw.line(P(cx - r * 0.7, cy - r * 0.7), P(cx + r * 0.7, cy + r * 0.7), stroke: 3.2pt + c-ink)
  draw.line(P(cx - r * 0.7, cy + r * 0.7), P(cx + r * 0.7, cy - r * 0.7), stroke: 3.2pt + c-ink)
}
// 圆内点号 ⊙
#let odot(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 3.2pt + c-ink)
  draw.circle(P(cx, cy), radius: r * 0.42 * u, fill: c-ink, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 顶部：流场与多孔电极 =====================
  draw.rect(P(50, 25), P(1295, 160), fill: c-bg, stroke: 2.2pt + c-ink)
  draw.content(P(672, 95), text(size: 21pt)[流场], anchor: "center")
  draw.rect(P(50, 160), P(1295, 232), fill: c-blue, stroke: 2.2pt + c-ink)
  draw.content(P(245, 198), text(size: 19pt)[多孔电极], anchor: "center")
  _arrow(P(525, 198), P(790, 198), thickness: 3.4pt, scale: 1.8)
  draw.content(P(1010, 198), text(size: 19pt)[穿透流], anchor: "center")

  // ===================== 俯视图区（虚线框）=====================
  let dash = (paint: c-ink, thickness: 4pt, dash: (16pt, 11pt))
  draw.line(..(P(45, 275), P(725, 275), P(725, 985), P(45, 985)), close: true, stroke: dash)

  // ---- parallel ----
  draw.content(P(220, 312), text(size: 19pt)[平行流], anchor: "center")
  draw.rect(P(80, 345), P(360, 610), fill: c-bg, stroke: 2.2pt + c-ink)
  // 10 条平行竖直流道 + 上下汇流横线 + 中央进/出口
  for k in range(0, 10) {
    let x = 108 + k * 27.5
    draw.line(P(x, 360), P(x, 598), stroke: 4.2pt + c-ink)
  }
  draw.line(P(108, 360), P(356, 360), stroke: 4.2pt + c-ink)
  draw.line(P(108, 598), P(356, 598), stroke: 4.2pt + c-ink)
  draw.line(P(232, 348), P(232, 360), stroke: 4.2pt + c-ink)
  draw.line(P(232, 598), P(232, 608), stroke: 4.2pt + c-ink)

  // ---- serpentine ----
  draw.content(P(560, 312), text(size: 19pt)[蛇形流], anchor: "center")
  draw.rect(P(415, 345), P(705, 610), fill: c-bg, stroke: 2.2pt + c-ink)
  let serp = (
    (560, 350), (560, 372), (445, 372), (445, 595), (485, 595), (485, 392),
    (520, 392), (520, 595), (555, 595), (555, 392), (590, 392), (590, 595),
    (625, 595), (625, 392), (660, 392), (660, 595), (675, 595), (675, 598),
  )
  draw.line(..serp.map(((a, b)) => P(a, b)), stroke: (paint: c-ink, thickness: 4.2pt, join: "miter"))
  draw.line(P(555, 595), P(555, 606), stroke: 4.2pt + c-ink)

  // ---- interdigitated（俯视）----
  draw.content(P(350, 656), text(size: 19pt)[叉指流], anchor: "center")
  draw.rect(P(230, 690), P(520, 955), fill: c-bg, stroke: 2.2pt + c-ink)
  draw.line(P(375, 692), P(375, 706), stroke: 4.2pt + c-ink)
  draw.line(P(375, 942), P(375, 953), stroke: 4.2pt + c-ink)
  draw.line(P(265, 706), P(475, 706), stroke: 4.2pt + c-ink)
  draw.line(P(265, 940), P(475, 940), stroke: 4.2pt + c-ink)
  // 交替的指状流道：奇数指接上汇流条，偶数指接下汇流条
  for k in range(0, 10) {
    let x = 265 + k * 23.3
    if calc.rem(k, 2) == 0 {
      draw.line(P(x, 706), P(x, 900), stroke: 4.2pt + c-ink)
    } else {
      draw.line(P(x, 940), P(x, 745), stroke: 4.2pt + c-ink)
    }
  }

  // ===================== 侧视图区 =====================
  // ---- flow-by ----
  draw.rect(P(765, 275), P(1295, 600), fill: c-bg, stroke: 2.2pt + c-ink)
  draw.content(P(1030, 312), text(size: 19pt)[旁流], anchor: "center")
  draw.rect(P(840, 355), P(965, 485), fill: white, stroke: 2.2pt + c-ink)
  draw.rect(P(1115, 355), P(1235, 485), fill: white, stroke: 2.2pt + c-ink)
  draw.rect(P(765, 485), P(1295, 600), fill: c-blue, stroke: 2.2pt + c-ink)
  cross(902, 420, 30)
  odot(1175, 420, 30)

  // ---- interdigitated（侧视）----
  draw.rect(P(765, 655), P(1295, 990), fill: c-bg, stroke: 2.2pt + c-ink)
  draw.content(P(1030, 700), text(size: 19pt)[叉指流], anchor: "center")
  draw.rect(P(840, 740), P(965, 855), fill: white, stroke: 2.2pt + c-ink)
  draw.rect(P(1115, 740), P(1235, 855), fill: white, stroke: 2.2pt + c-ink)
  draw.rect(P(765, 855), P(1295, 990), fill: c-blue, stroke: 2.2pt + c-ink)
  cross(902, 797, 30)
  odot(1175, 797, 30)
  // 多孔电极内交叉流动小箭头
  for (x0, y0, x1, y1) in (
    (850, 880, 880, 915), (890, 890, 900, 930), (920, 885, 930, 920),
    (855, 945, 885, 905), (945, 890, 975, 920), (985, 895, 1005, 930),
    (1035, 890, 1055, 925), (1070, 890, 1090, 920), (960, 955, 1000, 920),
    (1030, 945, 1060, 910), (1100, 895, 1115, 925), (1140, 890, 1160, 915),
    (1185, 890, 1205, 920), (985, 965, 1030, 940), (1150, 955, 1190, 920),
    (1215, 890, 1230, 915), (900, 960, 930, 935), (1120, 955, 1160, 930),
  ) { _sarrow(P(x0, y0), P(x1, y1), thickness: 2.4pt, scale: 1.2) }

  // 底部视图说明
  draw.content(P(385, 1035), text(size: 21pt)[（俯视图）], anchor: "center")
  draw.content(P(1030, 1035), text(size: 21pt)[（侧视图）], anchor: "center")
})
