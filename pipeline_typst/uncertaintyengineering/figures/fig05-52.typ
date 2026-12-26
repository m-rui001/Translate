// =====================================================================
// 图 5.52 —— 硬件在环（HIL）试验台：左侧实时仿真/控制框图，
//             右侧单轴试验台（uniaxial test rig）照片（灰度示意近似）
// 原图：figures/fig05-52.png（871×701）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 701
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let arr(a, b, t: 0.9pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.45),
)
#let dbox(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: (5pt, 4pt)))
// 弹簧（竖直锯齿）
#let springv(cx, y0, y1, w: 22, n: 5) = {
  let pts = (P(cx, y0),)
  for i in range(n * 2) {
    let yy = y0 + (y1 - y0) * (i + 0.5) / (n * 2)
    let xx = cx + (if calc.rem(i, 2) == 0 { -w / 2 } else { w / 2 })
    pts.push(P(xx, yy))
  }
  pts.push(P(cx, y1))
  draw.line(..pts, stroke: st(0.9pt, black))
}
// 阻尼器符号（方括号）
#let damper(cx, y0, y1) = {
  ln((cx - 8, y0), (cx - 8, y1), t: 0.9pt)
  ln((cx - 8, y0), (cx + 8, y0), t: 0.9pt)
  ln((cx - 8, y1), (cx + 8, y1), t: 0.9pt)
  ln((cx, y0), (cx, y1), t: 0.9pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 两个总分区 ----------
  dbox(10, 8, 426, 688)
  txt(40, 36, [实时仿真], size: 13pt, style: "italic", anchor: "west")
  dbox(442, 8, 862, 688)
  txt(470, 36, [硬件], size: 13pt, style: "italic", anchor: "west")

  // ---------- 四分之一车模型 ----------
  dbox(24, 68, 300, 468)
  txt(44, 92, [四分之一车], size: 12.5pt, style: "italic", anchor: "west")
  // 车身质量 m_b
  draw.rect(P(94, 136), P(276, 206), fill: rgb("#f6f6f6"), stroke: st(0.9pt, black))
  txt(184, 171, [$m_b$], size: 12pt, style: "italic")
  // 弹簧/阻尼器（m_b 与 m_w 之间）
  ln((186, 206), (186, 232), t: 0.8pt)
  damper(186, 232, 258)
  ln((186, 258), (186, 262), t: 0.8pt)
  // 力 F 箭头向下
  draw.line(P(222, 212), P(222, 256), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(256, 236, [$F$], size: 11pt, style: "italic")
  // 簧上质量 m_w
  draw.rect(P(152, 262), P(232, 316), fill: rgb("#f6f6f6"), stroke: st(0.9pt, black))
  txt(192, 289, [$m_w$], size: 12pt, style: "italic")
  // 阻尼器（左）与弹簧（右）
  ln((156, 316), (156, 336), t: 0.8pt)
  damper(156, 336, 384)
  ln((156, 384), (156, 392), t: 0.8pt)
  ln((220, 316), (220, 334), t: 0.8pt)
  springv(220, 334, 384)
  ln((220, 384), (220, 392), t: 0.8pt)
  draw.circle(P(188, 398), radius: 5 * u, fill: white, stroke: st(0.9pt, black))
  ln((156, 400), (220, 400), t: 0.9pt)
  ln((188, 392), (188, 400), t: 0.9pt)
  // 位移箭头 z_b, z_w, z_r
  draw.line(P(96, 172), P(96, 132), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(72, 154, [$z_b$], size: 11pt, style: "italic")
  ln((96, 172), (94, 172), t: 0.5pt)
  draw.line(P(84, 298), P(84, 252), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(60, 278, [$z_w$], size: 11pt, style: "italic")
  draw.line(P(84, 408), P(84, 358), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(60, 386, [$z_r$], size: 11pt, style: "italic")

  // ---------- 控制器与信号流 ----------
  draw.rect(P(142, 510), P(392, 566), fill: rgb("#f6f6f6"), stroke: st(0.9pt, black))
  txt(267, 538, [控制器], size: 12pt, style: "italic")
  // 从四分之一车底部到控制器、再到执行器
  ln((84, 468), (84, 612), t: 0.9pt)
  ln((84, 612), (142, 612), t: 0.9pt)
  arr((120, 580), (120, 538))
  ln((120, 580), (142, 580), t: 0.9pt)
  // 控制器输出到执行器（右侧竖直线上行）
  ln((392, 538), (438, 538), t: 0.9pt)
  ln((438, 538), (438, 262), t: 0.9pt)
  arr((438, 262), (482, 262))
  // 底部反馈线 Δz = z_w - z_b
  ln((84, 612), (84, 658), t: 0.9pt)
  ln((84, 658), (650, 658), t: 0.9pt)
  ln((650, 658), (650, 600), t: 0.9pt)
  txt(320, 650, [$Delta z = z_w - z_b$], size: 12pt, style: "italic")
  // 力传感器反馈箭头（F 左向）
  draw.line(P(640, 154), P(306, 154), stroke: st(0.9pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  ln((306, 154), (306, 136), t: 0.9pt)
  txt(352, 130, [$F$], size: 11pt, style: "italic")

  // ---------- 右侧：单轴试验台（灰度示意近似）----------
  // 底座（梯形）
  draw.line(P(500, 610), P(850, 610), P(838, 682), P(512, 682), close: true, fill: rgb("#e4e4e4"), stroke: none)
  draw.rect(P(500, 604), P(850, 622), fill: rgb("#d2d2d2"), stroke: none)
  // 两根立柱
  for cx in (548, 754) {
    draw.rect(P(cx - 15, 76), P(cx + 15, 610), fill: rgb("#bcbcbc"), stroke: none)
    draw.rect(P(cx - 9, 76), P(cx + 5, 610), fill: rgb("#d8d8d8"), stroke: none)
  }
  // 顶部横梁
  draw.rect(P(520, 68), P(786, 108), fill: rgb("#cfcfcf"), stroke: none)
  draw.rect(P(530, 96), P(776, 116), fill: rgb("#e0e0e0"), stroke: none)
  // 上部加载轴/传感器
  draw.rect(P(608, 108), P(694, 160), fill: rgb("#cccccc"), stroke: none)
  draw.rect(P(632, 132), P(670, 190), fill: rgb("#a8a8a8"), stroke: none)
  // 作动器缸体
  draw.rect(P(600, 190), P(702, 340), fill: rgb("#d4d4d4"), stroke: none)
  for k in range(10) {
    let g = int(196 + 30 * calc.sin(k / 9 * 180deg))
    draw.rect(P(602 + k * 9.8, 192), P(612 + k * 9.8, 338), fill: rgb(g, g, g), stroke: none)
  }
  draw.rect(P(586, 330), P(716, 348), fill: rgb("#b8b8b8"), stroke: none)
  draw.rect(P(586, 186), P(716, 200), fill: rgb("#b8b8b8"), stroke: none)
  // 下轴/试件夹具
  draw.rect(P(634, 348), P(668, 590), fill: rgb("#c4c4c4"), stroke: none)
  draw.rect(P(622, 560), P(680, 606), fill: rgb("#b0b0b0"), stroke: none)
  draw.rect(P(646, 500), P(656, 560), fill: rgb("#8f8f8f"), stroke: none)
  // 黑色标签框 actuator
  draw.rect(P(482, 208), P(646, 256), fill: rgb("#222222"), stroke: none)
  txt(556, 232, [执行器], size: 13pt, style: "italic", fill: white)
  // 力传感器标注：原图写在顶部横梁上（黑字），置于横梁浅灰底上而非深色加载块上
  txt(590, 82, [力], size: 10.5pt, style: "italic")
  txt(590, 103, [传感器], size: 10.5pt, style: "italic")
  draw.rect(P(608, 138), P(694, 190), fill: none, stroke: st(0.7pt, rgb("#888888")))
  // 640 mm 尺寸（竖排文字自下而上）
  draw.line(P(742, 194), P(742, 344), stroke: st(0.9pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
  draw.line(P(714, 194), P(748, 194), stroke: st(0.6pt, black))
  draw.line(P(714, 344), P(748, 344), stroke: st(0.6pt, black))
  txt(774, 268, [640 mm], size: 12pt, rot: -90deg)
  // 底部说明
  txt(650, 668, [单轴试验台], size: 13pt, style: "italic")
})
