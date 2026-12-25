// =====================================================================
//  图 ch15_fig07 —— 振荡神经元在抑制/恢复阶段的脉冲与频率响应
//  (a) 总电流 I_tot(t) 的规则脉冲串（0–70 s）；
//  (b) 脉冲起始幅值（mV），并含 Depressed / Recovered 两类样本；
//  (c) 振荡频率（Hz）在刺激期间出现明显下降后恢复
//  原图：figures/ch15_fig07.png（685×1112）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 1112, wcm: 11.0)
#let (P, rect, circle, txt, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.pl, kit.u)
#set page(width: 11.0cm, height: 1112 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let bluec = rgb("#4a90c8")
#let orangec = rgb("#e08020")
#let redc = rgb("#d04040")

#let framepanel(x0, y0, x1, y1, ylab, ymin, ymax, yticks) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(rgb("#aaaaaa"), 0.7pt))
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.7pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.7pt))
  for v in yticks {
    let y = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
    draw.line(P(x0, y), P(x0 - 4, y), stroke: st(ink, 0.6pt))
    txt(x0 - 6, y, [#v], size: 6.5pt, anchor: "east")
  }
  for t in (0, 10, 20, 30, 40, 50, 60, 70) {
    let x = x0 + t / 70 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: st(ink, 0.6pt))
    txt(x, y1 + 12, [#t], size: 6.5pt)
  }
  txt(x0 - 28, (y0 + y1) / 2, ylab, size: 7.5pt, angle: 90deg)
  txt((x0 + x1) / 2, y1 + 26, [时间 [s]], size: 7.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 1112), fill: white, stroke: none)

  // ================= (a) I_tot(t) =================
  txt(4, 18, [(a)], size: 10pt)
  let (ax0, ay0, ax1, ay1) = (90, 40, 650, 300)
  framepanel(ax0, ay0, ax1, ay1, [I_tot [nA]], -1.5, 1.5, (-1, 0, 1))
  let AX(t) = ax0 + t / 70 * (ax1 - ax0)
  let AY(v) = ay1 - (v + 1.5) / 3.0 * (ay1 - ay0)
  // 尖峰脉冲串：前 5s 蓝色，之后频繁交替
  for i in range(150) {
    let t = 1 + i * 0.46
    let col = if i > 8 and i < 120 { orangec } else { bluec }
    let pts = ((AX(t), AY(-1.2)), (AX(t + 0.03), AY(1.1)), (AX(t + 0.06), AY(-1.2)))
    pl(pts, stroke: st(col, 0.7pt))
  }
  // 图例
  draw.line(P(540, 52), P(560, 52), stroke: st(orangec, 1pt))
  txt(564, 52, [抑制], size: 6pt, anchor: "west")
  draw.line(P(540, 66), P(560, 66), stroke: st(bluec, 1pt))
  txt(564, 66, [恢复], size: 6pt, anchor: "west")

  // ================= (b) 脉冲起始幅值 =================
  txt(4, 368, [(b)], size: 10pt)
  let (bx0, by0, bx1, by1) = (90, 390, 650, 650)
  framepanel(bx0, by0, bx1, by1, [脉冲起始幅度 [mV]], 710, 730, (710, 720, 730))
  let BX(t) = bx0 + t / 70 * (bx1 - bx0)
  let BY(v) = by1 - (v - 710) / 20 * (by1 - by0)
  let base = ()
  for i in range(70) {
    let t = i
    let v = if t < 20 { 726 - (t / 20) * 4 } else if t < 22 { 728 } else { 726 - (t - 22) * 0.1 }
    base.push((BX(t), BY(v)))
  }
  pl(base, stroke: st(bluec, 0.8pt))
  let recov = ()
  for i in range(70) {
    let t = i
    let v = if t < 22 { 726 - t * 0.12 } else { 724.5 + (t - 22) * 0.03 }
    recov.push((BX(t), BY(v)))
  }
  pl(recov, stroke: st(orangec, 0.7pt))
  // 图例
  draw.line(P(540, 402), P(560, 402), stroke: st(orangec, 1pt))
  txt(564, 402, [抑制], size: 6pt, anchor: "west")
  draw.line(P(540, 416), P(560, 416), stroke: st(bluec, 1pt))
  txt(564, 416, [恢复], size: 6pt, anchor: "west")

  // ================= (c) 频率 =================
  txt(4, 738, [(c)], size: 10pt)
  let (cx0, cy0, cx1, cy1) = (90, 760, 650, 1010)
  framepanel(cx0, cy0, cx1, cy1, [频率 [Hz]], 100, 200, (100, 140, 180))
  let CX(t) = cx0 + t / 70 * (cx1 - cx0)
  let CY(v) = cy1 - (v - 100) / 100 * (cy1 - cy0)
  // 频率：0-10s 高 170Hz -> 刺激期下降至 ~125 -> 恢复
  let freq = ((0, 170), (5, 168), (10, 150), (15, 125), (20, 128), (25, 150), (35, 168), (45, 172), (55, 165), (70, 172))
  pl(freq.map(p => (CX(p.at(0)), CY(p.at(1)))), stroke: st(redc, 0.9pt))
  // 图例
  draw.line(P(540, 774), P(560, 774), stroke: st(redc, 1pt))
  txt(564, 774, [抑制], size: 6pt, anchor: "west")
  draw.line(P(540, 788), P(560, 788), stroke: st(bluec, 1pt))
  txt(564, 788, [恢复], size: 6pt, anchor: "west")
})