// 图 5.4：不同占据概率 / 系统尺寸下团簇的示意图（三个并排面板）
// 原图 1408×470 px；每幅面板包含灰色背景团簇、红色主团簇、黑色圆（观测窗口）及底部/右侧的细线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1408
#let H = 470
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)

#let gray = rgb("#c4c4c4")
#let red = rgb("#e0423a")

// 确定性伪随机数
#let rv(k) = {
  // 整数混洗：平方-乘法取模，伪随机且避免浮点运算
  let x = calc.rem(k * 123457 + 7919, 2147483648)
  for r in range(0, 3) {
    x = calc.rem(x * x + 12345, 2147483648)
    x = calc.rem(x * 1103515245 + 12345, 2147483648)
  }
  x / 2147483648
}

// 三个面板的像素范围 (x0, x1)，垂直范围 12…455
#let panels = ((13, 457), (481, 925), (950, 1394))
// 每个面板的：圆心 (cx, cy)、半径 r、红色团簇中心与尺度、竖线 x、横线 y
#let specs = (
  (139, 155, 44, 145, 150, 34, 420, 404),
  (610, 280, 60, 620, 285, 58, 875, 382),
  (1112, 165, 105, 1090, 172, 120, 1315, 346),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (pi, (x0, x1)) in panels.enumerate() {
    let (cx, cy, rad, rcx, rcy, rsc, vx, hy) = specs.at(pi)
    // 面板裁剪区域（用于把随机键限制在面板内）
    let inside(x, y) = x > x0 + 2 and x < x1 - 2 and y > 14 and y < 454
    let f(x, y) = P(x, y)

    // ---- 灰色背景团簇（多株短随机行走） ----
    let seed = 2000 + pi * 100000
    for w in range(0, 70) {
      seed += 1
      let gx = x0 + 4 + calc.floor(rv(seed) * (x1 - x0 - 8))
      seed += 1
      let gy = 16 + calc.floor(rv(seed) * 436)
      for t in range(0, 30) {
        seed += 1
        let d = calc.floor(rv(seed) * 4)
        let sxx = if d == 0 { 3.6 } else if d == 1 { -3.6 } else { 0 }
        let syy = if d == 2 { 3.6 } else if d == 3 { -3.6 } else { 0 }
        let nx2 = gx + sxx
        let ny2 = gy + syy
        if inside(gx, gy) and inside(nx2, ny2) {
          draw.line(f(gx, gy), f(nx2, ny2), stroke: 1.5pt + gray)
        }
        gx = nx2
        gy = ny2
        if not inside(gx, gy) {
          seed += 1
          gx = x0 + 4 + calc.floor(rv(seed) * (x1 - x0 - 8))
          seed += 1
          gy = 16 + calc.floor(rv(seed) * 436)
        }
      }
    }

    // ---- 红色主团簇：从中心出发、限制在圆附近的随机行走 ----
    seed = 7000 + pi * 100000
    for w in range(0, 7) {
      seed += 1
      let gx = rcx + (rv(seed) - 0.5) * 2 * rsc * 0.6
      seed += 1
      let gy = rcy + (rv(seed) - 0.5) * 2 * rsc * 0.6
      for t in range(0, 110) {
        seed += 1
        let d = calc.floor(rv(seed) * 4)
        let sxx = if d == 0 { 3.3 } else if d == 1 { -3.3 } else { 0 }
        let syy = if d == 2 { 3.3 } else if d == 3 { -3.3 } else { 0 }
        // 把团簇拉回中心区域，避免跑出面板
        let nxx = gx + sxx
        let nyy = gy + syy
        if calc.abs(nxx - rcx) < rsc * 1.25 and calc.abs(nyy - rcy) < rsc * 0.95 and inside(nxx, nyy) {
          draw.line(f(gx, gy), f(nxx, nyy), stroke: 1.6pt + red)
          gx = nxx
          gy = nyy
        }
      }
    }

    // ---- 观测窗口（黑色圆） ----
    draw.circle(P(cx, cy), radius: rad * u, stroke: 1.1pt + black)
    // ---- 面板内的细线（原图子图的轴线残留） ----
    let bot = if pi == 0 { 432 } else if pi == 1 { 430 } else { 428 }
    draw.line(P(x0 + 2, bot), P(x1 - 2, bot), stroke: 0.8pt + black)
    draw.line(P(vx, 14), P(vx, bot), stroke: 0.8pt + black)
    draw.line(P(x0 + 2, hy + 20), P(x1 - 2, hy + 20), stroke: 0.8pt + black)
  }
})
