// 图 8.8 若干倾斜与水平表面上的自然对流边界层
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.02cm, height: 8.54cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1879
#let ph = 1103
#let u = 14.0 / pw * 1.5
// 原图 1879x1103（横向），图实际占约 1260x1480？保持 1879x1103
#let u = 14.0 / 1879.0 * 1.0
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 2.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 原图为竖向排版 1260x1480：按 1480 高、1103 宽？重新设置页面比例后面修正
  // ============ a) 热倾斜板 ============
  // 板（粗斜线）
  draw.line(P(330, 420), P(790, 90), stroke: 8.0pt)
  // 沿板向上发展的边界层
  draw.line(P(300, 450), P(385, 350), P(520, 240), P(720, 130), stroke: 2.6pt)
  draw.line(P(330, 420), P(420, 320), P(540, 220), stroke: 2.4pt)
  // 边界层分离羽流（上方）
  draw.line(P(600, 160), P(560, 100), P(590, 55), stroke: 2.6pt)
  draw.line(P(650, 130), P(640, 60), stroke: 2.6pt)
  // 箭头
  arrow((690, 150), (760, 100), stroke: 2.4pt)
  arrow((340, 390), (430, 320), stroke: 2.4pt)
  arrow((580, 150), (590, 80), stroke: 2.4pt)
  arrow((650, 120), (655, 60), stroke: 2.4pt)
  // g 箭头与 θ
  draw.line(P(900, 55), P(900, 280), stroke: 2.6pt)
  arrow((900, 280), (900, 330), stroke: 2.6pt)
  L(920, 310, [g], size: 14pt)
  // θ 角标注（顶部）
  draw.line(P(790, 90), P(880, 60), stroke: 1.8pt, dash: (8pt, 6pt))
  draw.line(P(880, 60), P(880, 150), stroke: 1.8pt)
  draw.line(P(880, 60), P(940, 70), stroke: 1.8pt)
  L(905, 45, [$theta$], size: 14pt)
  // 图注 a
  L(30, 520, [a) 热倾斜板], size: 15pt, anchor: "start")

  // ============ b) 冷倾斜板 ============
  draw.line(P(1010, 420), P(1560, 90), stroke: 8.0pt)
  // 边界层贴板向下，并有分离
  draw.line(P(980, 450), P(1080, 310), P(1260, 190), P(1530, 80), stroke: 2.6pt)
  draw.line(P(1010, 420), P(1120, 280), P(1330, 160), stroke: 2.4pt)
  // 上方与下方分离羽流
  draw.line(P(1450, 140), P(1390, 300), P(1385, 420), stroke: 2.6pt)
  draw.line(P(1500, 110), P(1470, 260), P(1480, 400), stroke: 2.6pt)
  draw.line(P(1260, 230), P(1230, 330), P(1225, 450), stroke: 2.6pt)
  draw.line(P(1200, 270), P(1190, 390), P(1180, 430), stroke: 2.6pt)
  // 流动箭头（向下）
  arrow((1070, 340), (990, 430), stroke: 2.4pt)
  arrow((1360, 200), (1260, 260), stroke: 2.4pt)
  arrow((1420, 190), (1390, 360), stroke: 2.4pt)
  arrow((1250, 250), (1225, 380), stroke: 2.4pt)
  // g 与 θ
  draw.line(P(1690, 60), P(1690, 290), stroke: 2.6pt)
  arrow((1690, 290), (1690, 340), stroke: 2.6pt)
  L(1710, 320, [g], size: 14pt)
  draw.line(P(1560, 90), P(1650, 70), stroke: 1.8pt, dash: (8pt, 6pt))
  draw.line(P(1650, 70), P(1650, 160), stroke: 1.8pt)
  draw.line(P(1650, 70), P(1710, 80), stroke: 1.8pt)
  L(1672, 52, [$theta$], size: 14pt)
  L(880, 520, [b) 冷倾斜板], size: 15pt, anchor: "start")

  // ============ c) 热水平板（下表面冷却，下方上升流） ============
  draw.line(P(250, 760), P(1050, 760), stroke: 8.0pt)
  // 下方边界层与上升羽流
  draw.line(P(200, 790), P(180, 930), P(230, 1000), P(400, 1010), P(560, 950), P(660, 800), stroke: 2.8pt)
  draw.line(P(330, 800), P(360, 900), P(480, 960), P(600, 930), P(700, 800), stroke: 2.4pt)
  draw.line(P(1060, 790), P(1120, 900), P(1090, 1000), P(960, 1010), P(820, 950), P(720, 810), stroke: 2.8pt)
  draw.line(P(1000, 790), P(1020, 900), P(960, 950), P(860, 900), P(780, 800), stroke: 2.4pt)
  arrow((300, 900), (320, 800), stroke: 2.4pt)
  arrow((430, 970), (480, 850), stroke: 2.4pt)
  arrow((620, 880), (660, 790), stroke: 2.4pt)
  arrow((800, 900), (760, 800), stroke: 2.4pt)
  arrow((900, 960), (840, 850), stroke: 2.4pt)
  // g 箭头（右侧竖直向下）
  draw.line(P(1160, 520), P(1160, 900), stroke: 2.6pt)
  arrow((1160, 900), (1160, 970), stroke: 2.6pt)
  L(1190, 560, [g], size: 14pt)
  L(585, 1065, [c) 热水平板], size: 15pt, anchor: "center")
  L(585, 1110, [[(θ = 90°)]], size: 15pt, anchor: "center")

  // ============ d) 冷水平板（上表面冷却，鸟笼状向下流动） ============
  draw.line(P(1150, 815), P(1740, 815), stroke: 8.0pt)
  // 上方罩形边界层
  draw.line(P(1090, 870), P(1100, 760), P(1300, 700), P(1500, 690), P(1700, 700), P(1770, 740), P(1790, 820), P(1750, 870), stroke: 2.8pt)
  draw.line(P(1140, 870), P(1180, 800), P(1380, 760), P(1550, 760), P(1720, 800), P(1750, 860), stroke: 2.4pt)
  // 下方下降羽流（两个拱形）
  draw.line(P(1150, 840), P(1200, 920), P(1260, 980), stroke: 2.6pt)
  draw.line(P(1320, 840), P(1360, 900), P(1370, 970), stroke: 2.6pt)
  draw.line(P(1520, 840), P(1480, 900), P(1470, 970), stroke: 2.6pt)
  draw.line(P(1720, 840), P(1680, 920), P(1650, 990), stroke: 2.6pt)
  // 中间小箭头
  arrow((1200, 850), (1230, 950), stroke: 2.2pt)
  arrow((1680, 850), (1650, 950), stroke: 2.2pt)
  // 文字
  L(1310, 555, [d) 冷水平板], size: 15pt, anchor: "start")
  L(1430, 605, [[(θ = 90°)]], size: 15pt, anchor: "start")
})
