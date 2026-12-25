// =====================================================================
// 图 5.60 —— 并联柔顺机构（六支链）结构简图 (a) 与试验台照片 (b)
// 原图：figures/fig05-60.png（1000×490）
// 说明：(a) 为精确线框图（节点 S1–S4、杆 b1–b6、力 F_z' 与坐标轴）；
//       (b) 照片用灰度线框/色块示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 490
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
// 球形节点（多孔方位盘）
#let knuckle(cx, cy, r: 30) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st(1pt, black))
  draw.circle(P(cx, cy), radius: r * 0.62 * u, fill: white, stroke: st(0.7pt, black))
  for a in (0deg, 60deg, 120deg, 180deg, 240deg, 300deg) {
    draw.circle(P(cx + r * 0.8 * calc.cos(a), cy + r * 0.8 * calc.sin(a)), radius: 2.6 * u, fill: black, stroke: none)
  }
  draw.circle(P(cx, cy), radius: r * 0.2 * u, fill: black, stroke: none)
}
// 夹持座（斜方块）
#let clamp(cx, cy, ang: 0deg) = {
  draw.rect(P(cx - 22, cy - 12), P(cx + 22, cy + 12), fill: white, stroke: st(1pt, black), radius: 2pt)
  draw.rect(P(cx - 10, cy - 16), P(cx + 10, cy - 10), fill: white, stroke: st(0.8pt, black))
  draw.rect(P(cx - 10, cy + 10), P(cx + 10, cy + 16), fill: white, stroke: st(0.8pt, black))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 六支链结构简图 ============
  // 节点坐标
  let S4 = (352, 102)
  let S1 = (772, 316)
  let S2 = (728, 428)
  let S3 = (156, 318)
  // 杆件（双线表示杆）
  for (p, q) in ((S3, S4), (S4, S2), (S4, S1), (S3, S1), (S3, S2), (S2, S1)) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: st(4.5pt, white))
    draw.line(P(p.at(0) - 2, p.at(1) - 2), P(q.at(0) - 2, q.at(1) - 2), stroke: st(0.8pt, black))
    draw.line(P(p.at(0) + 2, p.at(1) + 2), P(q.at(0) + 2, q.at(1) + 2), stroke: st(0.8pt, black))
  }
  // 节点与夹持座
  knuckle(..S4, r: 26)
  clamp(S4.at(0) - 26, S4.at(1) + 30)
  clamp(S4.at(0) + 8, S4.at(1) + 36)
  knuckle(..S1, r: 26)
  clamp(S1.at(0) - 44, S1.at(1) - 6)
  clamp(S1.at(0) - 40, S1.at(1) + 30)
  knuckle(..S2, r: 28)
  clamp(S2.at(0) - 34, S2.at(1) - 46)
  clamp(S2.at(0) - 46, S2.at(1) - 24)
  knuckle(..S3, r: 26)
  clamp(S3.at(0) + 28, S3.at(1) - 22)
  clamp(S3.at(0) + 20, S3.at(1) - 48)
  // 中心杆件（b6 水平）
  ln((186, 334), (742, 334), t: 1pt)
  ln((186, 340), (742, 340), t: 1pt)

  // 力 F_z' 向下
  draw.line(P(352, 16), P(352, 66), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(372, 28), text(size: 13pt)[$F_z'$], anchor: "west", padding: 0pt)
  // 坐标轴
  draw.line(P(490, 340), P(490, 268), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(490, 340), P(416, 340), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(490, 340), P(516, 380), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(506, 278), text(size: 12pt)[$z'$], anchor: "west", padding: 0pt)
  draw.content(P(406, 356), text(size: 12pt)[$x'$], anchor: "center", padding: 0pt)
  draw.content(P(530, 388), text(size: 12pt)[$y'$], anchor: "west", padding: 0pt)

  // 标注 S1–S4 与 b1–b6
  txt(400, 100, [$S_4$], size: 13pt, anchor: "west")
  txt(816, 306, [$S_1$], size: 13pt, anchor: "west")
  txt(770, 452, [$S_2$], size: 13pt, anchor: "west")
  txt(86, 302, [$S_3$], size: 13pt, anchor: "west")
  txt(266, 214, [$b_3$], size: 13pt)
  txt(606, 166, [$b_1$], size: 13pt)
  txt(430, 266, [$b_2$], size: 13pt)
  txt(756, 392, [$b_4$], size: 13pt)
  txt(292, 392, [$b_5$], size: 13pt)
  txt(292, 334, [$b_6$], size: 13pt)

  // 比例尺 200 mm
  draw.line(P(22, 456), P(176, 456), stroke: st(1pt, black))
  draw.line(P(22, 446), P(22, 466), stroke: st(1pt, black))
  draw.line(P(176, 446), P(176, 466), stroke: st(1pt, black))
  txt(92, 436, [200 mm], size: 13pt)
  txt(458, 478, [(a)], size: 13pt)

  // ============ (b) 试验台照片（灰度示意近似）============
  draw.rect(P(560, 12), P(988, 476), fill: white, stroke: none)
  // 背景立柱（浅灰竖条）
  draw.rect(P(582, 20), P(626, 470), fill: rgb("#d6d6d6"), stroke: none)
  draw.rect(P(902, 20), P(948, 470), fill: rgb("#d0d0d0"), stroke: none)
  draw.rect(P(560, 20), P(582, 470), fill: rgb("#e4e4e4"), stroke: none)
  // 底部平台（透视）
  draw.line(P(560, 360), P(640, 420), P(988, 430), P(988, 476), P(560, 476), close: true, fill: rgb("#c8c8c8"), stroke: none)
  // 顶部加载头
  draw.rect(P(732, 34), P(808, 86), fill: rgb("#b8b8b8"), stroke: none)
  draw.circle(P(770, 86), radius: 26 * u, fill: rgb("#d8d8d8"), stroke: st(0.8pt, rgb("#999999")))
  // 三根支链（粗灰杆）
  ln((762, 88), (612, 356), t: 11pt, paint: rgb("#8a8a8a"))
  ln((764, 90), (800, 392), t: 11pt, paint: rgb("#7a7a7a"))
  ln((772, 92), (958, 384), t: 11pt, paint: rgb("#8f8f8f"))
  // 下方三节点（亮灰球）
  for (cx, cy) in ((600, 360), (806, 406), (966, 392)) {
    draw.circle(P(cx, cy), radius: 30 * u, fill: rgb("#cfcfcf"), stroke: st(0.8pt, rgb("#999999")))
    draw.circle(P(cx, cy), radius: 14 * u, fill: rgb("#e8e8e8"), stroke: st(0.6pt, rgb("#aaaaaa")))
  }
  // 斜撑与连线
  ln((600, 360), (806, 406), t: 2pt, paint: rgb("#b0b0b0"))
  ln((806, 406), (966, 392), t: 2pt, paint: rgb("#b0b0b0"))
  ln((600, 360), (966, 392), t: 1.6pt, paint: rgb("#c0c0c0"))
  // 线缆（细曲线）
  for k in range(4) {
    let pts = ()
    for i in range(12) {
      let t = i / 11
      pts.push(P(610 + t * 350, 350 + 30 * calc.sin(t * 6 + k) + k * 5))
    }
    draw.line(..pts, stroke: st(0.6pt, rgb("#999999")))
  }
  txt(770, 478, [(b)], size: 13pt)
})
