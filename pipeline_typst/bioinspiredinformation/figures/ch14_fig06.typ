// =====================================================================
//  图 ch14_fig06 —— "水桶跷跷板"（buckets-on-seesaw）机械振荡模型与
//  等效张弛振荡电路：(a) 转轴 M、质量参考 m、比较器 Comparator、
//  持续供水（充电）与倒空（放电）；(b) 电源 V_c、电阻 R、电容 C 与
//  放电管（glow lamp）构成张弛振荡。
//  原图：figures/ch14_fig06.png（685×233）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 233, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 233 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 233), fill: white, stroke: none)

  // ================= (a) 跷跷板 =================
  txt(8, 18, [(a)], size: 11pt)
  // 刻度弧与参考
  txt(170, 34, [永久], size: 7pt)
  txt(170, 44, [供水], size: 7pt)
  txt(170, 54, [（充电）], size: 7pt)
  // 水管
  draw.line(P(160, 64), P(160, 98), stroke: st(ink, 1.4pt))
  // 左桶（蓝色）
  draw.line(P(132, 96), P(180, 96), P(176, 128), P(136, 128), close: true, fill: rgb("#9ac8e8"), stroke: st(ink, 1.4pt))
  // 右桶倾倒
  draw.line(P(268, 100), P(316, 88), P(320, 118), P(274, 132), close: true, fill: rgb("#9ac8e8"), stroke: st(ink, 1.4pt))
  // 水流
  for i in range(4) {
    draw.line(P(306 + i * 5, 132), P(300 + i * 5, 162), stroke: st(rgb("#2f8fd0"), 1.4pt))
  }
  txt(300, 176, [排空], size: 7pt)
  // 跷跷板横梁（倾斜）
  draw.line(P(100, 138), P(300, 104), stroke: st(ink, 2.4pt))
  // 支点三角（转轴 M）
  draw.line(P(190, 106), P(210, 106), P(200, 140), close: true, fill: rgb("#a8a8a8"), stroke: st(ink, 1.4pt))
  txt(200, 158, [M], size: 9pt, style: "italic")
  txt(200, 170, [跷跷板], size: 7pt)
  // 比较器
  draw.line(P(210, 90), P(240, 66), stroke: st(ink, 2pt))
  txt(256, 54, [比较器], size: 7pt)
  // 参考质量 m
  txt(64, 158, [质量基准 m], size: 7pt)
  draw.line(P(70, 170), P(70, 184), stroke: st(ink, 0.7pt))
  // 恢复弹簧/虚线
  draw.line(P(120, 120), P(220, 92), stroke: st(rgb("#c04020"), 0.8pt, dash: (3pt, 2pt)))

  // ================= (b) 等效电路 =================
  txt(360, 18, [(b)], size: 11pt)
  // 电源 V_c
  circle(400, 130, 16, fill: white, stroke: st(ink, 1.2pt))
  txt(400, 122, [+], size: 9pt)
  txt(400, 140, [−], size: 9pt)
  txt(368, 126, [V_c], size: 9pt)
  // 上导线与电阻 R
  draw.line(P(400, 114), P(400, 70), stroke: st(ink, 1.2pt))
  draw.line(P(400, 70), P(470, 70), stroke: st(ink, 1.2pt))
  rect(470, 62, 520, 78, fill: white, stroke: st(ink, 1.2pt))
  txt(495, 52, [R], size: 9pt)
  draw.line(P(520, 70), P(560, 70), stroke: st(ink, 1.2pt))
  // 节点与电容 C
  draw.line(P(560, 70), P(560, 160), stroke: st(ink, 1.2pt))
  draw.line(P(546, 160), P(574, 160), stroke: st(ink, 1.2pt))
  draw.line(P(546, 170), P(574, 170), stroke: st(ink, 1.2pt))
  txt(590, 166, [C], size: 9pt)
  draw.line(P(560, 170), P(560, 190), stroke: st(ink, 1.2pt))
  // 下导线到 V_c 负端
  draw.line(P(400, 146), P(400, 190), stroke: st(ink, 1.2pt))
  draw.line(P(400, 190), P(560, 190), stroke: st(ink, 1.2pt))
  // 放电管与开关支路
  draw.line(P(560, 70), P(600, 70), stroke: st(ink, 1.2pt))
  draw.line(P(600, 70), P(600, 110), stroke: st(ink, 1.2pt))
  circle(620, 90, 12, fill: white, stroke: st(ink, 1.2pt))
  txt(620, 88, [×], size: 9pt)
  draw.line(P(600, 70), P(608, 90), stroke: st(ink, 1pt))
  draw.line(P(632, 90), P(650, 90), stroke: st(ink, 1pt))
  txt(646, 60, [放电], size: 7pt)
  txt(646, 70, [（辉光管）], size: 7pt)
  // 虚线开关
  draw.line(P(600, 110), P(650, 110), stroke: st(ink, 1pt, dash: (3pt, 2pt)))
  draw.line(P(650, 110), P(650, 190), stroke: st(ink, 1pt))
  draw.line(P(600, 190), P(650, 190), stroke: st(ink, 1pt))
  // 电流 I 箭头
  arr((440, 70), (462, 70), col: ink, t: 0.7pt, scale: 0.35)
  txt(444, 58, [I], size: 8pt)
  // 节点标注
  txt(548, 54, [ ], size: 5pt)
})