// =====================================================================
//  图 ch13_fig04 —— 运动知觉决策实验装置与神经环路
//  (a) 受试者注视 Moving Dot Display（随机点运动图，T 时间标记）
//  (b) PC → Arduino → LED Matrix → 光电二极管 → 相关型运动检测 →
//      Visual Area 5（运动信息）→ Area LIP（累积信号决策活动，含抑制）
//  原图：figures/ch13_fig04.png（685×346）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 346, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 346 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647
#let blk(x, y, w, h, body, fill: white, size: 7pt) = {
  rect(x, y, x + w, y + h, fill: fill, stroke: st(rgb("#666666"), 0.7pt))
  txt(x + w / 2, y + h / 2, body, size: size)
}
#let dotrect(x, y, w, h) = {
  rect(x, y, x + w, y + h, fill: rgb("#d8e0f0"), stroke: st(rgb("#5577aa"), 0.9pt))
  for i in range(55) {
    let px = x + 6 + rf(i * 2) * (w - 12)
    let py = y + 6 + rf(i * 2 + 1) * (h - 12)
    circle(px, py, 1.4, fill: rgb("#222222"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(685, 346), fill: white, stroke: none)

  // ================= (a) 受试者与随机点显示 =================
  txt(158, 12, [a], size: 10pt, weight: "bold")
  // 屏幕
  rect(232, 28, 338, 132, fill: rgb("#e8e8e8"), stroke: st(ink, 1.6pt))
  txt(285, 44, [移动点显示], size: 8pt)
  // 点阵圆盘
  circle(285, 84, 36, fill: rgb("#f0f4ff"), stroke: st(rgb("#6688bb"), 1pt))
  for i in range(70) {
    let px = 285 + (rf(i * 2 + 3) - 0.5) * 62
    let py = 84 + (rf(i * 2 + 4) - 0.5) * 62
    if ((px - 285) * (px - 285) + (py - 84) * (py - 84)) < 1100 {
      circle(px, py, 1.2, fill: rgb("#111111"), stroke: none)
    }
  }
  txt(252, 54, [T], size: 11pt, style: "italic")
  txt(314, 54, [T], size: 11pt, style: "italic")
  // 受试者（简笔头像）
  circle(208, 86, 21, fill: rgb("#7a6a5a"), stroke: st(ink, 1pt))
  draw.line(P(190, 112), P(184, 158), P(240, 158), P(236, 112), close: true, fill: rgb("#3a3a3a"), stroke: st(ink, 1pt))
  circle(198, 84, 2, fill: white, stroke: none)
  txt(160, 132, [a], size: 10pt, weight: "bold")

  // ================= (b) 流程框图 =================
  txt(30, 190, [b], size: 10pt, weight: "bold")
  // PC
  blk(12, 218, 32, 20, [PC], fill: rgb("#dcdcdc"))
  arr((44, 228), (60, 228))
  // Arduino
  blk(60, 206, 58, 44, [Arduino], fill: rgb("#d0e0e8"))
  arr((118, 228), (140, 228))
  // 两个上下 LED Matrix
  blk(140, 188, 64, 28, [LED 矩阵], fill: rgb("#f0e0e0"))
  blk(140, 240, 64, 28, [LED 矩阵], fill: rgb("#f0e0e0"))
  arr((172, 216), (172, 240), both: true)
  // 光敏二极管阵列
  dotrect(212, 190, 62, 30)
  dotrect(212, 240, 62, 30)
  txt(243, 238, [光电二极管], size: 6.5pt)
  arr((204, 202), (212, 204))
  arr((204, 254), (212, 252))
  // 相关型运动检测框
  blk(286, 198, 78, 62, [], fill: rgb("#f4f4f4"))
  txt(325, 216, [相关型], size: 6.5pt)
  txt(325, 228, [运动检测], size: 6.5pt)
  arr((274, 204), (286, 216))
  arr((274, 254), (286, 242))
  // Visual Area 5
  blk(398, 202, 82, 54, [], fill: rgb("#e8e8f4"))
  txt(439, 208, [视觉区 5], size: 7pt)
  txt(439, 222, [运动信息], size: 6.5pt)
  arr((364, 216), (398, 222))
  arr((364, 242), (398, 236))
  // Area LIP
  blk(520, 178, 98, 34, [], fill: rgb("#e0f0e0"))
  txt(569, 188, [LIP 区], size: 7pt)
  txt(569, 200, [基于累积信号的活动], size: 5.8pt)
  blk(520, 244, 98, 34, [], fill: rgb("#e0f0e0"))
  txt(569, 254, [LIP 区], size: 7pt)
  txt(569, 266, [基于累积信号的活动], size: 5.8pt)
  // 连接与抑制
  arr((480, 214), (520, 196))
  arr((480, 240), (520, 260))
  arr((569, 212), (569, 244), col: rgb("#c04040"), t: 1.2pt, scale: 0.5, both: true)
  txt(610, 226, [抑制], size: 6.5pt, fill: rgb("#c04040"))
  // 反馈线返回运动信息
  draw.line(P(610, 196), P(640, 196), P(640, 230), P(480, 230), stroke: st(rgb("#888888"), 0.6pt))
})