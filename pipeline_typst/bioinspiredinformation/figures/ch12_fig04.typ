// =====================================================================
//  图 ch12_fig04 —— 耳蜗基底膜行波与频率位置编码
//  声波经镫骨推动卵圆窗，在耳蜗淋巴液中形成自 BASE 向 APEX 传播的行波；
//  不同时刻（淡黄/绿色曲线）基底膜位移包络不同，APEX 处经蜗孔释放压力。
//  原图：figures/ch12_fig04.png（685×347）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 347, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 347 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let beige = rgb("#e8dcc0")
#let greenb = rgb("#a9c8a0")
#let orange = rgb("#e0b080")
#let lime = rgb("#a8b820")

#context canvas({
  draw.rect(P(0, 0), P(685, 347), fill: white, stroke: none)

  // ---------- 耳蜗腔体（简化楔形）----------
  // 上：前庭阶（米黄色）
  draw.line(P(175, 40), P(650, 62), P(650, 190), P(170, 128), stroke: st(rgb("#8a8a8a"), 1.0pt), fill: beige, close: true)
  // 下：鼓阶（浅绿色）
  draw.line(P(160, 188), P(650, 196), P(650, 265), P(175, 280), stroke: st(rgb("#8a8a8a"), 1.0pt), fill: greenb, close: true)
  // 基底膜（水平蓝线）
  draw.line(P(175, 188), P(650, 192), stroke: st(rgb("#2f6fb5"), 3.5pt))
  // 蜗孔（APEX 端开口）
  draw.line(P(650, 192), P(650, 196), stroke: st(rgb("#2f6fb5"), 1.5pt))

  // ---------- 卵圆窗与镫骨 ----------
  rect(168, 72, 182, 112, fill: rgb("#c8c8c8"), stroke: st(ink, 1.2pt))
  rect(140, 72, 168, 110, fill: rgb("#b0b0b0"), stroke: st(ink, 1.4pt))
  rect(152, 56, 166, 126, fill: rgb("#d0d0d0"), stroke: st(ink, 1.2pt))
  txt(152, 134, [镫骨], size: 9pt)
  draw.line(P(156, 128), P(160, 112), stroke: st(ink, 0.6pt))

  // ---------- 声波波形（橙色正弦）----------
  let wave = ()
  for i in range(40) {
    let x = 12 + i * 3.6
    let y = 86 + 12 * calc.sin(i * 1.3)
    wave.push((x, y))
  }
  curve(wave, stroke: st(rgb("#e08a30"), 1.8pt))
  txt(56, 116, [声波], size: 9pt)
  draw.line(P(68, 122), P(68, 142), stroke: st(rgb("#e08a30"), 0.8pt))

  // 双向红箭头（卵圆窗振动）
  arr((190, 92), (232, 92), col: rgb("#c04020"), t: 2.2pt, scale: 0.45, both: true)
  txt(220, 110, [卵圆窗], size: 9pt)
  txt(220, 140, [前庭阶], size: 9pt)
  txt(220, 218, [鼓阶], size: 9pt)

  // 圆窗
  draw.circle(P(172, 238), radius: 10 * u, fill: rgb("#c8c8c8"), stroke: st(ink, 1.2pt))
  txt(112, 178, [圆窗], size: 9pt)
  draw.line(P(150, 186), P(166, 232), stroke: st(ink, 0.6pt))

  // 行波方向箭头
  arr((235, 62), (305, 62), col: ink, t: 0.8pt, scale: 0.45)
  txt(270, 78, [方向], size: 9pt)
  txt(270, 90, [波传播], size: 9pt)

  // ---------- 基底膜位移行波（两条时刻曲线 + 包络）----------
  // 橙色位移包络（虚线与填充）
  let env-pts = ((205, 188), (240, 190), (280, 180), (320, 200), (360, 232), (410, 245), (450, 236), (490, 210), (520, 200), (560, 190), (620, 192))
  draw.line(..env-pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.8pt, dash: (3pt, 2pt)), smooth: true)
  let env2 = ((205, 188), (240, 188), (280, 196), (320, 178), (360, 152), (410, 132), (450, 140), (490, 172), (520, 186), (560, 192), (620, 192))
  draw.line(..env2.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.8pt, dash: (3pt, 2pt)), smooth: true)
  // 桃色包络区域
  draw.line(P(230, 190), P(320, 178), P(410, 132), P(490, 172), P(560, 192), P(560, 188), P(490, 210), P(410, 245), P(320, 200), P(230, 190), stroke: none, fill: rgb("#ecc8a0"), close: true)

  // 绿色行波曲线
  let w1 = ((205, 188), (250, 186), (290, 176), (330, 196), (370, 220), (400, 232), (430, 236), (460, 222), (490, 200), (520, 192), (560, 194), (600, 192), (640, 190))
  draw.line(..w1.map(p => P(p.at(0), p.at(1))), stroke: st(lime, 2pt), smooth: true)
  // 淡黄色另一时刻曲线
  let w2 = ((205, 188), (250, 190), (290, 198), (330, 182), (370, 160), (400, 148), (430, 150), (460, 166), (490, 184), (520, 192), (560, 190), (600, 192), (640, 190))
  draw.line(..w2.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e8d060"), 2pt), smooth: true)

  // 两个时刻点（黑点引线标注）
  circle(398, 148, 3.5, fill: ink, stroke: none)
  circle(398, 162, 3.5, fill: ink, stroke: none)
  txt(390, 90, [基底膜], size: 9pt)
  txt(390, 102, [被声音位移], size: 9pt)
  txt(390, 114, [在两个时间点], size: 9pt)
  draw.line(P(420, 118), P(398, 140), stroke: st(ink, 0.6pt))

  // ---------- 端部标注 ----------
  txt(620, 86, [蜗孔], size: 9pt)
  draw.line(P(622, 96), P(642, 188), stroke: st(ink, 0.6pt))
  txt(620, 240, [顶端], size: 10pt)
  txt(258, 286, [基部], size: 9pt)
  txt(398, 300, [包络], size: 9pt)
  txt(398, 314, [集合], size: 9pt)
  txt(398, 328, [波], size: 9pt)
  txt(490, 300, [基底], size: 9pt)
  txt(490, 314, [膜], size: 9pt)
  txt(490, 328, [静息], size: 9pt)
  draw.line(P(500, 286), P(520, 196), stroke: st(ink, 0.6pt))
})