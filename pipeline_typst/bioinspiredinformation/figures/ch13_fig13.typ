// =====================================================================
//  图 ch13_fig13 —— 两阶段（Stage S1 / S2）电压时域波形
//  Stage S1：黑色曲线自 0 爬升至 ~2.5 V 的锯齿波；红色曲线带噪声上升后
//  下降至 0（右上角插图为局部放大细节）
//  Stage S2：灰色密集振荡带在 0–2.5 V 间，约 10 s 后衰减为 0
//  原图：figures/ch13_fig13.png（685×462）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 462, wcm: 13.0)
#let (P, rect, circle, txt, ln, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.pl, kit.u)
#set page(width: 13.0cm, height: 462 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647

#let frame(x0, y0, x1, y1, title) = {
  txt((x0 + x1) / 2, y0 - 10, title, size: 8pt)
  rect(x0, y0, x1, y1, fill: white, stroke: st(rgb("#999999"), 0.7pt))
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.7pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.7pt))
  for v in (0, 0.5, 1.0, 1.5, 2.0, 2.5) {
    let y = y1 - v / 2.5 * (y1 - y0)
    draw.line(P(x0, y), P(x0 - 4, y), stroke: st(ink, 0.6pt))
    txt(x0 - 6, y, [#(calc.round(v, digits: 1))], size: 6.5pt, anchor: "east")
  }
  for t in (0, 5, 10, 15) {
    let x = x0 + t / 18 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: st(ink, 0.6pt))
    txt(x, y1 + 12, [#t], size: 6.5pt)
  }
  txt(x0 - 26, (y0 + y1) / 2, [电压（V）], size: 7.5pt, angle: 90deg)
  txt((x0 + x1) / 2, y1 + 24, [时间（s）], size: 8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 462), fill: white, stroke: none)

  // ================= Stage S1 =================
  let (ax0, ay0, ax1, ay1) = (72, 32, 512, 180)
  frame(ax0, ay0, ax1, ay1, [阶段 S₁])
  let AX(t) = ax0 + t / 18 * (ax1 - ax0)
  let AY(v) = ay1 - v / 2.5 * (ay1 - ay0)
  let blk = ((0, 0.1), (0.6, 0.2), (1.2, 0.9), (2.5, 1.45), (4.5, 1.8), (6.5, 2.0), (8.0, 2.15), (9.2, 2.5), (9.4, 2.1), (10.5, 1.0), (11.8, 0.2), (12.2, 0.15))
  pl(blk.map(p => (AX(p.at(0)), AY(p.at(1)))), stroke: st(ink, 1.0pt))
  let redpts = ()
  for i in range(120) {
    let t = i / 119 * 12
    let base = if t < 4 { 0.15 + t * 0.3 } else if t < 9 { 1.3 - (t - 4) * 0.22 } else { 0.4 - (t - 9) * 0.26 }
    let noise = (rf(i * 2 + 3) - 0.5) * 0.35
    redpts.push((AX(t), AY(calc.max(0.05, base + noise))))
  }
  pl(redpts, stroke: st(rgb("#d04040"), 0.7pt))

  // 右上插图（局部细节放大）
  rect(390, 38, 505, 116, fill: rgb("#f8f8f8"), stroke: st(rgb("#888888"), 0.7pt))
  let ins = ((0, 0.45), (0.2, 0.50), (0.35, 0.42), (0.55, 0.55), (0.75, 0.48), (0.9, 0.62), (1.0, 0.58))
  pl(ins.map(p => (394 + p.at(0) * 106, 108 - p.at(1) * 60)), stroke: st(ink, 0.7pt))
  pl(((0, 0.4), (0.25, 0.42), (0.5, 0.47), (0.75, 0.44), (1.0, 0.55)).map(p => (394 + p.at(0) * 106, 108 - p.at(1) * 60)), stroke: st(rgb("#d04040"), 0.7pt))
  for t in (0, 0.2, 0.4, 0.6) { txt(394 + t * 106, 122, [#t], size: 5pt) }

  // ================= Stage S2 =================
  let (bx0, by0, bx1, by1) = (72, 258, 512, 406)
  frame(bx0, by0, bx1, by1, [阶段 S₂])
  let BX(t) = bx0 + t / 18 * (bx1 - bx0)
  let BY(v) = by1 - v / 2.5 * (by1 - by0)
  for i in range(700) {
    let t = i / 699 * 18
    let x = BX(t)
    let amp = if t < 10 { 2.4 * (0.55 + 0.45 * rf(i)) } else { 2.4 * calc.exp(-(t - 10) * 3.2) * rf(i) }
    let top = BY(calc.max(0, amp))
    let bot = BY(0)
    draw.line(P(x, bot), P(x, top), stroke: st(rgb("#8a8a8a"), 0.45pt))
  }
  draw.line(P(bx0, BY(0.05)), P(bx1, BY(0.05)), stroke: st(rgb("#d04040"), 0.7pt))
})