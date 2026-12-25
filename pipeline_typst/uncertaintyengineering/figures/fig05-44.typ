// =====================================================================
// 图 5.44 —— 轴向长度补偿传感器的刀柄/丝锥总成剖视 (a) 与夹爪/弹性件 (b)
// 原图：figures/fig05-44.png（1068×436）
// 说明：机械制图剖视，线框 + 剖面线简化重绘；尺寸 140 mm、63 mm 与 C_p/C_s 标签保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1068
#let H = 436
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.7pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let poly(pts, fill: white, t: 0.7pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: st(t, black))
// 剖面线（任意矩形内 45°）
#let hatch(x0, y0, x1, y1, step: 7, t: 0.35pt) = {
  let h = y1 - y0
  let w = x1 - x0
  let d = -h
  while d < w {
    let xs = calc.max(0, d)
    let ys = xs - d
    let xe = calc.min(w, d + h)
    let ye = xe - d
    draw.line(P(x0 + xs, y0 + ys), P(x0 + xe, y0 + ye), stroke: st(t, rgb("#666666")))
    d += step
  }
}
// 中心线（点划线）
#let ctr(y, x0, x1) = draw.line(P(x0, y), P(x1, y), stroke: (paint: black, thickness: 0.4pt, dash: (7pt, 3pt, 1pt, 3pt)))
// 弹簧（锯齿）
#let spring(cx, cy, hh, n: 5) = {
  let pts = ()
  for i in range(n * 2 + 1) {
    let x = cx - 3 + calc.rem(i, 2) * 6
    let y = cy - hh + i * hh / n
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: st(0.6pt, black))
}
// 引线
#let leader(x0, y0, x1, y1) = ln((x0, y0), (x1, y1), t: 0.5pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 总成剖视 ============
  ctr(172, 30, 620)
  // 外部壳体（阶梯剖面）
  poly(((40, 102), (66, 92), (120, 92), (120, 76), (160, 76), (160, 96), (250, 96), (250, 108),
    (300, 108), (300, 96), (330, 96), (330, 104), (386, 104), (386, 118), (360, 128), (360, 150),
    (386, 160), (386, 190), (360, 200), (360, 220), (386, 230), (386, 246), (330, 246), (330, 240),
    (300, 240), (300, 252), (250, 252), (250, 240), (160, 240), (160, 262), (120, 262), (120, 248),
    (66, 248), (40, 238)), fill: rgb("#f6f6f6"))
  hatch(42, 104, 118, 246, step: 9)
  hatch(160, 98, 248, 238, step: 9)
  hatch(252, 110, 298, 234, step: 7)
  hatch(302, 98, 328, 238, step: 7)
  hatch(332, 106, 384, 242, step: 8)
  // 内部空腔（左端中空刀柄）
  poly(((66, 116), (120, 116), (120, 140), (100, 150), (100, 172), (120, 182), (120, 206),
    (66, 206), (55, 190), (55, 132)), fill: white)
  // 中空圆柱与活塞
  poly(((250, 140), (330, 140), (330, 168), (322, 172), (322, 190), (330, 194), (330, 206), (250, 206)),
    fill: white)
  // 传感器薄片（中间竖直细纹）
  draw.rect(P(250, 122), P(258, 226), fill: rgb("#c8c8c8"), stroke: st(0.5pt, black))
  // 聚合物弹簧小弧线（活塞内左侧）
  for k in range(4) {
    draw.line(P(232 + k * 5, 150), P(235 + k * 5, 172), P(232 + k * 5, 196), stroke: st(0.8pt, black))
  }
  // 轴向球轴承（顶部两个小圆）
  draw.circle(P(272, 112), radius: 9 * u, fill: white, stroke: st(0.6pt, black))
  draw.circle(P(298, 112), radius: 9 * u, fill: white, stroke: st(0.6pt, black))
  draw.line(P(272, 103), P(272, 121), stroke: st(0.4pt, black))
  draw.line(P(298, 103), P(298, 121), stroke: st(0.4pt, black))
  // 右端出丝锥段（缩颈 + 细杆）
  poly(((386, 148), (420, 148), (420, 160), (470, 160), (470, 156), (600, 156), (600, 176),
    (470, 176), (470, 178), (420, 178), (420, 186), (386, 186)), fill: white)
  // 丝锥螺旋槽
  for i in range(1, 16) {
    let xx = 470 + i * 8
    ln((xx, 156), (xx - 5, 176), t: 0.5pt)
  }
  ln((600, 160), (614, 168), t: 0.6pt)
  ln((600, 172), (614, 162), t: 0.6pt)

  // 尺寸 140 mm
  draw.line(P(36, 44), P(386, 44), stroke: st(0.7pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
  draw.line(P(36, 30), P(36, 58), stroke: st(0.5pt, black))
  draw.line(P(386, 30), P(386, 92), stroke: st(0.5pt, black))
  txt(211, 30, [140 mm], size: 11pt, style: "italic")

  // 坐标系 z / y
  draw.line(P(500, 108), P(530, 108), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(490, 108), P(490, 140), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  txt(546, 108, [$z$], size: 11pt, style: "italic")
  txt(498, 148, [$y$], size: 11pt, style: "italic")

  // 标注文字与引线
  txt(218, 66, [轴向球轴承], size: 11pt, style: "italic")
  leader(272, 86, 272, 102)
  leader(292, 86, 298, 102)
  txt(452, 204, [攻丝], size: 11pt, style: "italic")
  txt(452, 228, [刀具], size: 11pt, style: "italic")
  leader(500, 192, 530, 176)
  txt(72, 270, [空心], size: 11pt, style: "italic")
  txt(72, 292, [柄部锥度], size: 11pt, style: "italic")
  leader(128, 266, 136, 180)
  txt(280, 252, [活塞], size: 11pt, style: "italic")
  leader(316, 246, 322, 196)
  txt(250, 276, [聚合物弹簧], size: 11pt, style: "italic")
  leader(300, 268, 240, 196)
  txt(272, 300, [活塞底部], size: 11pt, style: "italic")
  leader(330, 290, 326, 196)
  txt(68, 320, [空心底部], size: 11pt, style: "italic")
  txt(68, 342, [缸], size: 11pt, style: "italic")
  leader(128, 312, 120, 210)
  txt(244, 324, [空心缸], size: 11pt, style: "italic")
  leader(322, 318, 330, 240)
  txt(196, 352, [轴向长度补偿传感器], size: 11pt, style: "italic")
  leader(250, 342, 254, 232)
  txt(530, 360, [(a)], size: 12pt)

  // ============ (b) 夹爪/弹性件剖视 ============
  ctr(172, 640, 1050)
  // 尺寸 63 mm
  draw.line(P(606, 96), P(606, 252), stroke: st(0.7pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
  draw.line(P(592, 96), P(618, 96), stroke: st(0.5pt, black))
  draw.line(P(592, 252), P(618, 252), stroke: st(0.5pt, black))
  txt(588, 174, [63 mm], size: 11pt, style: "italic", rot: 90deg)
  // 左侧阶梯件
  poly(((628, 120), (650, 106), (680, 106), (680, 90), (705, 90), (705, 110), (748, 110),
    (748, 88), (792, 88), (792, 108), (830, 108), (830, 240), (792, 240), (792, 256), (748, 256),
    (748, 238), (705, 238), (705, 254), (680, 254), (680, 242), (650, 242), (628, 228),
    (628, 204), (648, 190), (648, 156), (628, 142)), fill: rgb("#f7f7f7"))
  hatch(632, 122, 678, 238, step: 9)
  hatch(682, 110, 744, 250, step: 8, t: 0.3pt)
  hatch(750, 92, 790, 252, step: 7)
  hatch(794, 112, 828, 236, step: 8)
  // 内部大孔与中心圆
  poly(((648, 142), (700, 142), (700, 202), (648, 202), (640, 186), (640, 158)), fill: white)
  draw.circle(P(682, 172), radius: 14 * u, fill: white, stroke: st(0.6pt, black))
  // 中心细孔（直通右侧）
  draw.rect(P(640, 164), P(830, 180), fill: white, stroke: st(0.5pt, black))
  // 右侧弹簧夹爪（锥形多片）
  poly(((830, 120), (840, 120), (1000, 132), (1000, 148), (840, 156), (830, 156)), fill: rgb("#fafafa"))
  poly(((830, 188), (840, 188), (1000, 196), (1000, 212), (840, 224), (830, 224)), fill: rgb("#fafafa"))
  // 夹爪内部齿
  for i in range(8) {
    let xx = 850 + i * 18
    draw.line(P(xx, 140), P(xx + 6, 136), P(xx + 6, 144), close: true, fill: rgb("#d8d8d8"), stroke: st(0.4pt, black))
    draw.line(P(xx, 204), P(xx + 6, 200), P(xx + 6, 208), close: true, fill: rgb("#d8d8d8"), stroke: st(0.4pt, black))
  }
  // 虚线锥形包络
  draw.line(P(830, 132), P(1000, 132), stroke: (paint: black, thickness: 0.5pt, dash: (4pt, 3pt)))
  draw.line(P(830, 212), P(1000, 212), stroke: (paint: black, thickness: 0.5pt, dash: (4pt, 3pt)))
  // 右侧法兰圆盘（剖视 + 弹簧）
  draw.line(P(968, 34), P(1042, 34), P(1042, 286), P(968, 286), close: true, fill: rgb("#f6f6f6"), stroke: st(0.7pt, black))
  hatch(972, 38, 1038, 282, step: 12)
  // 法兰中心孔
  draw.rect(P(968, 150), P(1042, 194), fill: white, stroke: st(0.6pt, black))
  spring(960, 170, 60, n: 5)
  // 右侧细轴/弹簧
  draw.rect(P(1016, 120), P(1034, 150), fill: white, stroke: st(0.5pt, black))
  draw.rect(P(1016, 196), P(1034, 226), fill: white, stroke: st(0.5pt, black))
  // 标注
  txt(904, 68, [$C_p$], size: 11pt)
  leader(902, 74, 950, 110)
  txt(866, 286, [$C_s$], size: 11pt)
  leader(882, 274, 930, 230)
  txt(990, 316, [$C_p$], size: 11pt)
  leader(990, 300, 998, 270)
  txt(790, 360, [(b)], size: 12pt)
})
