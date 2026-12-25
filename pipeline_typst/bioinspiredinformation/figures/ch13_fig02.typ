// =====================================================================
//  图 ch13_fig02 —— 随机决策模型：(a) 随机步长模型（随机游走 → 扩散过程）；
//  (b) 累积器与计数器模型（累积器 → 漏泄补偿累积器 → 泊松计数器）
//  原图：figures/ch13_fig02.png（685×328）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 328, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 328 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647

// 分支连接线
#let branch(x, y, children) = {
  draw.line(P(x, y), P(x - 45, y + 18), P(x + 45, y + 18), stroke: st(ink, 0.6pt))
  draw.line(P(x - 45, y + 18), P(x - 45, y + 32), stroke: st(ink, 0.6pt))
  draw.line(P(x + 45, y + 18), P(x + 45, y + 32), stroke: st(ink, 0.6pt))
}

// 小坐标图
#let miniplot(x0, y0, w, h, ymin, ymax, curves, ylabel: [上], xlab: [时间]) = {
  rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(rgb("#888888"), 0.6pt))
  draw.line(P(x0, y0), P(x0, y0 + h), stroke: st(ink, 0.7pt))
  draw.line(P(x0, y0 + h), P(x0 + w, y0 + h), stroke: st(ink, 0.7pt))
  // 上下基线（红/蓝）
  let ymid = y0 + h / 2
  draw.line(P(x0, ymid), P(x0 + w, ymid), stroke: st(rgb("#b0b0b0"), 0.5pt, dash: (2pt, 2pt)))
  txt(x0 - 8, y0 + 8, [上], size: 7pt)
  txt(x0 - 8, y0 + h - 6, [下], size: 7pt)
  txt(x0 + w / 2, y0 + h + 12, xlab, size: 7pt)
  for (pts, col) in curves {
    pl(pts.map(p => (x0 + p.at(0) * w, ymid - p.at(1) * h / 2)), stroke: st(col, 0.9pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(685, 328), fill: white, stroke: none)

  // ================= (a) =================
  txt(130, 14, [a], size: 10pt, weight: "bold")
  txt(215, 14, [随机步], size: 8pt)
  txt(215, 24, [模型], size: 8pt)
  branch(230, 32, ())
  txt(170, 72, [随机游走], size: 7pt)
  txt(280, 72, [扩散过程], size: 7pt)
  draw.line(P(185, 64), P(185, 82), stroke: st(ink, 0.5pt))
  draw.line(P(285, 64), P(285, 82), stroke: st(ink, 0.5pt))

  // 左图：随机游走阶梯曲线（红/蓝）
  let pts1 = ()
  let v = 0.0
  pts1.push((0, 0))
  for i in range(1, 26) {
    v = v + (rf(i + 10) - 0.5) * 0.35
    pts1.push((i / 25, v * 0.9))
  }
  miniplot(130, 118, 90, 55, -1, 1, ((((0, 0), (0.25, 0.2), (0.5, 0.35), (0.75, 0.55), (1.0, 0.7)), rgb("#e07070")), (pts1, rgb("#8ab8e0"))))
  // 右侧扩散珠状/阶梯图
  let pts2 = ()
  for i in range(26) {
    let t = i / 25
    pts2.push((t, -0.1 + t * 0.75 + (rf(i + 50) - 0.5) * 0.15))
  }
  miniplot(250, 118, 90, 55, -1, 1, ((pts2, rgb("#e07070")),))
  txt(420, 172, [时间], size: 7pt)

  // ================= (b) =================
  txt(445, 100, [b], size: 10pt, weight: "bold")
  txt(535, 14, [累加器与计数器], size: 8pt)
  txt(535, 24, [模型], size: 8pt)
  branch(535, 32, ())
  txt(410, 72, [累加器模型], size: 7pt)
  txt(512, 72, [漏电补偿], size: 7pt)
  txt(512, 82, [累加器], size: 7pt)
  txt(620, 72, [泊松计数器], size: 7pt)
  txt(620, 82, [模型], size: 7pt)

  // 左图：累积器（绿色爬升）
  let acc1 = ()
  for i in range(30) {
    let t = i / 29
    acc1.push((t, 0.05 + 0.62 * t))
  }
  miniplot(370, 118, 90, 55, -1, 1, ((acc1, rgb("#70c090")),))
  // 右图：漏泄累积器（红线先升后饱和）
  let acc2 = ()
  for i in range(30) {
    let t = i / 29
    acc2.push((t, -0.08 + 0.5 * (1 - calc.exp(-t * 3.2)) + 0.25 * t))
  }
  miniplot(490, 118, 90, 55, -1, 1, ((acc2, rgb("#e07070")),))
  draw.line(P(298, 140), P(298, 176), stroke: st(rgb("#c0c0c0"), 0.8pt))
})