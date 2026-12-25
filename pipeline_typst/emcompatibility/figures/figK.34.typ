// 图 K.34 1.2/50 µs 浪涌发生器波形：(a) 开路电压波形；(b) 短路电流波形
// CeTZ 手绘：上下两幅波形，含峰值标记、上升时间/半峰值时间双箭头、30% 反向峰值标注。
#import "./_kit.typ": *

#fig(451, 614, 9.5, u => {
  // ---------- 通用单幅波形绘制 ----------
  let ax(x0, y0, xt: 430, yt: 45) = {
    draw.line(P(u, x0, y0), P(u, xt, y0), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
    draw.line(P(u, x0, y0), P(u, x0, yt), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  }
  let darrow(xa, xb, y) = {
    draw.line(P(u, xa, y), P(u, xb, y), stroke: (paint: ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", scale: 0.45, fill: ink))
  }
  let vline(x, y0, y1) = draw.line(P(u, x, y0), P(u, x, y1), stroke: (paint: ink, thickness: 0.7pt))

  // ================= (a) 开路电压波形 =================
  ax(40, 216)
  txt(u, 33, 42, [U], size: 9pt)
  txt(u, 432, 216, [t], size: 9pt)
  // 电压波形：快速上升到峰值，再按 50µs 指数衰减并出现 30% 反峰
  let pts = ((40, 216), (62, 205), (82, 180), (100, 140), (114, 100), (128, 74), (142, 66), (158, 72), (190, 96), (230, 130), (275, 166), (312, 196), (340, 216), (360, 232), (378, 243), (395, 239), (414, 224), (426, 213))
  curve(u, pts, stroke: 1.6pt + blue)
  // 幅值刻度与水平参考线
  txt(u, 34, 68, [1,0], size: 8pt, anchor: "right")
  txt(u, 34, 135, [0,5], size: 8pt, anchor: "right")
  txt(u, 34, 216, [0,0], size: 8pt, anchor: "right")
  ln(u, (40, 68), (142, 68), stroke: (paint: ink, thickness: 0.6pt))
  ln(u, (40, 135), (310, 135), stroke: (paint: ink, thickness: 0.6pt))
  // 峰值与半峰值时刻垂线
  vline(142, 62, 265)
  vline(312, 216, 255)
  vline(40, 216, 258)
  // 上升时间 1.2µs ±30%
  darrow(40, 142, 245)
  txt(u, 91, 262, [1.2微秒\±30%], size: 8pt)
  // 半峰值时间 50µs ±20%
  darrow(40, 312, 158)
  txt(u, 176, 175, [50微秒±20%], size: 8pt)
  // 30% 最大反峰
  draw.line(P(u, 378, 243), P(u, 426, 243), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(u, 404, 216), P(u, 404, 243), stroke: (paint: ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", scale: 0.4, fill: ink))
  txt(u, 362, 258, [最多 30%], size: 8pt, anchor: "right")
  // 图内注释与引线
  txt(u, 250, 52, [1.2μs/50μs发生器：\开路电压波形], size: 8pt, anchor: "left")
  draw.line(P(u, 246, 68), P(u, 206, 110), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  // 峰值切线（细斜线）
  ln(u, (128, 88), (158, 48), stroke: (paint: gray, thickness: 0.5pt))
  txt(u, 225, 330, [(a)], size: 11pt)

  // ================= (b) 短路电流波形 =================
  ax(40, 540)
  txt(u, 33, 330, [I], size: 9pt)
  txt(u, 432, 540, [t], size: 9pt)
  let pts2 = ((40, 540), (58, 532), (76, 510), (92, 475), (106, 430), (122, 404), (140, 398), (158, 404), (185, 424), (215, 450), (245, 480), (272, 508), (295, 532), (318, 540), (348, 560), (376, 571), (398, 570), (418, 562))
  curve(u, pts2, stroke: 1.6pt + blue)
  txt(u, 34, 400, [1,0], size: 8pt, anchor: "right")
  txt(u, 34, 408, [0,9], size: 8pt, anchor: "right")
  txt(u, 34, 450, [0,5], size: 8pt, anchor: "right")
  txt(u, 34, 540, [0,0], size: 8pt, anchor: "right")
  ln(u, (40, 400), (140, 400), stroke: (paint: ink, thickness: 0.6pt))
  ln(u, (40, 410), (140, 410), stroke: (paint: ink, thickness: 0.5pt))
  ln(u, (40, 450), (265, 450), stroke: (paint: ink, thickness: 0.6pt))
  vline(140, 396, 590)
  vline(265, 450, 600)
  vline(40, 540, 605)
  darrow(40, 140, 570)
  txt(u, 90, 588, [8微秒\±20%], size: 8pt)
  darrow(40, 265, 462)
  txt(u, 140, 478, [20微秒±20%], size: 8pt)
  // 30% 反峰
  ln(u, (376, 572), (425, 572), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(u, 420, 540), P(u, 420, 572), stroke: (paint: ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", scale: 0.4, fill: ink))
  txt(u, 434, 562, [最多 30%], size: 8pt, anchor: "right")
  txt(u, 250, 350, [1.2μs/50μs发生器：\短路电流波形], size: 8pt, anchor: "left")
  draw.line(P(u, 246, 366), P(u, 205, 430), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  ln(u, (122, 420), (152, 372), stroke: (paint: gray, thickness: 0.5pt))
  txt(u, 225, 595, [(b)], size: 11pt)
})
