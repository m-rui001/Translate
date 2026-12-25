// =====================================================================
// 图 5.62 —— 六支链并联机构（另一构型）结构简图 (a) 与试验台照片 (b)
// 原图：figures/fig05-62.png（901×542）
// 说明：(a) 精确线框图（S1–S4、b1–b6、F_z'、坐标轴、200 mm 比例尺）；
//       (b) 照片为灰度示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 901
#let H = 542
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let knuckle(cx, cy, r: 26) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st(1pt, black))
  draw.circle(P(cx, cy), radius: r * 0.6 * u, fill: white, stroke: st(0.7pt, black))
  for a in (0deg, 60deg, 120deg, 180deg, 240deg, 300deg) {
    draw.circle(P(cx + r * 0.8 * calc.cos(a), cy + r * 0.8 * calc.sin(a)), radius: 2.4 * u, fill: black, stroke: none)
  }
  draw.circle(P(cx, cy), radius: r * 0.2 * u, fill: black, stroke: none)
}
#let clamp(cx, cy) = {
  draw.rect(P(cx - 20, cy - 11), P(cx + 20, cy + 11), fill: white, stroke: st(1pt, black), radius: 2pt)
  draw.rect(P(cx - 9, cy - 15), P(cx + 9, cy - 9), fill: white, stroke: st(0.8pt, black))
  draw.rect(P(cx - 9, cy + 9), P(cx + 9, cy + 15), fill: white, stroke: st(0.8pt, black))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 结构简图 ============
  let S4 = (420, 108)
  let S1 = (720, 332)
  let S2 = (468, 438)
  let S3 = (134, 334)
  // 杆件
  for (p, q) in ((S3, S4), (S4, S2), (S4, S1), (S3, S1), (S3, S2), (S2, S1)) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: st(4.5pt, white))
    ln((p.at(0) - 2, p.at(1) - 2), (q.at(0) - 2, q.at(1) - 2), t: 0.8pt)
    ln((p.at(0) + 2, p.at(1) + 2), (q.at(0) + 2, q.at(1) + 2), t: 0.8pt)
  }
  // 水平中杆 b6
  ln((160, 344), (700, 344), t: 1pt)
  ln((160, 350), (700, 350), t: 1pt)
  // 节点
  knuckle(..S4, r: 24)
  clamp(S4.at(0) - 30, S4.at(1) + 30)
  clamp(S4.at(0) + 12, S4.at(1) + 32)
  knuckle(..S1, r: 24)
  clamp(S1.at(0) - 38, S1.at(1) - 6)
  clamp(S1.at(0) - 36, S1.at(1) + 26)
  knuckle(..S2, r: 28)
  clamp(S2.at(0) - 26, S2.at(1) - 46)
  clamp(S2.at(0) - 2, S2.at(1) - 48)
  knuckle(..S3, r: 24)
  clamp(S3.at(0) + 28, S3.at(1) - 20)
  clamp(S3.at(0) + 20, S3.at(1) - 44)

  // 力 F_z' 向下
  draw.line(P(420, 12), P(420, 72), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(444, 22), text(size: 13pt)[$F_z'$], anchor: "west", padding: 0pt)
  // 坐标轴
  draw.line(P(316, 356), P(316, 280), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(316, 356), P(242, 356), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(316, 356), P(342, 396), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(332, 286), text(size: 12pt)[$z'$], anchor: "west", padding: 0pt)
  draw.content(P(230, 372), text(size: 12pt)[$x'$], anchor: "center", padding: 0pt)
  draw.content(P(356, 404), text(size: 12pt)[$y'$], anchor: "west", padding: 0pt)

  // 标注
  txt(464, 102, [$S_4$], size: 13pt, anchor: "west")
  txt(756, 322, [$S_1$], size: 13pt, anchor: "west")
  txt(506, 460, [$S_2$], size: 13pt, anchor: "west")
  txt(66, 318, [$S_3$], size: 13pt, anchor: "west")
  txt(270, 244, [$b_3$], size: 13pt)
  txt(606, 176, [$b_1$], size: 13pt)
  txt(486, 270, [$b_2$], size: 13pt)
  txt(722, 398, [$b_4$], size: 13pt)
  txt(284, 400, [$b_5$], size: 13pt)
  txt(262, 334, [$b_6$], size: 13pt)

  // 比例尺 200 mm
  draw.line(P(20, 456), P(166, 456), stroke: st(1pt, black))
  draw.line(P(20, 446), P(20, 466), stroke: st(1pt, black))
  draw.line(P(166, 446), P(166, 466), stroke: st(1pt, black))
  txt(84, 434, [200 mm], size: 13pt)
  txt(490, 520, [(a)], size: 13pt)

  // ============ (b) 照片（灰度示意近似）============
  // 背景
  draw.rect(P(520, 24), P(892, 500), fill: rgb("#eeeeee"), stroke: none)
  // 立柱/横梁
  draw.rect(P(536, 28), P(578, 496), fill: rgb("#d2d2d2"), stroke: none)
  draw.rect(P(850, 20), P(892, 496), fill: rgb("#c8c8c8"), stroke: none)
  draw.rect(P(536, 20), P(892, 54), fill: rgb("#dcdcdc"), stroke: none)
  // 底板
  draw.line(P(520, 392), P(720, 430), P(892, 452), P(892, 500), P(520, 500), close: true, fill: rgb("#c4c4c4"), stroke: none)
  // 顶部加载头
  draw.rect(P(676, 46), P(760, 98), fill: rgb("#b0b0b0"), stroke: none)
  draw.circle(P(720, 108), radius: 26 * u, fill: rgb("#d4d4d4"), stroke: st(0.8pt, rgb("#999999")))
  // 支链杆
  ln((716, 116), (592, 376), t: 9pt, paint: rgb("#7a7a7a"))
  ln((718, 116), (812, 372), t: 9pt, paint: rgb("#6e6e6e"))
  ln((724, 112), (846, 360), t: 9pt, paint: rgb("#8a8a8a"))
  // 下节点
  for (cx, cy) in ((584, 384), (816, 384), (852, 368)) {
    draw.circle(P(cx, cy), radius: 26 * u, fill: rgb("#bcbcbc"), stroke: st(0.7pt, rgb("#888888")))
    draw.circle(P(cx, cy), radius: 12 * u, fill: rgb("#e4e4e4"), stroke: st(0.5pt, rgb("#aaaaaa")))
  }
  // 线缆
  for k in range(4) {
    let pts = ()
    for i in range(14) {
      let t = i / 13
      pts.push(P(590 + t * 280, 392 + 28 * calc.sin(t * 5 + k * 1.3) + k * 6))
    }
    draw.line(..pts, stroke: st(0.6pt, rgb("#999999")))
  }
  txt(706, 522, [(b)], size: 13pt)
})
