// 图 K.35 10/700 µs 浪涌发生器波形：(a) 开路电压波形；(b) 短路电流波形
// CeTZ 手绘：上下两幅波形，10µs 上升时间与 700µs / 320µs 半峰值时间标注。
#import "./_kit.typ": *

#fig(407, 599, 9.0, u => {
  let ax(x0, y0, xt: 388, yt: 42) = {
    draw.line(P(u, x0, y0), P(u, xt, y0), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
    draw.line(P(u, x0, y0), P(u, x0, yt), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  }
  let darrow(xa, xb, y) = draw.line(P(u, xa, y), P(u, xb, y), stroke: (paint: ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", scale: 0.45, fill: ink))
  let vline(x, y0, y1) = draw.line(P(u, x, y0), P(u, x, y1), stroke: (paint: ink, thickness: 0.7pt))

  // ================= (a) 开路电压波形 =================
  ax(36, 222)
  txt(u, 28, 40, [U], size: 9pt)
  txt(u, 390, 222, [t], size: 9pt)
  let pts = ((36, 222), (58, 218), (78, 198), (96, 158), (112, 108), (128, 70), (144, 60), (160, 62), (200, 82), (250, 108), (300, 134), (340, 158), (372, 180), (392, 198))
  curve(u, pts, stroke: 1.6pt + blue)
  txt(u, 30, 62, [1,0], size: 8pt, anchor: "right")
  txt(u, 30, 140, [0,5], size: 8pt, anchor: "right")
  txt(u, 30, 222, [0,0], size: 8pt, anchor: "right")
  ln(u, (36, 62), (144, 62), stroke: (paint: ink, thickness: 0.6pt))
  ln(u, (36, 140), (340, 140), stroke: (paint: ink, thickness: 0.6pt))
  vline(144, 58, 270)
  vline(340, 140, 252)
  vline(36, 222, 262)
  darrow(36, 144, 248)
  txt(u, 88, 265, [10微秒±30%], size: 8pt)
  darrow(36, 340, 162)
  txt(u, 160, 180, [700微秒±20%], size: 8pt)
  txt(u, 250, 46, [10μs/700μs发生器：\开路电压波形], size: 8pt, anchor: "left")
  draw.line(P(u, 246, 62), P(u, 208, 88), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  ln(u, (128, 82), (160, 44), stroke: (paint: gray, thickness: 0.5pt))
  txt(u, 203, 322, [(a)], size: 11pt)

  // ================= (b) 短路电流波形 =================
  ax(36, 525)
  txt(u, 28, 322, [I], size: 9pt)
  txt(u, 390, 525, [t], size: 9pt)
  let pts2 = ((36, 525), (58, 520), (78, 500), (96, 462), (112, 422), (128, 396), (144, 388), (162, 392), (190, 412), (220, 440), (250, 468), (285, 498), (318, 520), (345, 536), (372, 548), (392, 554))
  curve(u, pts2, stroke: 1.6pt + blue)
  txt(u, 30, 392, [1,0], size: 8pt, anchor: "right")
  txt(u, 30, 460, [0,5], size: 8pt, anchor: "right")
  txt(u, 30, 525, [0,0], size: 8pt, anchor: "right")
  ln(u, (36, 392), (144, 392), stroke: (paint: ink, thickness: 0.6pt))
  ln(u, (36, 460), (285, 460), stroke: (paint: ink, thickness: 0.6pt))
  vline(144, 386, 575)
  vline(285, 460, 565)
  vline(36, 525, 580)
  darrow(36, 144, 562)
  txt(u, 88, 580, [5微秒±20%], size: 8pt)
  darrow(36, 285, 480)
  txt(u, 132, 498, [320微秒±20%], size: 8pt)
  txt(u, 250, 350, [10μs/700μs发生器：\短路电流波形], size: 8pt, anchor: "left")
  draw.line(P(u, 246, 366), P(u, 195, 410), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  ln(u, (126, 412), (156, 370), stroke: (paint: gray, thickness: 0.5pt))
  txt(u, 203, 592, [(b)], size: 11pt)
})
