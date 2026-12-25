// =====================================================================
// 图 55.2 —— 意义体验与连贯感的循环模型（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_55_2.png（1500×1197 px）
//
// 五个蓝色圆角框排成一圈，由深蓝弯箭头顺时针连接：
// 追寻意义/存在好奇 → 核心价值观与内在驱动 → 探索生活领域 →
// 生命投入/意义/活力 → 内外一致的连贯感 → 回到追寻意义。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 1197
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-box = rgb("#4A7EBB")
#let c-edge = rgb("#2E4E8C")
#let box-stroke = stroke(paint: c-edge, thickness: 1.6pt)
#let arrow-stroke = stroke(paint: c-edge, thickness: 1.6pt)
#let arrow-mark = (end: "stealth", fill: c-edge, size: 6pt)

// 蓝色圆角框 + 白色居中多行文字
#let node(x0, y0, x1, y1, ys, rows) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 30 * u, fill: c-box, stroke: box-stroke)
  for (i, body) in rows.enumerate() {
    draw.content(
      P((x0 + x1) / 2, ys.at(i)),
      text(font: ("Calibri", "Arial"), size: 10pt, fill: white, body),
      anchor: "center",
    )
  }
}

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 五个节点 ----
  node(530, 5, 963, 278, (130, 170), (
    [寻找意义，],
    [存在的好奇心],
  ))
  node(1048, 359, 1496, 635, (440, 480, 520, 560), (
    [核心价值观和内在],
    [驱动力，程度],
    [显着的灵活性],
    [生活领域],
  ))
  node(870, 908, 1318, 1195, (1005, 1043, 1081, 1119, 1157), (
    [探索自己的专业],
    [活动、内心感受],
    [关系质量，],
    [存在问题，其他],
    [重要的生活领域],
  ))
  node(189, 910, 633, 1192, (1028, 1066, 1104), (
    [生活投入，],
    [意义、热情、活力、],
    [做一个现实的理想主义者],
  ))
  node(3, 359, 483, 635, (481, 520), (
    [连贯感来自],
    [现实生活中的内外],
  ))

  // ---- 顺时针弯箭头 ----
  draw.catmull(P(1008, 200), P(1080, 220), P(1130, 260), P(1170, 320), stroke: arrow-stroke, mark: arrow-mark)
  draw.catmull(P(1300, 655), P(1320, 740), P(1290, 800), P(1220, 870), stroke: arrow-stroke, mark: arrow-mark)
  draw.catmull(P(790, 1090), P(740, 1100), P(700, 1095), P(670, 1090), stroke: arrow-stroke, mark: arrow-mark)
  draw.catmull(P(260, 900), P(230, 830), P(210, 740), P(200, 660), stroke: arrow-stroke, mark: arrow-mark)
  draw.catmull(P(300, 345), P(350, 290), P(410, 240), P(470, 205), stroke: arrow-stroke, mark: arrow-mark)
})
