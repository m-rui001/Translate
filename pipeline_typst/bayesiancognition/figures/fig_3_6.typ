// 图 3.6 —— 纸牌游戏“实际健壮度”判断中的偏差（原图 856×612）
#import "_kit.typ": *
#let W = 856
#let H = 612
#let K = kit(W, H, wcm: 12.5)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 12.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 坐标框：x 148..840 对应实际健壮度约 145..355；y 42..486 对应 Bias -25..25
    rect(148, 42, 840, 486, fill: white, stroke: st(ink, 1.0pt))
    let xm(v) = 148 + (v - 146) / (352 - 146) * (840 - 148)
    let ym(v) = 264 - v / 25 * 216
    for t in (168, 192, 216, 240, 264, 288, 312, 336) {
      let xx = xm(t)
      ln((xx, 486), (xx, 480), stroke: st(ink, 0.8pt))
      txt(xx, 500, str(t), size: 9pt)
    }
    for t in (-20, -10, 0, 10, 20) {
      let yy = ym(t)
      ln((148, yy), (154, yy), stroke: st(ink, 0.8pt))
      txt(138, yy, str(t), size: 9pt, anchor: "east")
    }
    txt(494, 536, [实际 fatness], size: 10pt)
    txt(42, 264, [偏差], size: 10pt, angle: -90deg)
    // 数据点（按原图量取）
    let pts = ((160, 14.2), (171, 14.0), (179, 10.4), (187, 11.5), (193, 14.1), (201, 9.8), (209, 7.8), (215, 8.3), (220, 8.8), (224, 7.4), (230, 3.4), (240, 2.1), (247, -1.6), (254, -3.4), (266, -7.0), (272, -9.3), (280, -10.0), (288, -10.8), (295, -11.4), (304, -17.4), (308, -10.9), (316, -9.6), (324, -13.8), (330, -10.2), (336, -14.0), (343, -4.1))
    for (x, y) in pts { circle(xm(x), ym(y), 4.2, fill: ink, stroke: none) }
  })
}
