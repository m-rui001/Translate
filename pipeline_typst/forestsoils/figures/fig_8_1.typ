// =====================================================================
// 图 8.1 —— 土壤/生态系统服务金字塔概念框架
// 原图：figures/fig_8_1.png（936×796 px）
// 顶层黑色金字塔：Air quality、Wildlife Habitat、Recreation & aesthetics、
//   Waste decontamination、Crop & livestock production、Water for rural
//   and urban use；中层 Foundation 与三项 Ecosystem Attributes（Soil &
//   Site Stability / Hydrologic Function / Biotic Integrity）；下层指标
//   （Water erosion、Wind erosion、Soil Organic Matter Cycling、Raindrop
//   impact、Runoff rate、Wind/water erosion、Composition and Structure）；
//   底层为三项基础测量（Stability Kit、Gap Intercept、Line-point Intercept），
//   以简化矢量示意替代原照片。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 936
#let H = 796
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let ell(x, y, rx, ry, fill) = draw.circle(P(x, y), radius: ((rx + ry) / 2) * u, fill: fill, stroke: none)

#let poly(..pts, fill: none, stroke: none) = draw.line(..pts, close: true, fill: fill, stroke: stroke)
#let ink = rgb("#111111")
#let T(x, y, body, anchor: "center", size: 8.5pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let solidline(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.62, fill: ink))
#let dasharrow(a, b, d: (6pt, 3pt)) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: 1.3pt, dash: d), mark: (end: "stealth", scale: 0.62, fill: ink))
#let dotarrow(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: 1.3pt, dash: (1.4pt, 2.2pt)), mark: (end: "stealth", scale: 0.62, fill: ink))

#let soilphoto(x0, y0, w, h) = {
  // 简化土壤照片底板（土色 + 纹理斑点）
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#c8a080"), stroke: none)
  for i in range(40) {
    let px = x0 + 10 + calc.rem(i * 37, w - 20)
    let py = y0 + 12 + calc.rem(i * 23, h - 20)
    draw.circle(P(px, py), radius: 1.6 * u, fill: rgb("#b08a68"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 黑色金字塔 ----------
  poly(P(458, 6), P(928, 266), P(4, 266), fill: ink, stroke: none)
  let plines = ([空气质量], [野生动物栖息地], [游憩与美学], [废物净化], [作物与畜牧生产], [城乡用水])
  for (i, s) in plines.enumerate() {
    T(460, 42 + i * 27, s, size: 9pt, fill: white, weight: "bold")
  }

  // ---------- Foundation 与属性 ----------
  draw.rect(P(28, 269), P(748, 316), stroke: (paint: ink, thickness: 1.6pt), fill: white)
  T(388, 296, [基础], size: 9pt, weight: "bold")
  draw.rect(P(28, 316), P(748, 379), stroke: (paint: ink, thickness: 1.6pt), fill: white)
  for xx in (212, 400, 588) { draw.line(P(xx, 316), P(xx, 379), stroke: (paint: ink, thickness: 1.6pt)) }
  T(120, 340, [土壤与立地], size: 9pt, weight: "bold"); T(120, 360, [稳定性], size: 9pt, weight: "bold")
  T(306, 343, [水文], size: 9pt, weight: "bold"); T(306, 363, [功能], size: 9pt, weight: "bold")
  T(486, 340, [生物], size: 9pt, weight: "bold"); T(486, 360, [完整性], size: 9pt, weight: "bold")

  // ---------- 指标框 ----------
  // Water erosion（实线框）
  draw.rect(P(42, 430), P(126, 485), stroke: (paint: ink, thickness: 1.6pt), fill: white)
  T(84, 452, [水], size: 8.5pt); T(84, 470, [蚀], size: 8.5pt)
  // Wind erosion（实线框）
  draw.rect(P(178, 430), P(268, 485), stroke: (paint: ink, thickness: 1.6pt), fill: white)
  T(223, 452, [风], size: 8.5pt); T(223, 470, [蚀], size: 8.5pt)
  // Soil Organic Matter Cycling（点线框）
  draw.rect(P(138, 512), P(242, 622), stroke: (paint: ink, thickness: 1.6pt, dash: (1.4pt, 2.2pt)), fill: white)
  T(190, 542, [土壤], size: 8.5pt); T(190, 560, [有机质], size: 8.5pt); T(190, 578, [循环], size: 8.5pt); T(190, 596, [], size: 8.5pt)
  // Raindrop impact（虚线框）
  draw.rect(P(480, 455), P(600, 510), stroke: (paint: ink, thickness: 1.6pt, dash: (6pt, 3pt)), fill: white)
  T(540, 478, [雨滴], size: 8.5pt); T(540, 496, [打击], size: 8.5pt)
  // Runoff rate（虚线框）
  draw.rect(P(324, 535), P(434, 588), stroke: (paint: ink, thickness: 1.6pt, dash: (6pt, 3pt)), fill: white)
  T(379, 557, [径流], size: 8.5pt); T(379, 575, [速率], size: 8.5pt)
  // Wind/water erosion（实线框）
  draw.rect(P(480, 535), P(580, 610), stroke: (paint: ink, thickness: 1.6pt), fill: white)
  T(530, 560, [风蚀/], size: 8.5pt); T(530, 578, [水蚀], size: 8.5pt); T(530, 596, [], size: 8.5pt)
  // Composition and Structure（点线框）
  draw.rect(P(630, 445), P(750, 515), stroke: (paint: ink, thickness: 1.6pt, dash: (1.4pt, 2.2pt)), fill: white)
  T(690, 466, [组成与], size: 8.5pt); T(690, 484, [结构], size: 8.5pt); T(690, 502, [], size: 8.5pt)

  // ---------- 指标 → 属性 箭头 ----------
  solidline((84, 430), (112, 379))
  solidline((223, 430), (245, 379))
  dotarrow((242, 570), (588, 379))
  dasharrow((540, 455), (430, 379), d: (5pt, 4pt))
  dasharrow((540, 455), (300, 379), d: (5pt, 4pt))
  dasharrow((379, 535), (379, 379))
  dasharrow((434, 555), (267, 379))
  dasharrow((480, 560), (410, 379))
  dotarrow((690, 515), (690, 379))
  dotarrow((690, 445), (480, 379))
  dasharrow((580, 570), (742, 596), d: (6pt, 4pt))
  solidline((490, 535), (214, 379))
  solidline((138, 622), (84, 485))
  // 箭头连接到底部测量照片
  solidline((84, 485), (70, 604))
  solidline((350, 560), (360, 604))
  solidline((500, 610), (510, 604))
  dotarrow((690, 515), (690, 604))

  // ---------- 右侧层级标题 ----------
  T(842, 105, [生态系统], size: 9pt, weight: "bold"); T(842, 128, [服务], size: 9pt, weight: "bold")
  T(842, 360, [生态系统], size: 9pt, weight: "bold"); T(842, 383, [属性], size: 9pt, weight: "bold")
  T(842, 660, [指标], size: 9pt, weight: "bold")
  T(842, 730, [基础], size: 9pt, weight: "bold"); T(842, 753, [测量], size: 9pt, weight: "bold")

  // ---------- 底部三个基础测量（简化矢量示意） ----------
  soilphoto(28, 604, 222, 154)
  // 稳定性试剂盒：两个格盘
  poly(P(55, 650), P(115, 640), P(120, 700), P(60, 710), fill: rgb("#d8d0c0"), stroke: (paint: ink, thickness: 0.8pt))
  for r in range(4) { for c in range(4) {
    poly(P(62 + c * 13, 654 + r * 12 - c * 2), P(72 + c * 13, 652 + r * 12 - c * 2), P(72 + c * 13, 662 + r * 12 - c * 2), P(62 + c * 13, 664 + r * 12 - c * 2), fill: rgb("#b8a888"), stroke: (paint: ink, thickness: 0.5pt))
  } }
  poly(P(130, 640), P(190, 632), P(194, 690), P(134, 698), fill: rgb("#d8d0c0"), stroke: (paint: ink, thickness: 0.8pt))
  for r in range(4) { for c in range(4) {
    draw.circle(P(142 + c * 13, 650 + r * 12 - c * 2), radius: 4 * u, fill: rgb("#8a7a5a"), stroke: (paint: ink, thickness: 0.5pt))
  } }
  // 间隙截获：两条卷尺 + 手
  soilphoto(270, 604, 200, 154)
  draw.line(P(282, 682), P(462, 670), stroke: (paint: rgb("#8aa0b0"), thickness: 5pt))
  poly(P(300, 640), P(330, 630), P(350, 655), P(320, 668), fill: rgb("#c89a8a"), stroke: none)
  poly(P(400, 630), P(435, 636), P(430, 668), P(398, 660), fill: rgb("#c89a8a"), stroke: none)
  // 线点截获：白色卷尺斜线 + 靴子
  soilphoto(484, 604, 260, 154)
  draw.line(P(560, 606), P(735, 752), stroke: (paint: rgb("#e8e8e8"), thickness: 4pt))
  poly(P(575, 640), P(615, 630), P(625, 690), P(595, 700), fill: rgb("#2a4a8a"), stroke: none)
  ell(605, 712, 20, 10, rgb("#222222"))

  // 三个测量标签
  T(128, 778, [稳定性测定盒], size: 9pt, weight: "bold")
  T(370, 778, [间隙截获法], size: 9pt, weight: "bold")
  T(615, 778, [线点截距法], size: 9pt, weight: "bold")
})
