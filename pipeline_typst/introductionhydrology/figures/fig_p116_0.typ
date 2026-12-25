// =====================================================================
// 图 p116_0 —— 芬兰最大积雪深度（cm）分布示意图
// 原图：figures/fig_p116_0.png（299 × 497 px）
// 说明：原图为栅格分级地图；用简化矢量色块近似分级分布，保留全部图例与数值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8
#let H = 497 / 299 * W
#let u = W / 299
#let P(x, y) = (x * u, -y * u)

#let outline = ((148, 18), (168, 24), (190, 20), (212, 30), (224, 48), (220, 70), (208, 86),
  (230, 100), (250, 122), (268, 150), (270, 180), (252, 204), (270, 232), (278, 268),
  (270, 300), (252, 326), (272, 356), (284, 390), (278, 422), (258, 448), (234, 466),
  (206, 476), (180, 470), (156, 478), (132, 462), (112, 440), (98, 412), (92, 380),
  (98, 350), (92, 318), (84, 288), (78, 258), (82, 228), (92, 204), (102, 180),
  (108, 156), (118, 140), (134, 128), (128, 110), (138, 92), (132, 72), (138, 52), (142, 34))

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(299, 497), fill: white, stroke: none)

  let c80 = rgb("#0b2a5b")
  let c60 = rgb("#1c3f7a")
  let c40 = rgb("#2f5c9c")
  let c30 = rgb("#5a78b4")
  let c20 = rgb("#7189c2")
  let c10 = rgb("#93a7d2")
  let c5 = rgb("#b7c6e0")
  let c1 = rgb("#d6e1ed")
  let c0 = rgb("#e6e1d8")

  // 底色：40–60 cm
  draw.line(..outline.map(((x, y)) => P(x, y)), close: true, fill: c40, stroke: 0.4pt + luma(100))

  // 北部 >80 cm 与 60–80 cm
  let north80 = ((150, 20), (208, 24), (224, 46), (220, 70), (208, 86), (184, 96), (160, 82),
    (148, 60), (150, 40))
  draw.line(..north80.map(((x, y)) => P(x, y)), close: true, fill: c20, stroke: none)
  let far80 = ((162, 26), (196, 26), (204, 44), (190, 62), (170, 58), (156, 44))
  draw.line(..far80.map(((x, y)) => P(x, y)), close: true, fill: c80, stroke: none)
  let mid60 = ((132, 90), (180, 86), (230, 104), (252, 130), (266, 154), (264, 184), (210, 170),
    (160, 140), (134, 112))
  draw.line(..mid60.map(((x, y)) => P(x, y)), close: true, fill: c60, stroke: none)
  // 东部 60–80 带
  let east60 = ((218, 200), (268, 202), (278, 260), (270, 310), (250, 326), (240, 290), (240, 240))
  draw.line(..east60.map(((x, y)) => P(x, y)), close: true, fill: c60, stroke: none)

  // 中部 20–30 / 10–20 斑块
  let mid20 = ((96, 210), (128, 196), (170, 206), (210, 224), (238, 262), (236, 306), (206, 330),
    (166, 322), (130, 310), (100, 282), (90, 246))
  draw.line(..mid20.map(((x, y)) => P(x, y)), close: true, fill: c20, stroke: none)
  let mid10 = ((104, 232), (140, 224), (180, 236), (208, 268), (204, 296), (170, 300), (136, 292),
    (112, 272))
  draw.line(..mid10.map(((x, y)) => P(x, y)), close: true, fill: c10, stroke: none)
  let west10 = ((84, 300), (122, 302), (150, 330), (150, 362), (126, 378), (96, 360), (86, 330))
  draw.line(..west10.map(((x, y)) => P(x, y)), close: true, fill: c10, stroke: none)
  // 中北部 30–40
  let band30 = ((128, 130), (170, 144), (214, 172), (236, 200), (214, 220), (176, 198), (140, 174), (120, 150))
  draw.line(..band30.map(((x, y)) => P(x, y)), close: true, fill: c30, stroke: none)

  // 南部 10–20 与 5–10、1–5
  let south20 = ((100, 374), (130, 360), (170, 352), (210, 344), (252, 356), (274, 394), (266, 430),
    (238, 452), (196, 446), (156, 442), (124, 418))
  draw.line(..south20.map(((x, y)) => P(x, y)), close: true, fill: c20, stroke: none)
  let south10 = ((108, 408), (142, 398), (190, 400), (240, 410), (262, 430), (236, 452), (198, 456),
    (156, 446), (126, 428))
  draw.line(..south10.map(((x, y)) => P(x, y)), close: true, fill: c10, stroke: none)
  let south5 = ((122, 436), (158, 432), (200, 440), (242, 444), (258, 454), (226, 470), (186, 470),
    (150, 464))
  draw.line(..south5.map(((x, y)) => P(x, y)), close: true, fill: c5, stroke: none)
  let south1 = ((130, 458), (166, 456), (200, 462), (224, 470), (192, 476), (154, 472))
  draw.line(..south1.map(((x, y)) => P(x, y)), close: true, fill: c1, stroke: none)
  let south0 = ((96, 462), (118, 458), (120, 474), (104, 478))
  draw.line(..south0.map(((x, y)) => P(x, y)), close: true, fill: c0, stroke: none)

  // 轮廓线和内部行政边界（白色细线）
  draw.line(..outline.map(((x, y)) => P(x, y)), close: true, stroke: 0.4pt + luma(100))
  draw.line(P(150, 128), P(190, 138), P(228, 150), P(252, 178), stroke: 0.45pt + white)
  draw.line(P(120, 196), P(160, 190), P(206, 202), P(256, 206), stroke: 0.45pt + white)
  draw.line(P(94, 286), P(140, 280), P(190, 300), P(236, 304), P(272, 300), stroke: 0.45pt + white)
  draw.line(P(106, 366), P(150, 356), P(196, 360), P(244, 372), P(274, 390), stroke: 0.45pt + white)

  // 图例
  draw.content(P(12, 96), text(size: 9pt, weight: "bold")[cm], anchor: "west")
  let legend = ((c80, "> 80"), (c60, "60 - 80"), (c40, "40 - 60"), (c30, "30 - 40"),
    (c20, "20 - 30"), (c10, "10 - 20"), (c5, "5 - 10"), (c1, "1 - 5"), (c0, "< 1"))
  for (i, (col, label)) in legend.enumerate() {
    let y = 112 + i * 18.5
    draw.rect(P(12, y), P(32, y + 15.5), fill: col, stroke: 0.4pt + luma(110))
    draw.content(P(36, y + 7.5), text(size: 7.8pt)[#label], anchor: "west")
  }
})
