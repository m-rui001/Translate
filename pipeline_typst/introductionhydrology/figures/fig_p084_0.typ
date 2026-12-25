// =====================================================================
// 图 p084_0 —— 耶尔文佩（Järvenpää）—图苏拉（Tuusula）流域水系示意图
// 原图：figures/fig_p084_0.png（321 × 419 px）
// 说明：原图为地图；这里用简化手绘矢量线划重现流域边界、市界、湖泊与河流，
//       保留地名、图例与比例尺；边界形状为示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let H = 419 / 321 * W
#let u = W / 321
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(321, 419), fill: white, stroke: none)

  let lake = rgb("#a9c7e8")
  let water = rgb("#3f7cc0")

  // 湖泊：Tuusulanjärvi（中部狭长）、Rautajärvi（左下小湖）、Vanhankylänlahti（湖湾）
  let tuusula = ((152, 176), (166, 170), (182, 174), (196, 188), (210, 204), (224, 218), (232, 232),
    (224, 240), (210, 236), (198, 226), (184, 212), (170, 198), (158, 188))
  draw.line(..tuusula.map(((x, y)) => P(x, y)), close: true, fill: lake, stroke: water + 0.5pt)
  let rauta = ((64, 246), (78, 240), (90, 248), (88, 262), (74, 268), (62, 260))
  draw.line(..rauta.map(((x, y)) => P(x, y)), close: true, fill: lake, stroke: water + 0.5pt)
  let bay = ((242, 214), (254, 208), (262, 220), (256, 232), (244, 230))
  draw.line(..bay.map(((x, y)) => P(x, y)), close: true, fill: lake, stroke: water + 0.5pt)

  // 市界（黑色粗线，两条穿越流域）
  draw.line(P(108, 420), P(116, 360), P(130, 322), P(152, 292), P(176, 272), P(210, 250), P(248, 232), P(282, 218), P(321, 210), stroke: 1.2pt)
  draw.line(P(40, 330), P(84, 356), P(120, 380), P(160, 392), P(210, 392), P(260, 380), P(305, 350), stroke: 1.2pt)

  // 流域边界（虚线闭合多边形）
  let basin = ((58, 70), (92, 38), (140, 30), (190, 46), (232, 82), (262, 130), (282, 190),
    (292, 252), (280, 312), (248, 362), (200, 392), (144, 396), (92, 376), (52, 330),
    (32, 268), (30, 200), (40, 132))
  draw.line(..basin.map(((x, y)) => P(x, y)), close: true, stroke: 0.8pt + rgb("#c0392b"), dash: "dashed")

  // 河流（蓝色细线）
  // Myllyoja（北部入湖）
  draw.line(P(205, 58), P(198, 96), P(190, 128), P(186, 160), P(178, 174), stroke: 0.9pt + water)
  // Sarsalanoja（中部）
  draw.line(P(120, 90), P(112, 140), P(110, 190), P(116, 220), P(120, 224), stroke: 0.9pt + water)
  // Kivisillanoja（西部）
  draw.line(P(40, 160), P(62, 180), P(86, 196), P(112, 200), stroke: 0.9pt + water)
  // Purolanoja（西南）
  draw.line(P(36, 300), P(60, 288), P(86, 280), P(110, 284), P(128, 298), P(150, 306), stroke: 0.9pt + water)
  // Vuohikkaanoja（南部）
  draw.line(P(150, 392), P(150, 352), P(158, 318), P(176, 298), P(200, 280), P(214, 258), P(224, 240), stroke: 0.9pt + water)
  // 湖东侧小河
  draw.line(P(282, 168), P(262, 196), P(240, 218), stroke: 0.9pt + water)

  // 地名
  draw.content(P(196, 116), text(size: 7.5pt, weight: "bold", fill: luma(60))[雅文佩], anchor: "center")
  draw.content(P(132, 170), text(size: 7.5pt, weight: "bold", fill: luma(60))[图苏拉], anchor: "center")
  draw.content(P(196, 84), text(size: 6.5pt)[米利奥亚], anchor: "center", rotate: 68deg)
  draw.content(P(96, 150), text(size: 6.5pt)[萨尔萨拉诺亚], anchor: "center", rotate: 78deg)
  draw.content(P(66, 182), text(size: 6.5pt)[基维西利亚诺亚], anchor: "center", rotate: 15deg)
  draw.content(P(72, 296), text(size: 6.5pt)[普罗拉诺亚], anchor: "center", rotate: -12deg)
  draw.content(P(164, 344), text(size: 6.5pt)[沃希卡诺亚], anchor: "center", rotate: 74deg)
  draw.content(P(192, 196), text(size: 6pt)[图苏拉湖], anchor: "center", rotate: 42deg)
  draw.content(P(72, 254), text(size: 6pt)[劳塔湖], anchor: "center")
  draw.content(P(250, 202), text(size: 5.5pt)[万汉屈莱湾], anchor: "west")

  // 图例（左下）
  draw.line(P(10, 352), P(42, 344), stroke: 0.8pt + rgb("#c0392b"), dash: "dashed")
  draw.content(P(46, 349), text(size: 6.5pt)[集水区边界], anchor: "west")
  draw.line(P(10, 366), P(42, 362), stroke: 1.2pt)
  draw.content(P(46, 362), text(size: 6.5pt)[市镇边界], anchor: "west")

  // 比例尺
  draw.line(P(14, 400), P(74, 400), stroke: 1.3pt)
  draw.line(P(14, 396), P(14, 404), stroke: 0.8pt)
  draw.line(P(74, 396), P(74, 404), stroke: 0.8pt)
  draw.content(P(44, 392), text(size: 6.5pt)[1公里], anchor: "center")
})
