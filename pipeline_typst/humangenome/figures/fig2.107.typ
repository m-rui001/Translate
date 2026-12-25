// 图 2.107 —— 基因型适合度 1 / 1.02 / 1.01 与 1 / 0.98 / 1.01 下的确定性等位基因频率轨迹
// 原图 1046×385
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1046
#let H = 385
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let cols = (rgb("#222222"), rgb("#2030e0"), rgb("#20a820"), rgb("#d02020"), rgb("#902020"))
  let panel(ox, oy, pw, ph, title, wAA, wAa, waa, startPs, labeltxt) = {
    txt(ox + pw / 2, 22, title, size: 15pt, weight: "bold")
    rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.2pt))
    let tx(g) = ox + g / 1000 * pw
    let ty(p) = oy - p * ph
    for (i, lab) in ("0", "200", "400", "600", "800", "1000").enumerate() {
      let x = ox + i / 5 * pw
      ln((x, oy), (x, oy + 7), stroke: st(o, 1pt))
      txt(x, oy + 24, lab, size: 12pt)
    }
    for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
      let y = oy - i / 5 * ph
      ln((ox, y), (ox - 7, y), stroke: st(o, 1pt))
      txt(ox - 12, y, lab, size: 12pt, anchor: "east", angle: 90deg)
    }
    txt(ox - 58, oy - ph / 2, "等位基因频率 (p)", size: 12pt, angle: 90deg)
    txt(ox + pw / 2, oy + 52, "世代", size: 12pt)
    txt(ox + pw * 0.42, oy - ph * 0.38, "适应度：" + labeltxt, size: 12pt)
    // 迭代动力学：p' = p*(p*wAA + q*wAa)/w̄
    for (j, p0) in startPs.enumerate() {
      let pts = ()
      let p = p0
      for g in range(0, 1001, step: 4) {
        pts.push((tx(g), ty(p)))
        if g < 1000 {
          for kk in range(4) {
            let q = 1 - p
            let wbar = p * p * wAA + 2 * p * q * wAa + q * q * waa
            p = p * (p * wAA + q * wAa) / wbar
          }
        }
      }
      curve(pts, stroke: st(cols.at(j), 1.1pt))
    }
  }
  panel(90, 300, 390, 240, "杂合子优势", 1.01, 1.02, 1.0, (0.5, 0.4, 0.3, 0.1), "1, 1.02, 1.01")
  panel(600, 300, 390, 240, "杂合子劣势", 1.01, 0.98, 1.0, (0.5, 0.37, 0.3, 0.1), "1, 0.98, 1.01")
  // 左图额外深红起于 0.9
  txt(330, 150, "", size: 1pt)
})
