// 图 2.120 —— 核苷酸多态性与交换系数（Coefficient of exchange）的关系
// 原图 764×390
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 764
#let H = 390
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let ox = 90
  let oy = 320
  let pw = 640
  let ph = 270
  ln((ox, oy), (ox + pw, oy), stroke: st(o, 1.2pt))
  ln((ox, oy), (ox, 35), stroke: st(o, 1.2pt))
  let tx(c) = ox + c / 0.11 * pw
  let ty(v) = oy - v / 0.015 * ph
  for (i, lab) in ("0", "0.02", "0.04", "0.06", "0.08", "0.1").enumerate() {
    let x = tx(i * 0.02)
    ln((x, oy), (x, oy + 6), stroke: st(o, 1pt))
    txt(x, oy + 20, lab, size: 9.3pt)
  }
  for (i, lab) in ("0", "0.002", "0.006", "0.010", "0.014").enumerate() {
    let y = ty(if i == 0 { 0 } else { (i * 2) * 0.002 })
    ln((ox, y), (ox - 6, y), stroke: st(o, 1pt))
    txt(ox - 12, y, lab, size: 9.3pt, anchor: "east", angle: 90deg)
  }
  txt(32, oy - ph / 2, "Nucleotide diversity (π)", size: 10.9pt, angle: 90deg)
  txt(ox + pw / 2, oy + 48, "Coefficient of exchange", size: 10.9pt)
  // 回归线
  ln((tx(0.0), ty(0.0011)), (tx(0.11), ty(0.0115)), stroke: st(o, 1pt))
  // 数据点 (x, y, 空心?)
  let pts = (
    (0.0, 0.0, false), (0.001, 0.0, false), (0.002, 0.0001, false), (0.003, 0.0011, false), (0.007, 0.0018, false),
    (0.007, 0.0049, true), (0.014, 0.0040, true), (0.008, 0.0010, false), (0.014, 0.0051, false), (0.023, 0.0068, true),
    (0.022, 0.0038, false), (0.029, 0.0033, true), (0.029, 0.0026, false), (0.034, 0.0013, false), (0.032, 0.0057, false),
    (0.033, 0.0058, true), (0.034, 0.0039, true), (0.037, 0.0020, false), (0.039, 0.0068, true), (0.041, 0.0016, false),
    (0.080, 0.0066, false), (0.092, 0.0102, false),
  )
  for (x, y, hollow) in pts {
    if hollow {
      circle(tx(x), ty(y), 5, fill: white, stroke: st(o, 1.2pt))
    } else {
      circle(tx(x), ty(y), 5, fill: o, stroke: none)
    }
  }
})
