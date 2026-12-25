// 图 5.1 声信号传播与接收：(a) 公鸡叫声近似球面扩散，各接收点距离 t1-t4 (b) 等方位多接收点
#set page(width: 12cm, height: 10.95cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 695
#let H = 634
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let green = rgb("#2a8a2a")
#let red = rgb("#d02020")
#let blue = rgb("#1f5fbf")

// 公鸡图标（简化矢量剪影）
#let rooster(cx, cy, s: 1.0) = {
  // 身体
  let ell = ()
  for i in range(32) {
    let a = i * 11.25deg
    ell.push(P(cx + calc.cos(a) * 38 * s, cy + calc.sin(a) * 26 * s))
  }
  draw.line(..ell, close: true, fill: rgb("#c94a2a"), stroke: 1.0pt + luma(50))
  // 头
  draw.circle(P(cx + 32 * s, cy - 30 * s), radius: 14 * s * u, fill: rgb("#f0c040"), stroke: 1.0pt + luma(50))
  // 鸡冠
  for i in range(3) {
    draw.circle(P(cx + (26 + i * 7) * s, cy - 45 * s), radius: 5 * s * u, fill: red, stroke: 0.5pt + luma(50))
  }
  // 喙
  draw.line(..(P(cx + 44 * s, cy - 32 * s), P(cx + 58 * s, cy - 28 * s), P(cx + 44 * s, cy - 24 * s)), close: true, fill: rgb("#e0a020"), stroke: 0.6pt + luma(50))
  // 尾羽
  for k in range(4) {
    let a = (-140 + k * 18) * 1deg
    draw.line(P(cx - 30 * s, cy - 4 * s), P(cx - 30 * s + calc.cos(a) * 52 * s, cy - 4 * s + calc.sin(a) * 52 * s), stroke: 2.4pt + rgb("#2a6a2a"))
  }
  // 腿
  draw.line(P(cx - 6 * s, cy + 24 * s), P(cx - 10 * s, cy + 46 * s), stroke: 1.2pt + luma(60))
  draw.line(P(cx + 8 * s, cy + 24 * s), P(cx + 4 * s, cy + 46 * s), stroke: 1.2pt + luma(60))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== (a) =====
  draw.content(P(22, 26), anchor: "west", text(size: 12pt, fill: ink)[a)])
  // 绿色同心圆（球面波前）
  let cx = 190
  let cy = 330
  for r in (85, 168, 250, 330) {
    draw.circle(P(cx, cy), radius: r * u, stroke: 1.5pt + green, fill: none)
  }
  rooster(cx, cy + 20, s: 0.9)
  // 射线：标注 t1..t4 的四个接收方向
  let dirs = ((-90, 85, "t1"), (-45, 118, "t2"), (20, 168, "t3"), (45, 220, "t4"))
  for (ang, r, lab) in dirs {
    let a = ang * 1deg
    let x = cx + calc.cos(a) * r
    let y = cy + calc.sin(a) * r
    draw.line(P(cx, cy), P(x, y), stroke: 0.9pt + blue)
    draw.circle(P(x, y), radius: 9 * u, fill: blue, stroke: 0.7pt + luma(30))
    draw.content(P(x + 14, y - 10), anchor: "west", text(size: 10pt, fill: ink)[#lab])
  }
  // 时间刻度 t1..t4 放置（原图沿一条斜线）
  draw.content(P(556, 214), anchor: "west", text(size: 11pt, fill: ink)[t#sub[1]])
  draw.content(P(560, 294), anchor: "west", text(size: 11pt, fill: ink)[t#sub[2]])
  draw.content(P(556, 404), anchor: "west", text(size: 11pt, fill: ink)[t#sub[3]])
  draw.content(P(504, 464), anchor: "west", text(size: 11pt, fill: ink)[t#sub[4]])

  // ===== (b) =====
  draw.content(P(370, 26), anchor: "west", text(size: 12pt, fill: ink)[b)])
  // 中心红色母点与两个小圆
  let bx = 510
  let by = 330
  draw.circle(P(bx, by), radius: 26 * u, fill: white, stroke: 1.5pt + red)
  draw.circle(P(bx, by), radius: 12 * u, fill: red, stroke: 0.8pt + red)
  // 外围小圆与橙色星号（12 个方位）
  for i in range(12) {
    let a = i * 30deg
    let r = 155
    let x = bx + calc.cos(a) * r
    let y = by + calc.sin(a) * r
    draw.circle(P(x, y), radius: 20 * u, fill: white, stroke: 1.2pt + blue)
    // 橙色星号
    for k in range(4) {
      let aa = k * 45deg
      draw.line(P(x - calc.cos(aa) * 9, y - calc.sin(aa) * 9), P(x + calc.cos(aa) * 9, y + calc.sin(aa) * 9), stroke: 1.4pt + rgb("#e08a1a"))
    }
  }
  // 连线（红圆到右侧接收点）
  for i in range(12) {
    let a = i * 30deg
    draw.line(P(bx + calc.cos(a) * 28, by + calc.sin(a) * 28), P(bx + calc.cos(a) * 133, by + calc.sin(a) * 133), stroke: 0.4pt + luma(160))
  }
})
