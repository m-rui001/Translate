// =====================================================================
// 图 5.46 —— 丝锥集成 MEMS 传感单元：(a) 结构与坐标，(b) 实物照片（示意近似），
//             (c) 传感环（外环/内环/腹板/应变片）
// 原图：figures/fig05-46.png（1004×427）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1004
#let H = 427
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.53 * 1cm, height: H * u * 1cm + 0.53 * 1cm, margin: 0.27cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.7pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let leader(x0, y0, x1, y1) = ln((x0, y0), (x1, y1), t: 0.5pt)
// 坐标三轴
#let axes(ox, oy) = {
  draw.line(P(ox, oy), P(ox, oy - 46), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  draw.line(P(ox, oy), P(ox + 44, oy - 24), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  draw.line(P(ox, oy), P(ox + 20, oy + 38), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(ox, oy - 56, [$z$], size: 10pt, style: "italic")
  txt(ox + 52, oy - 28, [$x$], size: 10pt, style: "italic")
  txt(ox + 26, oy + 46, [$y$], size: 10pt, style: "italic")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 丝锥与传感器壳体（等轴测示意）============
  // 中央丝锥（竖直螺旋）
  let tx = 180
  for i in range(0, 26) {
    let yy = 24 + i * 6.2
    draw.line(P(tx - 9, yy), P(tx + 9, yy + 5), stroke: st(2.4pt, rgb("#5a5a5a")))
    draw.line(P(tx - 9, yy + 2), P(tx + 9, yy + 7), stroke: st(1pt, rgb("#d0d0d0")))
  }
  draw.line(P(tx - 12, 24), P(tx - 12, 184), stroke: st(0.8pt, rgb("#555555")))
  draw.line(P(tx + 12, 24), P(tx + 12, 184), stroke: st(0.8pt, rgb("#555555")))
  draw.line(P(tx - 12, 24), P(tx - 6, 14), P(tx, 22), P(tx + 6, 14), P(tx + 12, 24), stroke: st(0.8pt, black))
  // 传感器壳体（等轴测圆柱，多圈椭圆）
  // 侧壁
  draw.line(P(90, 172), P(90, 220), stroke: st(0.8pt, black))
  draw.line(P(266, 172), P(266, 220), stroke: st(0.8pt, black))
  draw.circle(P(178, 220), radius: (88 * u, 34 * u), fill: rgb("#f4f4f4"), stroke: st(0.8pt, black))
  draw.rect(P(90, 172), P(266, 220), fill: rgb("#f4f4f4"), stroke: none)
  draw.line(P(90, 172), P(90, 220), stroke: st(0.8pt, black))
  draw.line(P(266, 172), P(266, 220), stroke: st(0.8pt, black))
  // 顶面椭圆环（外圈/内圈）
  draw.circle(P(178, 172), radius: (88 * u, 34 * u), fill: rgb("#fbfbfb"), stroke: st(0.8pt, black))
  draw.circle(P(178, 172), radius: (62 * u, 23 * u), fill: rgb("#eeeeee"), stroke: st(0.6pt, black))
  draw.circle(P(178, 172), radius: (30 * u, 12 * u), fill: rgb("#dcdcdc"), stroke: st(0.6pt, black))
  // 中央套筒
  draw.circle(P(178, 172), radius: (20 * u, 9 * u), fill: rgb("#c4c4c4"), stroke: st(0.6pt, black))
  // 两个 MEMS 小方块
  draw.rect(P(128, 152), P(148, 166), fill: rgb("#444444"), stroke: none)
  draw.rect(P(206, 152), P(226, 166), fill: rgb("#444444"), stroke: none)
  // 侧壁插座
  draw.rect(P(240, 206), P(262, 226), fill: rgb("#333333"), stroke: none)
  // 下部弧形箭头（绕轴旋转/剖开符号）
  draw.line(P(84, 244), P(70, 268), P(84, 292), stroke: st(0.8pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  draw.rect(P(142, 286), P(160, 336), fill: rgb("#b8b8b8"), stroke: st(0.6pt, rgb("#555555")))
  // 坐标轴
  axes(330, 96)
  // 标注与尺寸
  txt(44, 36, [传感器], size: 11pt, style: "italic")
  txt(44, 60, [壳体], size: 11pt, style: "italic")
  leader(78, 68, 118, 142)
  txt(64, 126, [MEMS], size: 11pt, style: "italic")
  leader(104, 128, 130, 154)
  txt(250, 126, [攻丝刀具], size: 11pt, style: "italic")
  leader(252, 136, 196, 110)
  txt(322, 158, [MEMS], size: 11pt, style: "italic")
  leader(316, 162, 226, 160)
  txt(322, 186, [套筒], size: 11pt, style: "italic")
  leader(318, 182, 240, 214)
  // Ø 39 mm 尺寸
  draw.line(P(170, 270), P(282, 270), stroke: st(0.7pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
  draw.line(P(282, 262), P(282, 278), stroke: st(0.5pt, black))
  txt(292, 264, [Ø 39 mm], size: 11pt, style: "italic")
  txt(170, 408, [(a)], size: 12pt)

  // ============ (b) 实物照片（灰度示意近似）============
  // 上部深色丝锥段
  draw.rect(P(428, 74), P(570, 148), fill: rgb("#3f3d38"), stroke: none)
  // 螺旋纹理
  for i in range(7) {
    draw.line(P(438 + i * 19, 74), P(428 + i * 19, 148), stroke: st(3pt, rgb("#56534c")))
    draw.line(P(444 + i * 19, 74), P(434 + i * 19, 148), stroke: st(1pt, rgb("#2c2a26")))
  }
  // 右侧圆孔高光
  draw.circle(P(552, 118), radius: 10 * u, fill: rgb("#c8c8c8"), stroke: none)
  draw.circle(P(552, 118), radius: 6 * u, fill: rgb("#9a9a9a"), stroke: none)
  // 下部浅灰夹持体
  draw.rect(P(430, 150), P(566, 330), fill: rgb("#d2d2d2"), stroke: none)
  draw.rect(P(430, 150), P(444, 330), fill: rgb("#bdbdbd"), stroke: none)
  draw.rect(P(444, 170), P(560, 214), fill: rgb("#c4c4c4"), stroke: none)
  draw.rect(P(414, 198), P(438, 230), fill: rgb("#c8c8c8"), stroke: none)
  draw.rect(P(414, 238), P(438, 270), fill: rgb("#c8c8c8"), stroke: none)
  draw.rect(P(444, 236), P(500, 296), fill: rgb("#c8c8c8"), stroke: none)
  draw.circle(P(472, 266), radius: 8 * u, fill: rgb("#b0b0b0"), stroke: none)
  draw.rect(P(512, 246), P(562, 286), fill: rgb("#bcbcbc"), stroke: none)
  draw.circle(P(538, 266), radius: 8 * u, fill: rgb("#a8a8a8"), stroke: none)
  // 底部台阶
  draw.rect(P(444, 300), P(560, 332), fill: rgb("#c0c0c0"), stroke: none)
  draw.rect(P(452, 318), P(552, 348), fill: rgb("#b0b0b0"), stroke: none)
  // τ_max 标注
  txt(416, 62, [$tau_"Max"$], size: 11pt, style: "italic")
  leader(436, 72, 462, 108)
  txt(490, 408, [(b)], size: 12pt)

  // ============ (c) 传感环等轴测线框 ============
  axes(668, 46)
  // 外环（大椭圆，带厚度）
  let ox = 794
  let oy = 208
  draw.circle(P(ox, oy + 8), radius: (172 * u, 68 * u), fill: rgb("#eeeeee"), stroke: st(0.8pt, black))
  draw.circle(P(ox, oy), radius: (172 * u, 68 * u), fill: rgb("#fafafa"), stroke: st(0.8pt, black))
  draw.circle(P(ox, oy), radius: (150 * u, 56 * u), fill: white, stroke: st(0.8pt, black))
  // 内环（小椭圆，带厚度）
  draw.circle(P(766, 176), radius: (56 * u, 23 * u), fill: rgb("#ececec"), stroke: st(0.8pt, black))
  draw.circle(P(766, 170), radius: (56 * u, 23 * u), fill: rgb("#fafafa"), stroke: st(0.8pt, black))
  draw.circle(P(766, 170), radius: (38 * u, 15 * u), fill: white, stroke: st(0.8pt, black))
  draw.circle(P(766, 170), radius: (22 * u, 9 * u), fill: rgb("#e6e6e6"), stroke: st(0.6pt, black))
  // 腹板（左右连接片）
  draw.line(P(710, 170), P(650, 190), P(644, 206), P(704, 188), close: true, fill: rgb("#e2e2e2"), stroke: st(0.7pt, black))
  draw.line(P(822, 170), P(906, 164), P(908, 180), P(822, 186), close: true, fill: rgb("#e2e2e2"), stroke: st(0.7pt, black))
  draw.line(P(778, 190), P(800, 214), P(812, 246), P(790, 222), close: true, fill: rgb("#e2e2e2"), stroke: st(0.7pt, black))
  // 应变片（腹板上小方块）
  let sg(x, y, w, h) = draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: rgb("#555555"), stroke: none)
  sg(676, 192, 16, 7)
  sg(864, 172, 16, 7)
  sg(798, 226, 7, 14)
  // 标注与引线（左右错开，避免“腹板/外圈”“应变片/内圈”相压）
  txt(590, 150, [外圈], size: 11pt, style: "italic")
  leader(606, 152, 660, 168)
  txt(770, 90, [内圈], size: 11pt, style: "italic")
  leader(790, 100, 772, 148)
  txt(664, 92, [应变片], size: 11pt, style: "italic")
  leader(676, 102, 678, 184)
  txt(836, 130, [应变片], size: 11pt, style: "italic")
  leader(850, 136, 864, 166)
  txt(588, 174, [腹板], size: 11pt, style: "italic")
  leader(604, 172, 668, 190)
  txt(866, 330, [腹板], size: 11pt, style: "italic")
  leader(882, 318, 806, 240)
  // 30 mm 尺寸
  draw.line(P(630, 270), P(766, 344), stroke: st(0.7pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
  draw.line(P(622, 276), P(636, 266), stroke: st(0.5pt, black))
  draw.line(P(760, 350), P(772, 340), stroke: st(0.5pt, black))
  draw.content(P(688, 322), text(size: 11pt, rotate(-26deg, reflow: true)[30 mm]), anchor: "center", padding: 0pt)
  txt(790, 408, [(c)], size: 12pt)
})
