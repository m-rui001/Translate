// 图 7.17 健康饮食最低成本与实际平均食品支出（按人均 GNI，对数横轴）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 584
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#666666")
#let grn = rgb("#4a8a4a")
#let gfill = rgb("#a8d0a0")
#let X(g) = 85 + calc.log(g / 500, base: 10) * 375
#let Y(v) = 520 - v * (480 / 14)
#let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 1.3) * 43758.5453), 1)
#let rnd2(i) = calc.rem(calc.abs(calc.sin(i * 78.233 + 2.7) * 12345.678), 1)
#let cross(x, y, s: 5) = { ln((x - s, y - s), (x + s, y + s), col: rgb("#333333"), t: 1.6pt); ln((x - s, y + s), (x + s, y - s), col: rgb("#333333"), t: 1.6pt) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (v, t) in ((14, "14"), (13, "13"), (12, "12"), (11, "11"), (10, "10"), (9, "9"), (8, "8"), (7, "7"), (6, "6"), (5, "5"), (4, "4"), (3, "3"), (2, "2"), (1, "1"), (0, "0")) {
    ln((80, Y(v)), (985, Y(v)), col: gridc, t: 1.0pt)
    txt(72, Y(v), t, size: fs(16), fill: soft, anchor: "east")
  }
  ln((85, 40), (85, 522), col: gray, t: 2.0pt)
  ln((85, 520), (985, 520), col: gray, t: 2.0pt)
  for (g, t) in ((500, "500"), (5000, "5,000"), (50000, "50,000")) {
    ln((X(g), 40), (X(g), 520), col: gridc, t: 1.0pt)
    txt(X(g), 537, t, size: fs(16), fill: soft)
  }
  txt(500, 562, [2017 年美元购买力平价下的人均 GNI（对数尺度）], size: fs(18), fill: soft)
  txt(48, 280, [2017 年购买力平价下的每日成本], size: fs(18), fill: soft, angle: -90deg, anchor: "center")
  // 各国实际平均食品支出（灰黑 ×）
  for i in range(190) {
    let g = 800 * calc.pow(10, rnd(i) * 2.2)
    let v = 1.5 + 5.2 * calc.pow(calc.log(g, base: 10) / 5.2, 2.2) + (rnd2(i) - 0.35) * 3.2
    let vv = calc.max(0.6, calc.min(13.2, v))
    cross(X(g), Y(vv), s: 4.5)
  }
  // 健康饮食最低成本（绿色方块，约 2.5–4 美元）
  for i in range(130) {
    let g = 1000 * calc.pow(10, rnd(i + 33) * 2.05)
    let v = 2.8 + 0.5 * calc.sin(g / 6000) + (rnd2(i + 33) - 0.5) * 1.4
    let vv = calc.max(1.6, calc.min(5.8, v))
    let x = X(g); let y = Y(vv)
    rect(x - 5, y - 5, x + 5, y + 5, fill: gfill, stroke: (paint: grn, thickness: 1.8pt))
  }
  txt(90, 270, [健康饮食中 \ 最便宜食物的成本], size: fs(22), fill: grn, anchor: "north-west")
  txt(720, 76, [实际平均食物支出], size: fs(22), fill: rgb("#333333"), anchor: "north-west")
})
