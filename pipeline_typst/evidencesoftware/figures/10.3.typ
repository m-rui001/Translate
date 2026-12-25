// =====================================================================
// 图 10.3 —— 分层的总体示例
// 原图：figures/10.3.png（720×644）
// 上方为混合在一起的多个层（红/绿/蓝点）；下方三个圆圈分别展示
// 各层内部的组成，每个层有自己的颜色标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 720
#let H = 644
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, circle, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.circle, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let c1 = rgb("#e60000")
  let c2 = rgb("#00c000")
  let c3 = rgb("#0000e6")
  let cols = (c1, c2, c3)

  // ---------------- 上方混合散点 ----------------
  let seed = 7
  for i in range(220) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let x = 25 + seed / 2147483648 * 670
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let y = 18 + seed / 2147483648 * 315
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let ci = calc.rem(calc.floor(seed / 2147483648 * 300), 3)
    let col = (c1, c2, c3).at(ci)
    circle(x, y, 4.2, fill: col, c: col, w: 0.5)
  }

  // ---------------- 下方三个层的圆 ----------------
  let centers = ((144, 524, "层", c1), (350, 524, "层", c2), (564, 524, "层", c3))
  for (cx, cy, lab, labc) in centers {
    circle(cx, cy, 108, fill: white, c: rgb("#777777"), w: 2.2)
    txt(cx, 358, lab, px: 30, c: labc)
  }

  // 每个圆内的点：左侧以红/绿/蓝混合但以主色为主
  let specs = ((144, 524, c1, 36), (350, 524, c2, 38), (564, 524, c3, 34))
  for (cx, cy, main, n) in specs {
    let s = 3 + cx
    for i in range(n) {
      s = calc.rem(s * 1103515245 + 12345, 2147483648)
      let a = s / 2147483648 * 360
      s = calc.rem(s * 1103515245 + 12345, 2147483648)
      let rr = calc.sqrt(s / 2147483648) * 94
      s = calc.rem(s * 1103515245 + 12345, 2147483648)
      let pick = calc.rem(calc.floor(s / 2147483648 * 400), 10)
      let col = if pick < 6 { main } else { cols.at(calc.rem(pick, 3)) }
      circle(cx + rr * calc.cos(a * 1deg), cy + rr * calc.sin(a * 1deg), 4.0, fill: col, c: col, w: 0.5)
    }
  }
})
