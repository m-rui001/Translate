// =====================================================================
// 图 6-10 —— 显生宙及新元古代地质年代表与地磁极性倒转条带
// 原图：figures/ch6_fig10.png（545×2068）
// 左列：年代地层（新生代至新元古代成冰纪）；右列：地磁极性
// （粉红=正极性，蓝/浅蓝=反极性；白色问号表示年代不确定）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 545
#let H = 2068
#let kit = kit(W, H, wcm: 6.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 6.69cm, height: 22.84cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let Y(a) = 8 + a * (2040 / 850.0)
#let c-normal = rgb("#d98089")
#let c-rev = rgb("#3f5fa8")
#let c-lrev = rgb("#6fa8dc")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧年代列（x 0..120）
  rect(0, 8, 120, 2048, fill: white, stroke: st(ink, 1.2pt))
  // 右侧极性条带底色（正极性粉红）
  rect(120, 8, 540, 2048, fill: c-normal, stroke: st(ink, 1.4pt))

  // ---- 各纪/世分界 ----
  // 新生代内部世（x 28..118），左侧竖排 Cenozoic
  let ceno = ((0, 2.6, "第四纪"), (2.6, 5.3, "上新世"), (5.3, 23.0, "中新世"), (23.0, 34.0, "渐新世"), (34.0, 56.0, "始新世"), (56.0, 66.0, "古新世"))
  ln((28, 8), (28, Y(66)), stroke: st(ink, 1.0pt))
  for e in ceno {
    ln((28, Y(e.at(0))), (118, Y(e.at(0))), stroke: st(ink, 0.8pt))
    txt(72, (Y(e.at(0)) + Y(e.at(1))) / 2, e.at(2), size: 7.4pt)
  }
  txt(14, (Y(0) + Y(66)) / 2, [新生代], size: 8.0pt, angle: 90deg)

  // 其余纪（x 0..118）
  let periods = ((66, 145, "白垩纪"), (145, 200, "侏罗纪"), (200, 252, "三叠纪"), (252, 299, "二叠纪"), (299, 359, "石炭纪"), (359, 419, "泥盆纪"), (419, 443, "志留纪"), (443, 485, "奥陶纪"), (485, 541, "寒武纪"))
  for p in periods {
    ln((0, Y(p.at(0))), (118, Y(p.at(0))), stroke: st(ink, 0.9pt))
    txt(64, (Y(p.at(0)) + Y(p.at(1))) / 2, p.at(2), size: 8.4pt)
  }
  // 新元古代：左侧竖排 Neoproterozoic（x 0..22），右侧 Ediacaran/Cryogenian（x 26..118）
  ln((22, Y(541)), (22, Y(850)), stroke: st(ink, 0.9pt))
  ln((26, Y(541)), (118, Y(541)), stroke: st(ink, 0.9pt))
  ln((26, Y(541)), (26, Y(850)), stroke: st(ink, 0.9pt))
  ln((26, Y(635)), (118, Y(635)), stroke: st(ink, 0.9pt))
  txt(11, (Y(541) + Y(850)) / 2, [新元古代], size: 8.2pt, angle: 90deg)
  txt(64, (Y(541) + Y(635)) / 2, [埃迪卡拉纪], size: 9.0pt, angle: 90deg)
  txt(70, (Y(635) + Y(850)) / 2, [成冰纪], size: 9.0pt, angle: 90deg)

  // ---- 地磁极性条带 ----
  // 显生宙细条带（蓝=反极性）
  let bands = (0.0, 4.4, 5.4, 7.6, 10.8, 13.2, 15.0, 17.2, 20.4, 23.2, 25.5, 28.4, 30.4, 33.2, 35.4, 37.6, 40.4, 43.2, 45.8, 48.4, 51.4, 54.2, 56.4, 59.2, 61.6, 64.2, 66.8, 69.4, 72.2, 74.8, 77.4, 80.2, 83.0, 85.6, 88.2, 91.0, 93.8, 96.6, 99.4, 102.4, 105.4, 108.4, 111.4, 114.6, 118.0, 121.6, 125.4, 129.4, 133.6, 138.0, 142.8, 147.4, 152.6, 158.0, 163.6, 169.4, 175.4, 181.6, 188.0, 194.6, 201.4, 208.4, 215.6, 223.0, 230.6, 238.4, 244.0, 247.6, 250.8, 254.0)
  for a in bands {
    let w = 0.7 + 0.6 * calc.abs(calc.sin(a * 3.3))
    rect(120, Y(a), 540, Y(a + w), fill: c-rev, stroke: none)
  }
  // 晚古生代—中生代较宽的蓝色条带（原图 250–360 Ma 密集）
  for (a, d, c) in ((255, 5, c-rev), (262, 6, c-lrev), (270, 10, c-lrev), (282, 4, c-rev), (288, 6, c-lrev), (297, 5, c-rev), (305, 8, c-lrev), (316, 5, c-rev), (323, 9, c-lrev), (334, 5, c-rev), (341, 7, c-lrev), (350, 4, c-rev), (356, 5, c-lrev)) {
    rect(120, Y(a), 540, Y(a + d), fill: c, stroke: none)
  }
  for (a, d, c) in ((450, 5, c-rev), (455, 4, c-lrev), (478, 4, c-rev), (508, 5, c-rev), (523, 6, c-rev), (540, 4, c-rev)) {
    rect(120, Y(a), 540, Y(a + d), fill: c, stroke: none)
  }
  // 新元古代：600 Ma 附近窄蓝带；成冰纪大段浅蓝与深蓝
  for (a, d, c) in ((600, 5, c-rev), (640, 6, c-rev), (648, 10, c-lrev), (665, 6, c-rev), (672, 14, c-lrev), (690, 7, c-rev), (700, 14, c-lrev), (718, 6, c-rev), (726, 12, c-lrev), (740, 8, c-rev), (750, 12, c-lrev), (764, 5, c-rev), (782, 7, c-rev), (802, 5, c-lrev), (822, 5, c-rev), (840, 4, c-lrev)) {
    rect(120, Y(a), 540, Y(a + d), fill: c, stroke: none)
  }

  // 不确定区间：白色虚线 + 问号（约 600、665、735、770 Ma）
  for a in (602, 667, 738, 772) {
    draw.line(P(360, Y(a - 6)), P(360, Y(a + 6)), stroke: st(white, 1.5pt, dash: "dashed"))
    txt(360, Y(a), [?], size: 10pt, fill: white)
  }

  // 左侧年龄刻度（百万年，每 10 Ma 小刻度、每 50 Ma 标签）
  for a in range(0, 851, step: 10) {
    let len = if calc.rem(a, 50) == 0 { 14 } else { 7 }
    ln((0, Y(a)), (0 - len, Y(a)), stroke: st(ink, 0.8pt))
    if calc.rem(a, 50) == 0 {
      txt(-18, Y(a), str(a), size: 8.0pt, angle: 90deg)
    }
  }
  txt(-46, 1028, [百万年], size: 9.0pt, angle: 90deg)
})
