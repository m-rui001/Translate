// =====================================================================
// 图 5.9 —— 用切线斜率求初速率 v0（不同 [S]）
// 原图：figures/fig_5.9.png（1113×714）
// 与图 5.8 相同的数据曲线，从原点向各曲线作红色切线，斜率即初速率 v0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1113
#let H = 714
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, poly, txt, u) = (k.P, k.rect, k.circle, k.ln, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.13pt, lang: "zh", region: "cn")

#let dotc = rgb("#4a5ad8")
#let dotd = rgb("#1a2a7a")
#let redc = rgb("#e01010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(555, 24, [测定酶催化反应的初始反应速率], size: 8.21pt, weight: "bold")
  txt(555, 70, [在不同底物 (S) 浓度下的反应], size: 8.21pt, weight: "bold")

  // ---------------- 坐标轴 ----------------
  ln((88, 105), (88, 575), stroke: st(ink, 1.3pt))
  ln((88, 575), (870, 575), stroke: st(ink, 1.3pt))
  txt(45, 362, [[P]], size: 9.38pt, weight: "bold")
  txt(520, 672, [时间（秒）], size: 10.16pt, weight: "bold")
  ln((430, 575), (430, 588), stroke: st(ink, 1.3pt))
  txt(430, 615, [60], size: 8.6pt, weight: "bold")

  // ---------------- 数据曲线（4 条） ----------------
  let c1 = ((88, 575), (130, 540), (145, 495), (155, 465), (180, 430), (200, 405),
            (230, 375), (245, 330), (290, 300), (375, 275), (475, 242), (625, 190),
            (690, 180), (790, 162))
  let c2 = ((88, 575), (130, 545), (145, 505), (156, 475), (182, 442), (202, 420),
            (232, 388), (247, 348), (292, 318), (377, 292), (477, 258), (627, 202),
            (692, 190), (790, 172))
  let c3 = ((88, 575), (130, 545), (155, 520), (185, 495), (200, 478), (240, 465),
            (295, 440), (340, 430), (430, 415), (625, 388), (790, 365))
  let c4 = ((88, 575), (130, 552), (150, 540), (172, 532), (188, 522), (240, 515),
            (295, 510), (430, 505), (625, 495), (790, 485))

  for pts in (c1, c2, c3, c4) {
    poly(pts, stroke: st(ink, 1pt))
    for p in pts.slice(1) {
      circle(p.at(0), p.at(1), 8, fill: dotc, stroke: st(dotd, 1pt))
    }
  }

  // ---------------- 红色切线（斜率 = v0） ----------------
  let slopes = ((232, 222), (262, 208), (440, 352), (495, 498))
  for (x, y) in slopes {
    ln((88, 575), (x, y), stroke: st(redc, 2.6pt))
  }

  // ---------------- 红字说明 ----------------
  txt(250, 152, [斜率 = 初始], size: 7.42pt, fill: redc, weight: "bold")
  draw.content(P(322, 186), anchor: "center", text(size: 7.42pt, fill: redc, weight: "bold")[
    reaction rates (#text(style: "italic")[v#sub[0]])
  ])

  // ---------------- 右侧浓度标注 ----------------
  txt(836, 136, [[S] = 8 X 10#super[−5] M], size: 7.81pt, weight: "bold", anchor: "west")
  txt(836, 168, [[S] = 4 X 10#super[−5] M], size: 7.81pt, weight: "bold", anchor: "west")
  txt(836, 352, [[S] = 2 X 10#super[−5] M], size: 7.81pt, weight: "bold", anchor: "west")
  txt(836, 508, [[S] = 10#super[−5] M], size: 7.81pt, weight: "bold", anchor: "west")
})
