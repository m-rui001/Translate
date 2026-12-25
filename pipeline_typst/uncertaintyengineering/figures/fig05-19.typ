// =====================================================================
// 图 5.19 —— 切削刃几何、预孔/预铰孔/切入策略示意与出口处刀具偏斜对比
// 原图：figures/fig05-19.png（925×685）
// 说明：下部 (a)(b) 为柱状图，柱高按纵轴 0~40 μm 量取；
//       上部刀具与孔剖视用灰度/斜线示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 925
#let H = 685
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.54 * 1cm, height: H * u * 1cm + 0.54 * 1cm, margin: 0.27cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.5pt, anchor: "center", fill: black, rot: 0deg, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let arr(a, b, t: 0.8pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.4),
)
// 剖面线（矩形内 45° 斜线）
#let hatch(x0, y0, x1, y1, step: 9, t: 0.4pt) = {
  let h = y1 - y0
  let off = -h
  while off < (x1 - x0) {
    let xs = calc.max(0, off)
    let ys = -(xs - off)
    let xe = calc.min(x1 - x0, off + h)
    let ye = -(xe - off)
    draw.line(P(x0 + xs, y0 - ys), P(x0 + xe, y0 - ye), stroke: st(t, black))
    off += step
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左上：切削刃几何 ============
  // 立铣刀柱体
  draw.rect(P(47, 22), P(110, 180), fill: rgb("#b0b0b0"), stroke: none)
  // 刃部（螺旋槽灰带）
  draw.rect(P(47, 172), P(110, 286), fill: rgb("#8c8c8c"), stroke: st(0.6pt, rgb("#555555")))
  for i in range(5) {
    draw.line(P(47, 188 + i * 20), P(110, 180 + i * 20), stroke: st(5pt, rgb("#a8a8a8")))
  }
  ln((47, 286), (110, 286), t: 0.6pt)
  ln((54, 286), (70, 300), t: 0.8pt)
  ln((70, 300), (106, 286), t: 0.8pt)
  // 放大局部小方框
  let bx = 80
  let by = 854
  draw.rect(P(84, 266), P(112, 292), fill: none, stroke: st(0.7pt, black))
  // 放大图（灰色楔形切削刃）
  draw.line(P(105, 160), P(250, 144), P(250, 228), P(236, 262), P(110, 250), close: true,
    fill: rgb("#c2c2c2"), stroke: st(0.7pt, black))
  draw.line(P(250, 144), P(226, 180), P(226, 220), P(250, 228), close: true, fill: rgb("#9a9a9a"), stroke: st(0.7pt, black))
  draw.line(P(105, 160), P(110, 250), stroke: st(0.7pt, black))
  // 放大引线
  ln((96, 292), (126, 262), t: 0.6pt)
  ln((110, 292), (140, 262), t: 0.6pt)
  // a_p 尺寸标注
  txt(272, 86, [$a_p = 0.4" mm"$], size: 9.5pt)
  ln((250, 104), (250, 146), t: 0.6pt)
  ln((296, 104), (296, 146), t: 0.6pt)
  ln((250, 108), (296, 108), t: 0.6pt)
  ln((252, 112), (260, 100), t: 0.6pt)
  ln((294, 112), (286, 100), t: 0.6pt)
  // 力矢量：F_p, F_c
  draw.circle(P(296, 196), radius: 10 * u, fill: white, stroke: st(0.5pt, black))
  ln((296, 196), (340, 196), t: 0.6pt)
  ln((296, 196), (320, 178), t: 0.6pt)
  ln((296, 196), (276, 208), t: 0.6pt)
  txt(345, 180, [$F_p$], size: 10pt)
  txt(282, 232, [$F_c$], size: 10pt)
  txt(195, 42, [切削刃几何], size: 10pt)

  // ============ 右上：三种孔加工方式 ============
  // 1) 预孔
  txt(462, 32, [预], size: 9pt)
  txt(462, 58, [孔], size: 9pt)
  ln((438, 104), (438, 292), t: 0.7pt)
  ln((522, 104), (522, 292), t: 0.7pt)
  draw.rect(P(438, 104), P(460, 292), fill: rgb("#f2f2f2"), stroke: st(0.5pt, black))
  hatch(438, 104, 460, 292, step: 8)
  draw.rect(P(500, 104), P(522, 292), fill: rgb("#f2f2f2"), stroke: st(0.5pt, black))
  hatch(500, 104, 522, 292, step: 8)
  ln((480, 90), (480, 300), t: 0.4pt)
  // 7.5 mm 尺寸
  ln((452, 94), (452, 108), t: 0.6pt)
  ln((506, 94), (506, 108), t: 0.6pt)
  ln((452, 98), (506, 98), t: 0.6pt)
  txt(478, 78, [7.5 mm], size: 9pt)

  // 2) 预铰孔（带铰刀）
  txt(558, 32, [预], size: 9pt)
  txt(558, 58, [铰孔], size: 9pt)
  draw.rect(P(530, 118), P(554, 292), fill: rgb("#f2f2f2"), stroke: st(0.5pt, black))
  hatch(530, 118, 554, 292, step: 8)
  draw.rect(P(582, 118), P(606, 292), fill: rgb("#f2f2f2"), stroke: st(0.5pt, black))
  hatch(582, 118, 606, 292, step: 8)
  ln((568, 100), (568, 300), t: 0.4pt)
  // 铰刀（伸入孔内）
  draw.rect(P(556, 78), P(594, 140), fill: rgb("#b0b0b0"), stroke: st(0.5pt, rgb("#555555")))
  for i in range(6) {
    draw.line(P(558 + i * 6, 78), P(558 + i * 6, 140), stroke: st(1.5pt, rgb("#8c8c8c")))
  }
  draw.rect(P(560, 140), P(590, 150), fill: rgb("#8c8c8c"), stroke: st(0.5pt, rgb("#555555")))
  // 2 mm 尺寸
  ln((614, 138), (626, 138), t: 0.6pt)
  ln((614, 218), (626, 218), t: 0.6pt)
  ln((620, 140), (620, 216), t: 0.6pt)
  ln((616, 146), (624, 138), t: 0.6pt)
  ln((616, 210), (624, 218), t: 0.6pt)
  txt(640, 182, [2 mm], size: 9pt, rot: 90deg)

  // 3) 采用切入策略的铰孔
  txt(830, 22, [采用……的铰孔工艺], size: 10pt)
  txt(850, 52, [切入策略], size: 10pt)
  draw.rect(P(660, 128), P(684, 292), fill: rgb("#f2f2f2"), stroke: st(0.5pt, black))
  hatch(660, 128, 684, 292, step: 8)
  draw.rect(P(712, 128), P(736, 292), fill: rgb("#f2f2f2"), stroke: st(0.5pt, black))
  hatch(712, 128, 736, 292, step: 8)
  ln((698, 110), (698, 300), t: 0.4pt)
  // 铰刀
  draw.rect(P(678, 78), P(718, 142), fill: rgb("#b0b0b0"), stroke: st(0.5pt, rgb("#555555")))
  for i in range(6) {
    draw.line(P(680 + i * 6.5, 78), P(680 + i * 6.5, 142), stroke: st(1.5pt, rgb("#8c8c8c")))
  }
  draw.rect(P(682, 142), P(714, 152), fill: rgb("#8c8c8c"), stroke: st(0.5pt, rgb("#555555")))
  // 4 mm 尺寸
  ln((744, 150), (758, 150), t: 0.6pt)
  ln((744, 238), (758, 238), t: 0.6pt)
  ln((751, 152), (751, 236), t: 0.6pt)
  ln((747, 158), (755, 150), t: 0.6pt)
  ln((747, 230), (755, 238), t: 0.6pt)
  txt(770, 195, [4 mm], size: 9pt, rot: 90deg)
  // 说明文字
  txt(840, 118, [降低的], size: 9.5pt)
  txt(840, 144, [进给率], size: 9.5pt)
  txt(840, 172, [$0.1" mm/r"$], size: 9.5pt)
  txt(840, 228, [最终进给], size: 9.5pt)
  txt(840, 254, [率], size: 9.5pt)
  txt(840, 280, [$0.6" mm/r"$], size: 9.5pt)

  // 两个底部说明
  txt(232, 314, [$v_c = 100"m/min"$,      $= 0.6" mm/r"$], size: 9.5pt)
  txt(760, 314, [$v_c = 100"m/min"$,      $= 75°$], size: 9.5pt)

  // ============ 左下柱状图 (a) ============
  let y0 = 613
  let yscale = (613 - 385) / 40.0
  // 坐标轴
  ln((65, y0), (390, y0), t: 0.8pt)
  ln((65, y0), (65, 365), t: 0.8pt)
  for (v, ly) in ((0, 613), (10, 556), (20, 499), (30, 442), (40, 385)) {
    ln((65, ly), (72, ly), t: 0.7pt)
    txt(50, ly, str(v), size: 8pt)
  }
  txt(38, 492, [出口处刀具偏斜], size: 10pt, rot: 90deg)
  txt(28, 400, [μm], size: 9pt)
  // 图例
  draw.rect(P(98, 372), P(113, 387), fill: rgb("#9a9a9a"), stroke: none)
  txt(123, 380, [$= 45°$], size: 10pt, anchor: "west")
  draw.rect(P(98, 398), P(113, 413), fill: rgb("#333333"), stroke: none)
  txt(123, 406, [$= 75°$], size: 10pt, anchor: "west")
  // 柱：镦粗带芯棒 (gray 26.2, black 19.8)；错齿芯棒 (gray 36.5, black 21)
  let bar(x, v, fill) = draw.rect(P(x, y0 - v * yscale), P(x + 23, y0), fill: fill, stroke: none)
  bar(108, 26.2, rgb("#9a9a9a"))
  bar(138, 19.8, rgb("#333333"))
  bar(234, 36.5, rgb("#9a9a9a"))
  bar(264, 21.0, rgb("#333333"))
  // x 标签
  txt(134, 640, [镦粗], size: 9.5pt)
  txt(134, 668, [带芯棒], size: 9.5pt)
  txt(272, 640, [错齿], size: 9.5pt)
  txt(272, 668, [芯棒], size: 9.5pt)
  txt(225, 662, [(a)], size: 11pt)

  // ============ 右下柱状图 (b) ============
  ln((490, y0), (825, y0), t: 0.8pt)
  ln((490, y0), (490, 365), t: 0.8pt)
  for (v, ly) in ((0, 613), (10, 556), (20, 499), (30, 442), (40, 385)) {
    ln((490, ly), (497, ly), t: 0.7pt)
    txt(475, ly, str(v), size: 8pt)
  }
  txt(463, 492, [出口处刀具偏斜], size: 10pt, rot: 90deg)
  txt(453, 370, [μm], size: 9pt)
  // 图例
  draw.rect(P(522, 370), P(537, 385), fill: rgb("#222222"), stroke: none)
  txt(548, 378, [基准], size: 9.5pt, anchor: "west")
  draw.rect(P(522, 396), P(537, 411), fill: rgb("#9a9a9a"), stroke: none)
  txt(548, 404, [采用切入策略], size: 9.5pt, anchor: "west")
  draw.rect(P(522, 422), P(537, 437), fill: white, stroke: st(0.6pt, black))
  txt(548, 430, [采用预铰], size: 9.5pt, anchor: "west")
  // 柱
  let w2 = 16
  let bar2(x, v, fill, outline: false) = draw.rect(P(x, y0 - v * yscale), P(x + w2, y0), fill: fill,
    stroke: if outline { st(0.6pt, black) } else { none })
  bar2(522, 19.5, rgb("#222222"))
  bar2(550, 6.2, rgb("#9a9a9a"))
  bar2(578, 1.0, white, outline: true)
  bar2(670, 20.8, rgb("#222222"))
  bar2(698, 11.5, rgb("#9a9a9a"))
  bar2(726, 1.0, white, outline: true)
  txt(558, 640, [镦粗], size: 9.5pt)
  txt(558, 668, [带芯棒], size: 9.5pt)
  txt(706, 640, [错齿], size: 9.5pt)
  txt(706, 668, [芯棒], size: 9.5pt)
  txt(640, 662, [(b)], size: 11pt)
})
