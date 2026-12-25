// =====================================================================
//  图 ch12_fig13 —— 非线性悬臂梁自激振荡的时域响应（四联图）
//  (左上) x [nm] 由 0 增长至约 850 nm 的稳定振荡包络；
//  (右上) 振荡频率 f [kHz] 由 0 跃升并稳定在约 5.8 kHz；
//  (左下) 横向位移 y [nm]（±0.03 nm 量级，迅速稳定）；
//  (右下) 作动电压 u_act [V] 由 0 建立至约 0.4 V 包络
//  原图：figures/ch12_fig13.png（685×467）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 467, wcm: 13.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 13.0cm, height: 467 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let boxst = st(rgb("#333333"), 0.7pt)
#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647

// 通用面板：画框、刻度、轴标
#let setpanel(x0, y0, x1, y1, ymin, ymax, yticks, ylab, xlab: [t [s]]) = {
  rect(x0, y0, x1, y1, fill: white, stroke: boxst)
  for v in yticks {
    let y = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
    draw.line(P(x0, y), P(x0 + 3, y), stroke: st(ink, 0.5pt))
    txt(x0 - 3, y, [#v], size: 6pt, anchor: "east")
  }
  for i in range(6) {
    let t = i * 0.2
    let x = x0 + t / 1.0 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 3), stroke: st(ink, 0.5pt))
    txt(x, y1 + 10, [#(calc.round(t, digits: 1))], size: 6pt)
  }
  txt(x0 - 24, (y0 + y1) / 2, ylab, size: 7pt, angle: 90deg)
  txt((x0 + x1) / 2, y1 + 25, xlab, size: 7pt)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 467), fill: white, stroke: none)

  // ================= (a) 左上：x(t) 包络 =================
  let (ax0, ay0, ax1, ay1) = (55, 8, 320, 178)
  setpanel(ax0, ay0, ax1, ay1, 0, 800, (0, 200, 400, 600, 800), [x [nm]])
  // 黄绿色密集振荡带（上包络 200 -> 850）
  for i in range(600) {
    let t = i / 599
    let x = ax0 + t * (ax1 - ax0)
    let env = 200 + 650 * (1 - calc.exp(-t * 9))
    let n = (rf(i) - 0.5) * 0.06
    let top = ay1 - (env * (0.96 + n) - 0) / 800 * (ay1 - ay0)
    let bot = ay1 - (env * 0.08) / 800 * (ay1 - ay0)
    draw.line(P(x, bot), P(x, top), stroke: st(rgb("#b0b020"), 0.45pt))
  }

  // ================= (b) 右上：f(t) =================
  let (bx0, by0, bx1, by1) = (385, 8, 660, 178)
  setpanel(bx0, by0, bx1, by1, 0, 6, (0, 2, 4, 6), [f [kHz]])
  let fpts = ()
  for i in range(40) {
    let t = i / 39
    let f = 5.85 * (1 - calc.exp(-t * 30))
    fpts.push((bx0 + t * (bx1 - bx0), by1 - f / 6 * (by1 - by0)))
  }
  pl(fpts, stroke: st(rgb("#d02020"), 1.2pt))

  // ================= (c) 左下：y(t) =================
  let (cx0, cy0, cx1, cy1) = (55, 255, 320, 420)
  setpanel(cx0, cy0, cx1, cy1, -0.03, 0.03, (-0.03, -0.01, 0.01, 0.03), [y [nm]])
  // 蓝色密集带：初始尖峰后稳定 ±0.03
  for i in range(500) {
    let t = i / 499
    let x = cx0 + t * (cx1 - cx0)
    let amp = 0.032 * (1 - calc.exp(-t * 12)) * (1 + 0.8 * calc.exp(-t * 40))
    let lo = cy1 - (0 - amp) / 0.06 * (cy1 - cy0)
    let hi = cy1 - (0 + amp) / 0.06 * (cy1 - cy0)
    draw.line(P(x, lo), P(x, hi), stroke: st(rgb("#1f6fb5"), 0.45pt))
  }

  // ================= (d) 右下：u_act(t) =================
  let (dx0, dy0, dx1, dy1) = (385, 255, 660, 420)
  setpanel(dx0, dy0, dx1, dy1, -0.4, 0.4, (-0.4, -0.2, 0, 0.2, 0.4), [u_act [V]])
  for i in range(500) {
    let t = i / 499
    let x = dx0 + t * (dx1 - dx0)
    let amp = 0.40 * (1 - calc.exp(-t * 14)) * (0.92 + 0.08 * calc.cos(t * 20))
    let lo = dy1 - (0 - amp) / 0.8 * (dy1 - dy0)
    let hi = dy1 - (0 + amp) / 0.8 * (dy1 - dy0)
    draw.line(P(x, lo), P(x, hi), stroke: st(rgb("#1f8a4a"), 0.45pt))
  }
})