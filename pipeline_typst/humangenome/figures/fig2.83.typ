// 图 2.83 —— 单代选择+漂移后下一代等位基因频率分布（红色直方图）+ 正文
// 原图 960×438
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 960
#let H = 438
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  // 直方图轴
  let ox = 300
  let oy = 120
  let pw = 420
  ln((ox, oy), (ox + pw, oy), stroke: st(o, 0.8pt))
  for (i, lab) in ("0.50", "0.52", "0.54", "0.56", "0.58", "0.60").enumerate() {
    let x = ox + i / 5 * pw
    ln((x, oy), (x, oy - 6), stroke: st(o, 0.8pt))
    txt(x, oy + 22, lab, size: 6.3pt)
  }
  txt(ox + pw / 2, oy + 42, "Allele frequency in the next generation", size: 6.3pt)
  // 红色柱（近似正态，均值 0.552，sd 0.0055）
  let mu = 0.552
  for i in range(-12, 13) {
    let x0 = mu + i * 0.0025
    let hgt = 108 * calc.exp(-calc.pow((x0 - mu) / 0.0062, 2) / 2)
    if hgt > 2 {
      let px = ox + (x0 - 0.49) / 0.12 * pw
      rect(px, oy - hgt, px + 0.0022 / 0.12 * pw, oy, fill: rgb("#f01010"), stroke: none)
    }
  }
  // 初始频率 p=0.55 黑线
  let px = ox + (0.55 - 0.49) / 0.12 * pw
  ln((px, oy), (px, 22), stroke: st(o, 1.4pt))
  // 正文
  let lines = (
    "As you can see, the overall distribution of outcomes (in red) is shifted to-",
    "ward higher frequencies than the initial frequency p. However, due to",
    "the random sampling process, there is variation in the resulting allele fre-",
    "quency, and even a chance that the frequency actually decreases, despite",
    "the upward selection pressure.",
  )
  for (i, t) in lines.enumerate() {
    txt(0, 205 + i * 46, t, size: 10.9pt, anchor: "west")
  }
})
