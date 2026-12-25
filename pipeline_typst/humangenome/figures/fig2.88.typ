// 图 2.88 —— 不同选择系数下的位点频率谱：2Ns=0(红)、−1(蓝)、−10(黑)
// 原图 1031×521
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1031
#let H = 521
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let red = rgb("#f02020")
  let blue = rgb("#1a1ae0")
  let ox = 120
  let oy = 450
  let pw = 830
  let ph = 390
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.6pt))
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    let x = ox + i / 5 * pw
    ln((x, oy), (x, oy + 8), stroke: st(o, 1.4pt))
    txt(x, oy + 30, lab, size: 11.8pt)
  }
  for (i, lab) in ("0", "10", "20", "30", "40").enumerate() {
    let y = oy - i / 4 * ph
    ln((ox, y), (ox - 10, y), stroke: st(o, 1.4pt))
    txt(ox - 30, y, lab, size: 11.8pt, anchor: "east", angle: 90deg)
  }
  let tx(x) = ox + x * pw
  let ty(v) = oy - v / 40 * ph
  // 三种 2Ns 的 SFS
  let sfs(x, twoNs) = {
    if twoNs == 0 { return 1 / x / 6.0 }
    let a = twoNs
    return (1 - calc.exp(-a * (1 - x))) / (x * (1 - x) * (1 - calc.exp(-a)) * calc.exp(-a / 2)) / 20
  }
  let drawcurve(twoNs, col) = {
    let pts = ()
    for i in range(0, 400) {
      let x = 0.015 + i / 399 * 0.97
      let v = sfs(x, twoNs)
      pts.push((tx(x), ty(calc.clamp(v, 0, 41))))
    }
    curve(pts, stroke: st(col, 1.2pt))
  }
  drawcurve(0, red)
  drawcurve(-1, blue)
  drawcurve(-10, o)
  txt(140, 200, "2Ns= 0", size: 8.6pt, fill: red)
  txt(205, 365, "2Ns= −1", size: 8.6pt, fill: blue)
  txt(90, 405, "2Ns= −10", size: 8.6pt)
})
