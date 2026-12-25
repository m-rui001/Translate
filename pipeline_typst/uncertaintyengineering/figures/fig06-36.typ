// =====================================================================
// 图 6.36 —— 铰孔 → 装配 → 使用 的阶段链、各阶段不确定因素、量测/预测回路
// 原图：figures/fig06-36.png（955×529）
// 说明：圆角方框为阶段；上方为工序图标，下方为参数条目与模型纸页；
//       实线为物流/信息流，虚线为质量控制与管理回路。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 955
#let H = 529
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let arr(a, b, t: 1.1pt, paint: black) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint),
  mark: (end: "stealth", fill: paint, scale: 0.5),
)
#let rbox(x0, y0, x1, y1, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(1.2pt, black), radius: 10pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2, label, size: 11pt)
}
// 纸页（模型，三张叠放，右下角折角）
#let sheets(x0, y0) = {
  for (dx, dy) in ((14, -10), (8, -6), (0, 0)) {
    let a = (x0 + dx, y0 + dy)
    let b = (x0 + 48 + dx, y0 + dy)
    let c = (x0 + 48 + dx, y0 + 58 + dy)
    let d = (x0 + dx, y0 + 58 + dy)
    if dx == 0 {
      draw.line(P(..a), P(b.at(0) - 8, b.at(1)), P(b.at(0), b.at(1) + 8), P(..c), P(..d), close: true,
        fill: white, stroke: st(1.1pt, black))
      ln((b.at(0) - 8, b.at(1)), (b.at(0) - 8, b.at(1) + 8), t: 0.8pt)
      ln((b.at(0) - 8, b.at(1) + 8), (b.at(0), b.at(1) + 8), t: 0.8pt)
    } else {
      ln(a, b, t: 0.9pt)
      ln(b, c, t: 0.9pt)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 顶部图标 ============
  // (1) 钻孔图标（板材 + 孔 + 刀具）
  draw.rect(P(96, 62), P(196, 82), fill: white, stroke: st(1pt, black))
  draw.line(P(140, 20), P(140, 62), stroke: st(1.2pt, black))
  draw.line(P(146, 20), P(146, 62), stroke: st(1.2pt, black))
  draw.line(P(136, 30), P(150, 30), stroke: st(1pt, black))
  draw.line(P(128, 62), P(128, 78), P(152, 78), P(152, 62), stroke: st(1pt, black))
  for k in range(4) {
    draw.line(P(126 + k * 5, 46), P(131 + k * 5, 52), stroke: st(0.7pt, black))
  }
  // (2) 工具交叉图标（扳手 + 螺丝刀）
  ln((385, 44), (455, 78), t: 3pt)
  draw.circle(P(455, 78), radius: 12 * u, fill: white, stroke: st(1.2pt, black))
  ln((448, 60), (398, 34), t: 4pt)
  draw.line(P(390, 26), P(404, 26), P(406, 40), P(392, 40), close: true, fill: white, stroke: st(1pt, black))
  // (3) 汽车图标
  draw.line(P(700, 86), P(708, 46), P(724, 32), P(760, 28), P(788, 34), P(804, 52), P(822, 58),
    P(824, 86), close: true, fill: white, stroke: st(1.2pt, black))
  draw.line(P(716, 62), P(816, 62), stroke: st(1pt, black))
  draw.line(P(740, 34), P(758, 34), P(774, 62), P(724, 62), close: true, fill: white, stroke: st(1pt, black))
  for cx in (724, 800) {
    draw.circle(P(cx, 88), radius: 10 * u, fill: white, stroke: st(1.2pt, black))
  }

  // ============ 阶段方框 ============
  rbox(60, 108, 240, 140, [铰孔])
  rbox(392, 108, 572, 140, [装配])
  rbox(710, 108, 890, 140, [使用])
  rbox(72, 372, 250, 404, [铰孔])
  rbox(396, 372, 574, 404, [装配])
  rbox(722, 372, 900, 404, [使用])

  // ============ 实线物流/信息流 ============
  ln((0, 90), (44, 90), t: 1.1pt)
  arr((44, 90), (56, 90))
  arr((240, 124), (388, 124))
  arr((572, 124), (706, 124))
  arr((890, 124), (950, 124))
  ln((0, 90), (0, 392), t: 1.1pt)
  ln((0, 392), (68, 392), t: 1.1pt)
  // 底部行之间（虚线，双向）
  draw.line(P(250, 388), P(396, 388), stroke: (paint: black, thickness: 1pt, dash: (7pt, 4pt)),
    mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  draw.line(P(574, 388), P(722, 388), stroke: (paint: black, thickness: 1pt, dash: (7pt, 4pt)),
    mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  arr((900, 392), (950, 392))
  // 首端双箭头（左侧上下行之间）
  arr((0, 160), (60, 160))
  arr((24, 160), (24, 388))
  arr((24, 388), (68, 388))

  // ============ 虚线管理/质检回路 ============
  // 上排下方虚线回流
  draw.line(P(536, 140), P(536, 388), stroke: (paint: black, thickness: 1pt, dash: (7pt, 5pt)))
  draw.line(P(862, 140), P(862, 388), stroke: (paint: black, thickness: 1pt, dash: (7pt, 5pt)))
  // 底部向下引线到预测
  draw.line(P(280, 404), P(280, 446), P(322, 446), stroke: (paint: black, thickness: 1pt, dash: (7pt, 5pt)))
  draw.line(P(604, 404), P(604, 446), P(646, 446), stroke: (paint: black, thickness: 1pt, dash: (7pt, 5pt)))
  draw.line(P(900, 404), P(900, 446), P(940, 446), stroke: (paint: black, thickness: 1pt, dash: (7pt, 5pt)))
  arr((322, 446), (332, 446))
  arr((646, 446), (656, 446))
  arr((940, 446), (950, 446))

  // ============ 参数条目 ============
  // 阶段 1
  txt(106, 174, [轴线], size: 10.5pt)
  txt(106, 198, [不对中], size: 10.5pt)
  let l1 = ([跳动误差], [力], [切削速度], [不确定性], [几何])
  for (i, s) in l1.enumerate() { txt(106, 226 + i * 24, s, size: 10.5pt) }
  // 阶段间 1-2
  let m1 = ([粗糙度], [公差], [配合], [...])
  for (i, s) in m1.enumerate() { txt(300, 164 + i * 24, s, size: 10.5pt) }
  // 阶段 2
  let l2 = ([装配工时], [工具], [标准], [操作], [时间], [...])
  for (i, s) in l2.enumerate() { txt(466, 172 + i * 24, s, size: 10.5pt) }
  // 阶段间 2-3
  txt(628, 166, [质检通过], size: 10.5pt)
  txt(600, 198, [...] , size: 10.5pt)
  // 阶段 3
  txt(792, 190, [效率], size: 10.5pt)
  txt(792, 216, [维护], size: 10.5pt)
  let l3 = ([稳定控制], [验收], [舒适性], [安全性], [...])
  for (i, s) in l3.enumerate() { txt(792, 244 + i * 24, s, size: 10.5pt) }

  // ============ 底部模型纸页与“预测” ============
  sheets(128, 420)
  sheets(460, 420)
  sheets(778, 420)
  txt(300, 472, [预测], size: 11pt)
  txt(622, 472, [预测], size: 11pt)
})
