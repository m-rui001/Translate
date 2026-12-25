// ============================================================
// 图 24-1：四种采样模式（规则网格、白噪声、蓝噪声、Halton 序列）
// 849×261 像素，每幅 1024 个黑色小点。点集用确定性序列在代码中生成
// （非自动描摹）：白噪声用 LCG，蓝噪声用抖动分层，Halton 用基数 2/3。
// ============================================================
#set page(width: 849pt, height: 261pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let N = 1024

// Halton 序列第 i 项（基数 base）
#let halton(i, base) = {
  let f = 1.0; let r = 0.0; let k = i
  while k > 0 {
    f = f / base
    r = r + f * calc.rem(k, base)
    k = calc.quo(k, base)
  }
  r
}

#let panel(x0, y0, w, h, kind) = {
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: white, stroke: 1pt + rgb(170, 170, 170))
  let s = 1664525; let c = 1013904223
  let state = 12345
  for i in range(N) {
    let u = 0.0; let v = 0.0
    if kind == "grid" {
      let m = 32
      u = (calc.rem(i, m) + 0.5) / m
      v = (calc.quo(i, m) + 0.5) / m
    } else if kind == "white" {
      state = calc.rem(state * s + c, 2147483647)
      let a = state / 2147483647
      state = calc.rem(state * s + c, 2147483647)
      let b = state / 2147483647
      u = a; v = b
    } else if kind == "blue" {
      // 抖动分层：每格一个随机偏移点，分布更均匀
      let m = 32
      let gx = calc.rem(i, m); let gy = calc.quo(i, m)
      state = calc.rem(state * s + c, 2147483647)
      let a = state / 2147483647
      state = calc.rem(state * s + c, 2147483647)
      let b = state / 2147483647
      u = (gx + a) / m
      v = (gy + b) / m
    } else {
      u = halton(i + 1, 2)
      v = halton(i + 1, 3)
    }
    draw.circle(P(x0 + 1 + u * (w - 2), y0 + 1 + v * (h - 2)), radius: 1.6, fill: black, stroke: none)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 261), fill: white, stroke: none)
  let h = 166; let w = 190; let y = 24
  panel(24, y, w, h, "grid")
  panel(224, y, w, h, "white")
  panel(424, y, w, h, "blue")
  panel(624, y, w, h, "halton")
  draw.line(P(14, 246), P(836, 246), stroke: 4pt + rgb(0, 71, 49))
})
