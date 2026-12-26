// =====================================================================
// 图 5.28 —— (a) 预制坯/模具/换能器装配剖视；(b) 换能器实物与 SG1–SG4 测点
// 原图：figures/fig05-28.png（658×315）
// 说明：(b) 左侧实物为灰度示意近似，右侧为线框结构图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 315
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 装配剖视图 ============
  // 预制坯（左侧灰色块，含中心通孔）
  draw.rect(P(26, 96), P(230, 136), fill: rgb("#b8b8b8"), stroke: none)
  draw.rect(P(26, 170), P(230, 226), fill: rgb("#b8b8b8"), stroke: none)
  draw.rect(P(26, 136), P(42, 170), fill: rgb("#b8b8b8"), stroke: none)
  draw.rect(P(112, 136), P(230, 170), fill: rgb("#8f8f8f"), stroke: none)
  // 中心孔内的芯轴/薄线
  ln((30, 153), (330, 153), t: 1.4pt)
  draw.rect(P(150, 140), P(330, 166), fill: rgb("#e6e6e6"), stroke: st(0.6pt, rgb("#444444")))
  // 上模（深灰）
  draw.line(P(118, 30), P(300, 30), P(300, 128), P(118, 128), P(118, 96), P(206, 96), P(206, 84),
    P(226, 84), P(226, 96), P(300, 96), P(300, 128), close: true,
    fill: rgb("#555555"), stroke: st(0.8pt, rgb("#333333")))
  // 重新用整齐轮廓：上模带凹口
  draw.rect(P(118, 30), P(300, 128), fill: rgb("#555555"), stroke: st(0.8pt, rgb("#333333")))
  draw.rect(P(150, 116), P(268, 128), fill: white, stroke: st(0.7pt, rgb("#333333")))
  // 下模
  draw.rect(P(118, 182), P(300, 280), fill: rgb("#555555"), stroke: st(0.8pt, rgb("#333333")))
  draw.rect(P(150, 182), P(268, 194), fill: white, stroke: st(0.7pt, rgb("#333333")))
  // 换能器（细长夹层，位于模具凹口）
  draw.rect(P(188, 128), P(292, 182), fill: rgb("#f4f4f4"), stroke: st(0.7pt, rgb("#333333")))
  draw.rect(P(188, 136), P(292, 144), fill: rgb("#c8c8c8"), stroke: st(0.5pt, rgb("#555555")))
  draw.rect(P(188, 166), P(292, 174), fill: rgb("#c8c8c8"), stroke: st(0.5pt, rgb("#555555")))
  draw.rect(P(214, 144), P(272, 166), fill: white, stroke: st(0.5pt, rgb("#777777")))
  // 右侧延伸块
  draw.rect(P(300, 96), P(324, 280), fill: white, stroke: st(0.7pt, rgb("#333333")))
  draw.rect(P(300, 140), P(354, 172), fill: rgb("#f2f2f2"), stroke: st(0.6pt, rgb("#333333")))
  // 引线与文字
  ln((268, 20), (270, 130), t: 0.7pt)
  txt(268, 12, [换能器], size: 10pt)
  ln((44, 110), (100, 112), t: 0.7pt)
  txt(26, 88, [预制坯], size: 10pt)
  ln((78, 268), (168, 232), t: 0.7pt)
  txt(58, 276, [模具], size: 10pt)
  txt(170, 302, [(a)], size: 11pt)

  // ============ (b) 换能器实物 + 结构图 ============
  // 左侧实物（螺纹轴 + 中央环槽）
  draw.rect(P(378, 126), P(530, 206), fill: rgb("#3a3a3a"), stroke: none)
  // 螺纹齿
  for i in range(18) {
    let x = 384 + i * 6
    draw.line(P(x, 126), P(x - 3, 138), stroke: st(2pt, rgb("#222222")))
    draw.line(P(x, 206), P(x - 3, 194), stroke: st(2pt, rgb("#222222")))
  }
  // 中央光杆与环槽
  draw.rect(P(452, 132), P(530, 200), fill: rgb("#5a5a5a"), stroke: none)
  draw.rect(P(462, 138), P(510, 194), fill: rgb("#2a2a2a"), stroke: none, radius: 8pt)
  draw.rect(P(470, 150), P(504, 182), fill: rgb("#6e6e6e"), stroke: none, radius: 6pt)
  // 传感器环（椭圆轮廓）
  draw.circle(P(488, 166), radius: (60 * u, 34 * u), fill: none, stroke: st(0.7pt, rgb("#444444")))
  ln((405, 90), (372, 126), t: 0.7pt)
  txt(398, 80, [结构], size: 10pt)
  // 比例尺 5 mm
  draw.line(P(382, 236), P(406, 236), stroke: st(0.9pt, black))
  draw.line(P(382, 231), P(382, 241), stroke: st(0.9pt, black))
  draw.line(P(406, 231), P(406, 241), stroke: st(0.9pt, black))
  txt(398, 258, [5 mm], size: 10pt)

  // 右侧线框图（换能器放大：胶囊形外壳）
  draw.circle(P(572, 160), radius: (56 * u, 42 * u), fill: rgb("#f6f6f6"), stroke: st(0.7pt, rgb("#444444")))
  // 左端圆环
  draw.circle(P(534, 160), radius: (10 * u, 28 * u), fill: none, stroke: st(0.6pt, rgb("#555555")))
  draw.circle(P(542, 160), radius: (10 * u, 28 * u), fill: none, stroke: st(0.6pt, rgb("#555555")))
  // 右端圆环
  draw.circle(P(612, 160), radius: (10 * u, 28 * u), fill: none, stroke: st(0.6pt, rgb("#555555")))
  draw.circle(P(604, 160), radius: (10 * u, 28 * u), fill: none, stroke: st(0.6pt, rgb("#555555")))
  // 中央压电块
  draw.rect(P(566, 146), P(592, 174), fill: rgb("#b8b8b8"), stroke: st(0.6pt, rgb("#444444")))
  draw.rect(P(572, 140), P(586, 180), fill: rgb("#8f8f8f"), stroke: st(0.5pt, rgb("#444444")))
  // SG 测点
  let sg(x, y) = draw.rect(P(x - 5, y - 5), P(x + 5, y + 5), fill: rgb("#333333"), stroke: none)
  sg(562, 152)
  sg(596, 152)
  sg(596, 168)
  sg(562, 168)
  // SG 标签与引线（错开排布，避免与“结构”等标签相压）
  txt(475, 108, [$"SG1"$], size: 10pt)
  ln((484, 116), (558, 148), t: 0.6pt)
  txt(524, 86, [$"SG2"$], size: 10pt)
  ln((530, 94), (542, 140), t: 0.6pt)
  txt(584, 80, [$"SG3"$], size: 10pt)
  ln((586, 90), (588, 130), t: 0.6pt)
  txt(618, 120, [$"SG4"$], size: 10pt)
  ln((612, 128), (588, 160), t: 0.6pt)
  // 底部标签
  ln((578, 204), (570, 232), t: 0.6pt)
  txt(573, 244, [换能器], size: 10pt)
  txt(430, 302, [(b)], size: 11pt)
})
