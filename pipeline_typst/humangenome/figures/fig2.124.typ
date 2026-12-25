// 图 2.124 —— 1 号染色体上的多样性水平：观测值 vs CADD 预测值
// 原图 1830×864
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1830
#let H = 864
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let grd = rgb("#8a8a8a")
  let obs = rgb("#1f4a55")
  let pred = rgb("#f0a020")
  txt(200, 60, "A", size: 12.7pt, weight: "bold", anchor: "west")
  let ox = 185
  let oy = 760
  let pw = 1600
  let ph = 660
  rect(ox, oy - ph, ox + pw, oy, stroke: st(grd, 1.2pt))
  // x 轴 25..225 Mb，绘图范围 ~0..240
  let tx(x) = ox + x / 240 * pw
  let ty(v) = oy - v / 1.8 * ph
  for i in range(0, 13) {
    let x = tx(i * 20)
    ln((x, oy - ph), (x, oy), stroke: st(rgb("#dddddd"), 0.8pt))
  }
  for (i, lab) in ("25", "75", "125", "175", "225").enumerate() {
    let x = tx(if i == 0 { 25 } else { i * 50 + 25 })
    ln((x, oy), (x, oy + 7), stroke: st(o, 1pt))
    txt(x, oy + 34, lab, size: 10pt)
  }
  for (i, lab) in ("0.0", "0.5", "1.0", "1.5").enumerate() {
    let y = ty(i * 0.5)
    ln((ox, y), (ox - 8, y), stroke: st(o, 1pt))
    txt(ox - 16, y, lab, size: 10pt, anchor: "east")
  }
  txt(40, oy - ph / 2, "diversity level (π/π̄)", size: 11.8pt, angle: 90deg)
  txt(ox + pw / 2, oy + 85, "position on chromosome 1 (in Mb)", size: 12.7pt)
  // 生成曲线：均值 1 + 若干正弦叠加 + 局部低谷（约 40-50 Mb, 160 Mb 附近）
  let f(x, seed) = {
    let base = 0.96 + 0.10 * calc.sin(x / 12 + seed) + 0.09 * calc.sin(x / 5.3 + seed * 2) + 0.07 * calc.sin(x / 2.4 + seed * 3)
    let dip = -0.28 * calc.exp(-calc.pow((x - 42) / 10, 2) / 2) - 0.15 * calc.exp(-calc.pow((x - 75) / 12, 2) / 2) - 0.2 * calc.exp(-calc.pow((x - 155) / 8, 2) / 2)
    return base + dip
  }
  // 分段（约 40-55 Mb 与 150-160 Mb 有缺口；145 Mb 处跳变）
  for (a, b) in ((1, 40), (55, 112), (140, 238)) {
    let po = ()
    let pp = ()
    let n = int((b - a) * 1.5)
    for i in range(n) {
      let x = a + (b - a) * i / (n - 1)
      po.push((tx(x), ty(calc.clamp(f(x, 0.3) + 0.05 * calc.sin(x * 2.1), 0.15, 1.75))))
      pp.push((tx(x), ty(calc.clamp(f(x, 0.9) * 0.98 + 0.02, 0.15, 1.75))))
    }
    curve(po, stroke: st(obs, 1.4pt))
    curve(pp, stroke: st(pred, 1.8pt), fill: none)
  }
  // 图例
  rect(1290, 660, 1670, 790, fill: white, stroke: st(rgb("#cccccc"), 0.8pt))
  ln((1310, 700), (1360, 700), stroke: st(obs, 2pt)); txt(1375, 700, "observed", size: 11.8pt, anchor: "west")
  ln((1310, 755), (1360, 755), stroke: st(pred, 2pt)); txt(1375, 755, "predicted (CADD)", size: 11.8pt, anchor: "west")
})
