// =====================================================================
// 图 19.1 —— 压力管道（Druckrohr）布置与岔管（K1–K5）工程图
// 原图：figures/fig19.1.png（1258×1051 px）
// 语义：左侧进水口 FP1 经岔管分为通往各机组的支管 K1–K5；
//   右上为锥管视图 Ansicht A-A，左上为断面 q-a，左下为断面 b-b；
//   右侧标有 Machine-Achse、Liefergrenze DINGLER 及各段长度；
//   底部为图纸栏（Stückz. / Benennung / Teil / Werkstoff / Bemerk）。
//   以下为保留全部主要文字、标注与管线拓扑的简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1258
#let H = 1051
#let u = 16.0 / W
#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "de", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#222222")
#let gray = rgb("#9a9a9a")
#let lw = (paint: ink, thickness: 0.75pt)
#let th = (paint: ink, thickness: 0.4pt)
#let dotted = (paint: ink, thickness: 0.45pt, dash: (4pt, 2.5pt))

#let ln(a, b, s: lw) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
#let txt(x, y, body, size: 7pt, anchor: "center", style: "normal", fill: ink, angle: 0deg, weight: "regular") = {
  let c = text(font: ("Times New Roman", "Noto Serif SC"), size: size, fill: fill, style: style, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
// 管线：粗黑边 + 浅灰填充的双线带
#let pipe(pts, wpt: 8pt) = {
  let ps = pts.map(p => P(p.at(0), p.at(1)))
  let col = (paint: rgb("#2a2a2a"), thickness: wpt + 1.6pt)
  draw.line(..ps, stroke: col)
  draw.line(..ps, stroke: (paint: rgb("#e6e6e6"), thickness: wpt))
  // 中心线
  draw.line(..ps, stroke: (paint: rgb("#808080"), thickness: 0.4pt, dash: (5pt, 3pt)))
}
// 法兰：在管线上画一组垂直短粗线
#let flange(x, y, ang, len: 34, n: 2) = {
  for i in range(n) {
    let d = i * 7 - (n - 1) * 3.5
    let dx = d * calc.cos(ang)
    let dy = d * calc.sin(ang)
    let hx = len / 2 * calc.cos(ang + 90deg)
    let hy = len / 2 * calc.sin(ang + 90deg)
    ln((x + dx - hx, y + dy - hy), (x + dx + hx, y + dy + hy), s: (paint: ink, thickness: 1.6pt))
  }
}
// 机组/闸室框
#let chamber(x0, y0, x1, y1, name) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#f2f2f2"), stroke: lw)
  for yy in range(y0 + 12, step: 22, y1 - 4) { ln((x0, yy), (x1, yy), s: th) }
  txt((x0 + x1) / 2, y0 - 12, name, size: 8.5pt)
}
// 弯曲箭头（受力/水流方向）
#let arrow(a, b, s: (paint: ink, thickness: 1.0pt)) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s, mark: (end: "stealth", scale: 0.5, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左侧文字 ----------
  txt(40, 65, [40640 kg], size: 7.5pt, anchor: "west")
  txt(25, 150, [压力], size: 7.5pt, anchor: "west")
  txt(25, 166, [管壁], size: 7.5pt, anchor: "west")
  txt(25, 182, [0 t], size: 7.5pt, anchor: "west")
  txt(25, 845, [外力], size: 7pt, anchor: "west")
  txt(25, 880, [评估], size: 7pt, anchor: "west")
  txt(25, 905, [= 力], size: 7pt, anchor: "west")
  txt(25, 930, [= 力], size: 7pt, anchor: "west")

  // ---------- 左上：断面 q-a ----------
  txt(400, 30, [q-a], size: 8pt, style: "italic")
  ln((300, 45), (490, 45), s: th)
  draw.line(P(298, 110), P(360, 120), P(390, 80), P(390, 148), P(360, 125), P(298, 118), close: true, stroke: lw)
  draw.circle(P(430, 115), radius: 38 * u, fill: white, stroke: lw)
  draw.circle(P(430, 115), radius: 30 * u, fill: none, stroke: th)
  ln((392, 115), (468, 115), s: dotted)
  ln((430, 78), (430, 152), s: dotted)
  draw.rect(P(486, 58), P(496, 173), fill: rgb("#eeeeee"), stroke: lw)
  ln((470, 60), (480, 60), s: th); ln((470, 170), (480, 170), s: th)
  // 重量标注 372/2
  ln((500, 72), (500, 92), s: lw)
  txt(512, 70, [372], size: 7pt); txt(518, 84, [2], size: 7pt)
  ln((500, 155), (500, 175), s: lw)
  txt(512, 152, [372], size: 7pt); txt(518, 166, [2], size: 7pt)

  // ---------- 右上：锥管视图 Ansicht A-A ----------
  txt(760, 35, [V.I. 层地下室顶板], size: 8pt, style: "italic")
  txt(1000, 35, [视图 A-A], size: 8pt, style: "italic")
  // 锥形管：左端粗（620,95）、右端细（940,100）
  draw.line(P(620, 62), P(940, 82), P(940, 118), P(620, 130), close: true, fill: rgb("#f4f4f4"), stroke: lw)
  // 管内分段线
  for xx in (690, 760, 820, 880) {
    let t = (xx - 620) / 320
    ln((xx, 62 + 22 * t), (xx, 128 - 8 * t), s: th)
  }
  // 左端椭圆口
  draw.circle(P(620, 96), radius: 34 * u, fill: white, stroke: lw)
  draw.circle(P(620, 96), radius: 28 * u, fill: white, stroke: th)
  ln((610, 96), (632, 96), s: th)
  txt(720, 82, [5°20′], size: 8pt, style: "italic")
  // 右端小矩形
  ln((946, 82), (946, 118), s: th)
  draw.rect(P(950, 86), P(962, 114), fill: white, stroke: lw)

  // ---------- 主线：进水口 FP1 ----------
  // 进水口箱体（左中）
  draw.rect(P(182, 432), P(252, 540), fill: rgb("#f2f2f2"), stroke: lw)
  draw.line(P(160, 450), P(182, 450), P(182, 522), P(160, 522), close: true, fill: rgb("#e0e0e0"), stroke: lw)
  ln((182, 486), (252, 486), s: dotted)
  txt(215, 418, [FP1], size: 8.5pt, style: "italic")
  txt(245, 568, [4064 t], size: 7pt, style: "italic")

  // 管道主干：FP1 → 岔管点 J1
  pipe(((252, 478), (400, 420), (560, 340)), wpt: 12pt)
  // 岔管点 J1 处阀门/法兰
  flange(560, 340, 40deg, len: 46, n: 2)
  txt(535, 292, [372 t], size: 7.5pt, style: "italic")
  arrow((535, 300), (552, 332))
  txt(560, 360, [a], size: 7.5pt, style: "italic")

  // ---------- 上支管：J1 → K2（斜向右上再弯向右） ----------
  pipe(((560, 340), (690, 255), (780, 205)), wpt: 12pt)
  // K2 弯头与机组
  pipe(((780, 205), (840, 178), (900, 182)), wpt: 12pt)
  flange(610, 305, -33deg, len: 44)
  flange(760, 220, -30deg, len: 44)
  txt(700, 148, [K 2], size: 8.5pt, style: "italic")
  arrow((720, 158), (770, 195))
  // 弯头附近尺寸/受力标注
  txt(655, 205, [2364 t/m], size: 7pt, angle: -32deg)
  txt(735, 160, [293 t/m], size: 7pt, angle: -25deg)
  txt(800, 258, [243 t/m], size: 7pt, angle: 20deg)
  // 上支管末端竖向小段
  pipe(((890, 180), (890, 230)), wpt: 9pt)
  draw.rect(P(864, 168), P(910, 190), fill: rgb("#e8e8e8"), stroke: lw)

  // ---------- 中支管：J1 → K3 机组室 ----------
  pipe(((560, 342), (640, 390), (700, 450)), wpt: 12pt)
  flange(660, 405, 38deg, len: 44)
  flange(742, 478, 15deg, len: 44)
  pipe(((700, 450), (790, 455)), wpt: 12pt)
  // K3 机组室（竖长矩形）
  chamber(790, 288, 928, 470, "K 3")
  ln((790, 470), (790, 470), s: lw)
  pipe(((790, 455), (770, 455)), wpt: 10pt)
  // 剖切箭头 A-A
  arrow((700, 320), (728, 320), s: th); txt(738, 320, [A], size: 8pt, style: "italic")
  arrow((1000, 320), (972, 320), s: th); txt(962, 320, [A], size: 8pt, style: "italic")

  // ---------- 下支管：FP1 → K1 弯头 → K4 ----------
  pipe(((252, 515), (350, 580), (450, 640)), wpt: 12pt)
  flange(300, 552, 30deg, len: 44)
  flange(410, 622, 30deg, len: 44)
  pipe(((450, 640), (520, 655)), wpt: 12pt)
  // 弯头处粗法兰
  flange(505, 652, 8deg, len: 48, n: 3)
  txt(480, 588, [K 1], size: 8.5pt, style: "italic")
  arrow((492, 600), (505, 635))
  // 继续向右到 K4
  pipe(((520, 655), (760, 660)), wpt: 12pt)
  flange(600, 657, 0deg, len: 46)
  flange(690, 658, 0deg, len: 46)
  pipe(((760, 660), (790, 660)), wpt: 11pt)
  // K4 机组室
  chamber(790, 612, 928, 710, "K 4")
  // K4 上方标注
  txt(850, 645, [59.5 t/m], size: 7pt)
  txt(850, 690, [59.5 t/m], size: 7pt)
  txt(955, 632, [34.6 t/m], size: 7pt)
  txt(952, 692, [34.6 t/m], size: 7pt)
  txt(1090, 700, [(-12.3 t/m)], size: 7pt)

  // ---------- K4 向下 → K5 ----------
  pipe(((820, 710), (820, 840)), wpt: 12pt)
  flange(820, 770, 90deg, len: 44)
  pipe(((820, 840), (820, 870)), wpt: 12pt)
  // K5 机组室
  chamber(790, 870, 928, 935, "K 5")
  txt(850, 905, [41.2 t/m], size: 7pt)
  txt(955, 872, [18.5 t/m], size: 7pt)
  txt(955, 935, [18.5 t/m], size: 7pt)
  txt(1090, 890, [(-27.2 t/m)], size: 7pt)
  txt(660, 900, [+30.4 t/m], size: 7pt)
  txt(795, 955, [41.2 t/m], size: 7pt)
  txt(790, 978, [42370], size: 7.5pt, style: "italic")

  // 斜向短管（K1 附近下接）
  pipe(((560, 680), (660, 760), (780, 850)), wpt: 11pt)
  flange(700, 795, 38deg, len: 44)
  txt(640, 745, [40⁰], size: 6.5pt, angle: 38deg)

  // 尺寸辅助点划线
  ln((770, 230), (770, 880), s: dotted)
  ln((940, 180), (940, 900), s: dotted)

  // ---------- 左中下部：断面 b-b ----------
  txt(500, 798, [B-B], size: 8pt, style: "italic")
  // 拱形断面：底座 + 圆拱 + 内圆
  ln((410, 902), (600, 902), s: lw)
  draw.line(P(410, 902), P(430, 890), P(450, 860), P(500, 842), P(550, 860), P(580, 890), P(600, 902), close: false, stroke: lw)
  draw.circle(P(505, 885), radius: 38 * u, fill: white, stroke: lw)
  draw.circle(P(505, 885), radius: 28 * u, fill: none, stroke: th)
  ln((440, 885), (570, 885), s: dotted)
  ln((505, 848), (505, 922), s: dotted)
  draw.rect(P(430, 900), P(580, 920), fill: rgb("#e8e8e8"), stroke: lw)

  // ---------- 标注与尺寸 ----------
  // 左侧
  txt(160, 548, [2200], size: 7pt)
  txt(160, 640, [KM 2265.0], size: 7pt)
  txt(140, 658, [供货边界], size: 7.5pt, style: "italic")
  txt(140, 672, [DINGLER], size: 8.5pt, style: "italic")
  arrow((170, 628), (178, 545))
  // R 7511
  txt(348, 775, [R 7511], size: 7.5pt, angle: -55deg)
  ln((330, 760), (370, 800), s: dotted)
  // 竖排轴标注
  txt(1104, 555, [机组轴线], size: 7.5pt, angle: -90deg)
  ln((1100, 360), (1100, 900), s: dotted)
  // 右侧尺寸与标高
  txt(1000, 330, [8600], size: 7.5pt, style: "italic")
  ln((940, 340), (1110, 340), s: th)
  txt(960, 430, [9330], size: 7.5pt, style: "italic")
  txt(1040, 408, [供货边界], size: 8pt, style: "italic")
  txt(1028, 425, [DINGLER], size: 9pt, style: "italic")
  txt(1160, 388, [10000], size: 7.5pt, angle: -90deg)
  ln((1148, 250), (1148, 510), s: th)
  txt(1160, 470, [3350], size: 7.5pt, angle: -90deg)
  ln((1148, 510), (1148, 600), s: th)
  txt(1160, 620, [10700], size: 7.5pt, angle: -90deg)
  ln((1148, 600), (1148, 830), s: th)
  txt(1160, 830, [10000], size: 7.5pt, angle: -90deg)
  ln((1148, 830), (1148, 950), s: th)
  txt(978, 670, [3600], size: 7.5pt, style: "italic")
  txt(1010, 792, [厂房墙], size: 7.5pt, style: "italic")
  arrow((1000, 805), (960, 800))
  txt(960, 905, [5000], size: 7.5pt, style: "italic")
  ln((930, 900), (1040, 900), s: th)
  txt(1130, 968, [KM 2309.57], size: 7pt)
  // 底部左侧桩号
  txt(240, 990, [KM 2267.20], size: 7.5pt)
  ln((220, 975), (210, 940), s: lw)

  // ---------- 底部图纸栏表格 ----------
  draw.rect(P(720, 988), P(1205, 1018), fill: white, stroke: lw)
  ln((770, 988), (770, 1018), s: th)
  ln((935, 988), (935, 1018), s: th)
  ln((1000, 988), (1000, 1018), s: th)
  ln((1075, 988), (1075, 1018), s: th)
  ln((1150, 988), (1150, 1018), s: th)
  txt(745, 1003, [件数], size: 6pt)
  txt(852, 1003, [名称], size: 6pt)
  txt(967, 1003, [部位], size: 6pt)
  txt(1037, 1003, [材料], size: 6pt)
  txt(1124, 1003, [备注], size: 6pt)
  txt(1177, 1003, [ ], size: 6pt)
})
