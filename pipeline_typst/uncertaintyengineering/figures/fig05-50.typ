// =====================================================================
// 图 5.50 —— 减振器（带螺旋弹簧）总成剖视图与尺寸/部件标注
// 原图：figures/fig05-50.png（922×244）
// 说明：机械剖视图简化重绘（线框 + 剖面线）；弹簧、活塞、油腔与 853 mm 尺寸保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 922
#let H = 244
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.7pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let leader(x0, y0, x1, y1) = ln((x0, y0), (x1, y1), t: 0.5pt)
#let ctr(y, x0, x1) = draw.line(P(x0, y), P(x1, y), stroke: (paint: black, thickness: 0.35pt, dash: (8pt, 3pt, 1pt, 3pt)))
// 带剖面线的矩形
#let hrect(x0, y0, x1, y1, step: 6, t: 0.35pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(0.6pt, black))
  let h = y1 - y0
  let w = x1 - x0
  let d = -h
  while d < w {
    let xs = calc.max(0, d)
    let ys = xs - d
    let xe = calc.min(w, d + h)
    let ye = xe - d
    draw.line(P(x0 + xs, y0 + ys), P(x0 + xe, y0 + ye), stroke: st(t, rgb("#777777")))
    d += step
  }
}
// 螺旋弹簧（水平轴线，线圈以椭圆弧示意）
#let coil(x0, x1, y0, y1, pitch: 12) = {
  let n = int((x1 - x0) / pitch)
  for i in range(n) {
    let cx = x0 + i * (x1 - x0) / n
    draw.line(P(cx, y0 + 2), P(cx + pitch * 0.5, y1 - 2), P(cx + pitch, y0 + 2), stroke: st(1.6pt, black))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 中心线 ----------
  ctr(124, 6, 916)

  // ---------- 左侧：杆端/螺母与弹簧座 ----------
  // 左端杆与螺母
  draw.rect(P(18, 114), P(140, 134), fill: rgb("#f4f4f4"), stroke: st(0.7pt, black))
  draw.rect(P(10, 108), P(26, 140), fill: rgb("#e8e8e8"), stroke: st(0.7pt, black))
  for k in range(3) {
    ln((14, 110 + k * 10), (22, 116 + k * 10), t: 0.5pt)
  }
  // 左端座（带剖面）
  hrect(74, 88, 108, 160, step: 6)
  draw.rect(P(74, 96), P(108, 152), fill: rgb("#eeeeee"), stroke: st(0.6pt, black))
  // 大弹簧座（上下凸缘）
  hrect(120, 74, 152, 100, step: 6)
  hrect(120, 148, 152, 174, step: 6)
  // 外侧大螺旋弹簧（上下两排线圈）
  coil(158, 336, 78, 100, pitch: 13)
  coil(158, 336, 148, 170, pitch: 13)
  // 内部小弹簧（body spring）
  coil(168, 300, 104, 144, pitch: 9)
  hrect(160, 110, 176, 138, step: 5)
  hrect(300, 110, 320, 138, step: 5)
  // 中央杆（带剖面）
  hrect(152, 116, 790, 132, step: 8, t: 0.3pt)

  // ---------- 中部：缸筒/阀体与活塞 ----------
  // 缸筒外壁（上下带剖面）
  hrect(344, 82, 700, 96, step: 8)
  hrect(344, 152, 700, 166, step: 8)
  // 缸筒内部零件（简化：若干环形块）
  hrect(348, 96, 372, 152, step: 5)
  hrect(372, 106, 400, 142, step: 5)
  hrect(415, 96, 448, 152, step: 5)
  hrect(448, 104, 480, 144, step: 5)
  hrect(520, 100, 556, 148, step: 5)
  hrect(556, 106, 590, 142, step: 5)
  hrect(600, 96, 640, 152, step: 5)
  hrect(640, 104, 672, 144, step: 5)
  hrect(672, 96, 700, 152, step: 5)
  // 活塞 A 壳体（中间空腔白）
  draw.rect(P(480, 108), P(520, 140), fill: rgb("#f6f6f6"), stroke: st(0.6pt, black))
  // 右端导向块
  hrect(700, 100, 740, 148, step: 5)
  hrect(740, 108, 762, 140, step: 5)
  // 右侧杆段
  draw.rect(P(762, 116), P(850, 132), fill: rgb("#f4f4f4"), stroke: st(0.7pt, black))
  hrect(850, 110, 872, 138, step: 5)
  // 右端螺母
  draw.rect(P(872, 108), P(894, 140), fill: rgb("#e8e8e8"), stroke: st(0.7pt, black))
  draw.rect(P(894, 114), P(912, 134), fill: rgb("#d8d8d8"), stroke: st(0.7pt, black))
  // 轴伸出细杆轮廓
  draw.rect(P(24, 118), P(872, 130), fill: none, stroke: st(0.4pt, rgb("#888888")))

  // ---------- 顶部尺寸 853 mm ----------
  draw.line(P(62, 34), P(894, 34), stroke: st(0.8pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
  draw.line(P(62, 16), P(62, 88), stroke: st(0.5pt, black))
  draw.line(P(894, 16), P(894, 108), stroke: st(0.5pt, black))
  txt(478, 18, [853 mm], size: 13pt)

  // ---------- 运动/坐标箭头 ----------
  // Z_W 左
  draw.line(P(18, 74), P(72, 74), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(28, 92, [$z_"W"$], size: 11pt, style: "italic")
  // Z_A 中
  draw.line(P(556, 50), P(638, 50), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(590, 66, [$z_"A"$], size: 11pt, style: "italic")
  // Z_B 右
  draw.line(P(848, 84), P(902, 84), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(868, 100, [$z_"B"$], size: 11pt, style: "italic")

  // ---------- 部件标注与引线 ----------
  txt(58, 232, [减振器弹簧], size: 11pt, style: "italic", anchor: "west")
  leader(140, 218, 190, 166)
  txt(268, 232, [车身弹簧], size: 11pt, style: "italic", anchor: "west")
  leader(282, 220, 240, 146)
  txt(428, 232, [管道 $a$], size: 11pt, style: "italic", anchor: "west")
  leader(462, 218, 500, 152)
  txt(560, 232, [活塞 $A$], size: 11pt, style: "italic", anchor: "west")
  leader(590, 218, 560, 150)
  txt(680, 232, [流体 $q$], size: 11pt, style: "italic", anchor: "west")
  leader(700, 218, 640, 152)
})
