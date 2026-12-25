// 图 2.97 —— 选择清除后杂合度随距扫描位点距离的变化：A. 低重组 B. 高重组
// 原图 1132×439
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1132
#let H = 439
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#1010d0")
  // 面板助手：dmax 左右范围、s=1% 宽度 wb、s=0.1% 宽度 wk
  let panel(ox, oy, pw, ph, title, dmax, wb, wk, xticks) = {
    txt(ox + pw / 2, 22, title, size: 13pt)
    rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.2pt))
    let tx(d) = ox + (d + dmax) / (2 * dmax) * pw
    let ty(h) = oy - h * ph
    for (i, d) in xticks.enumerate() {
      let x = tx(d)
      ln((x, oy), (x, oy + 7), stroke: st(o, 1pt))
      txt(x, oy + 24, str(d), size: 11pt)
    }
    for i in range(6) {
      let y = oy - i / 5 * ph
      ln((ox, y), (ox - 7, y), stroke: st(o, 1pt))
      txt(ox - 12, y, str(i * 0.2), size: 11pt, anchor: "east", angle: 90deg)
    }
    txt(ox + pw / 2, oy + 55, "Distance from sweep (kb)", size: 12pt)
    txt(ox - 58, oy - ph / 2, "Heterozygosity relative to background", size: 11pt, angle: 90deg)
    // 曲线：H = 1 - exp(-|d|/w)
    let drawH(w, col) = {
      let right = ()
      let left = ()
      for i in range(1, 101) {
        let d = dmax * i / 100
        let hh = 1 - calc.exp(-d / w)
        right.push((tx(d), ty(hh)))
      }
      for i in range(100, 0, step: -1) {
        let d = dmax * i / 100
        let hh = 1 - calc.exp(-d / w)
        left.push((tx(-d), ty(hh)))
      }
      curve(((tx(0), ty(0)),) + right, stroke: st(col, 1.2pt))
      curve(left + ((tx(0), ty(0)),), stroke: st(col, 1.2pt))
    }
    drawH(wk, o)
    drawH(wb, bl)
  }
  let pA = panel(95, 345, 400, 285, "A. Heterozygosity: low recombination", 400, 95, 12, (-400, -200, 0, 200, 400))
  let pB = panel(640, 345, 400, 285, "B. Heterozygosity: high recombination", 200, 32, 4, (-200, -100, 0, 100, 200))
  txt(180, 95, "s=0.1%", size: 11pt)
  txt(125, 145, "s=1%", size: 11pt, fill: bl)
  txt(805, 90, "0.1%", size: 11pt)
  txt(760, 142, "s=1%", size: 11pt, fill: bl)
})
