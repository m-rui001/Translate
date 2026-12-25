// =====================================================================
// 图 9.20 —— 水平管内气液两相流流型示意（泡状、弹状、塞状、环状、
//             分层流、带雾环状流、波状流）
// 原图：figures/fig09-20.png（1102×945）
// 说明：八个管段示意按原图 2 列 4 行排布，矢量线条近似照片/手绘结构。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1102
#let H = 945
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

// 管段外框：左端为带法兰/阴影的入口，右端开口
#let tube(x0, x1, y0, y1) = {
  pl(((x0 + 18, y0), (x1, y0)), stroke: st(ink, 2.0pt))
  pl(((x0 + 18, y1), (x1, y1)), stroke: st(ink, 2.0pt))
  // 左端入口段（竖直小段 + 圆角）
  curve(((x0 + 18, y0), (x0 + 4, y0 + 10), (x0, y0 + 28), (x0, y0 + 60)), stroke: st(ink, 2.0pt))
  curve(((x0 + 18, y1), (x0 + 4, y1 - 10), (x0, y1 - 28), (x0, y1 - 60)), stroke: st(ink, 2.0pt))
  // 入口法兰
  rect(x0 - 8, y0 - 8, x0 + 14, y0 + 14, fill: white, stroke: st(ink, 1.4pt))
  // 入口阴影斜线
  for i in range(0, 5) {
    pl(((x0 + 1, y0 + 25 + i * 10), (x0 + 15, y0 + 35 + i * 10)), stroke: st(ink, 0.8pt))
  }
}

// 散布小气泡
#let bubbles(x0, x1, y0, y1, n, ry: 5) = {
  for i in range(0, n) {
    let xx = x0 + 30 + calc.rem(i * 47, x1 - x0 - 50)
    let yy = y0 + 18 + calc.rem(i * 29, calc.max(y1 - y0 - 36, 10))
    draw.circle(P(xx, yy), radius: (2.5 + calc.rem(i, 3) * 0.7) * u * (ry / 5), stroke: st(ink, 0.8pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左列 =================
  // 1) Bubbly（泡状流）
  tube(55, 490, 35, 150)
  bubbles(80, 480, 45, 140, 18)
  // 底部小液波
  pl(((110, 138), (180, 132), (260, 140), (340, 134)), stroke: st(ink, 0.8pt))
  txt(270, 190, [泡状], size: 9pt)

  // 2) Plug（塞状流）
  tube(55, 490, 255, 390)
  // 大的气塞
  for (cx, w, h) in ((180, 60, 42), (330, 75, 45)) {
    let pts = ()
    for i in range(0, 20) {
      let a = i * 18deg
      pts.push((cx + w * calc.cos(a), 330 + h * calc.sin(a)))
    }
    pl(pts, stroke: st(ink, 1.3pt), close: true)
  }
  pl(((110, 345), (180, 350), (250, 342)), stroke: st(ink, 0.7pt))
  pl(((300, 370), (380, 375), (450, 368)), stroke: st(ink, 0.7pt))
  txt(270, 445, [塞状], size: 9pt)

  // 3) Stratified（分层流）
  tube(55, 490, 470, 610)
  // 液面波形线
  curve(((95, 585), (160, 578), (230, 588), (310, 580), (390, 590), (480, 582)), stroke: st(ink, 1.0pt))
  // 气相散点
  bubbles(100, 470, 480, 560, 10, ry: 3)
  txt(270, 660, [分层], size: 9pt)

  // 4) Wave（波状流）
  tube(55, 490, 730, 865)
  curve(((95, 840), (150, 805), (210, 835), (260, 795), (330, 830), (390, 790), (440, 825), (480, 810)),
    stroke: st(ink, 1.4pt))
  curve(((100, 855), (180, 845), (260, 852), (340, 844), (430, 850)), stroke: st(ink, 0.7pt))
  bubbles(110, 470, 745, 810, 8, ry: 3)
  txt(270, 905, [波状], size: 9pt)

  // ================= 右列 =================
  // 5) Slug（弹状流）
  tube(605, 1040, 35, 150)
  // 长弹状气塞
  let slug = ((660, 60), (760, 48), (860, 58), (920, 82), (950, 110), (900, 130), (800, 120),
    (720, 125), (680, 100))
  curve(slug, stroke: st(ink, 1.4pt), close: true)
  pl(((650, 130), (760, 128), (880, 134), (1000, 128)), stroke: st(ink, 0.8pt))
  txt(815, 190, [弹状], size: 9pt)

  // 6) Annular（环状流）
  tube(605, 1040, 255, 390)
  // 上下液膜
  curve(((635, 275), (720, 288), (820, 276), (920, 290), (1020, 278)), stroke: st(ink, 1.2pt))
  curve(((635, 370), (720, 360), (820, 372), (920, 358), (1020, 368)), stroke: st(ink, 1.2pt))
  // 中心汽芯散点
  bubbles(650, 1010, 300, 350, 8, ry: 3)
  txt(815, 445, [环状], size: 9pt)

  // 7) Annular with mist（带雾环状流）
  tube(605, 1040, 470, 610)
  curve(((635, 490), (720, 500), (820, 488), (920, 500), (1020, 490)), stroke: st(ink, 1.2pt))
  curve(((635, 588), (720, 580), (820, 590), (920, 578), (1020, 588)), stroke: st(ink, 1.2pt))
  // 汽芯中的液滴
  for i in range(0, 22) {
    let xx = 660 + calc.rem(i * 53, 350)
    let yy = 515 + calc.rem(i * 17, 60)
    draw.circle(P(xx, yy), radius: 3.2 * u, stroke: st(ink, 0.8pt))
  }
  txt(815, 660, [环状雾流], size: 9pt)
})
