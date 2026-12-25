// 图 3.95 —— 青藏高原人群（Tibetans）与汉族（Han Chinese）的变异存在/缺失矩阵（黑=有变异，浅=缺失）
// 原图 930×1149
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 930
#let H = 1149
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bg = rgb("#f2f5f0")
  let pink = rgb("#e8b8c8")
  let yel = rgb("#f0c030")
  let grn = rgb("#5aa84a")
  // 顶部标签条
  rect(5, 5, 45, 14, fill: grn, stroke: none)
  rect(5, 20, 925, 40, fill: bg, stroke: none)
  // 上方箭头：蓝(5个) + 红(余)
  let xs = ()
  for i in range(45) { xs.push(72 + i * 19.2) }
  for (i, x) in xs.enumerate() {
    let col = if i < 5 { rgb("#4a9ad8") } else { rgb("#e03a2a") }
    let y0 = 12 + (if i < 5 { 0 } else { 0 })
    if i < 5 { ln((x, 2), (x, 20), stroke: st(col, 2pt)); arr((x, 0), (x, 18), col: col, t: 2pt, scale: 0.5) }
    else if calc.rem(i, 3) != 2 { arr((x, 0), (x, 18), col: col, t: 2pt, scale: 0.5) }
  }
  // 星号行
  for (i, ch) in ("***** ** * * * * ** * ** * ** * ** * * * * * * * * ** * ** *** ** * *".split("")).enumerate() {
    if ch != " " { txt(72 + i * 9.5, 32, ch, size: 6pt) }
  }
  // 矩阵
  let ytop = 52
  let rows = 120
  let rh = (1060 - ytop) / rows
  let x0 = 62
  let x1 = 925
  let cw = (x1 - x0) / 48
  // 基础：几乎全黑，稀疏白块对应结构变异/缺失模式
  for r in range(rows) {
    let y = ytop + r * rh
    // 背景
    rect(x0, y, x1, y + rh, fill: bg, stroke: none)
    let group = if r < 60 { 0 } else { 1 }
    // 几条细竖列
    for c in range(48) {
      let x = x0 + c * cw
      // 固定的近似模式：列密度与跨行模式
      let dens = (0.82, 0.90, 0.25, 0.95, 0.15, 0.92, 0.88, 0.30, 0.20, 0.94, 0.88, 0.9, 0.25, 0.95, 0.9, 0.9, 0.9, 0.25, 0.95, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9).at(calc.rem(c, 48))
      let v = calc.rem(r * 37 + c * 91 + group * 17, 101) / 101.0
      let black = v < dens
      // 边界带更多白色缺口
      if r == 59 or r == 60 or r == 118 { black = calc.rem(c * 3 + r, 5) != 0 }
      if black { rect(x, y, x + cw + 0.3, y + rh + 0.3, fill: o, stroke: none) }
    }
  }
  // 左侧色带与标签
  rect(5, 52, 45, 560, fill: pink, stroke: none)
  txt(25, 330, "Tibetans", size: 10pt, angle: 90deg)
  rect(5, 612, 45, 1130, fill: yel, stroke: none)
  txt(25, 900, "Han Chinese", size: 10pt, angle: 90deg)
  rect(5, 52, 45, 560, fill: pink, stroke: none)
})
