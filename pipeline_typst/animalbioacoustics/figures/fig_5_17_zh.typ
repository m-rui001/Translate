// 图 5.17 企鹅声信号传播与接收示意（三幅照片背景上的波前/距离标注，矢量示意近似）
#set page(width: 13cm, height: 8.83cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 827
#let H = 562
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#1f4fb5")
#let red = rgb("#d02020")
#let green = rgb("#2a8a3a")

// 企鹅剪影（站立，黑白配色）
#let penguin(cx, cy, s: 1.0, flip: false) = {
  // 身体（黑）
  let body = ()
  for i in range(36) {
    let a = i * 10deg
    let rx = 28 * s
    let ry = 52 * s
    body.push(P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry))
  }
  draw.line(..body, close: true, fill: luma(35), stroke: luma(20))
  // 白腹
  let belly = ()
  for i in range(32) {
    let a = i * 11.25deg
    belly.push(P(cx + 4 * s + calc.cos(a) * 15 * s, cy + 10 * s + calc.sin(a) * 34 * s))
  }
  draw.line(..belly, close: true, fill: white, stroke: none)
  // 头白斑
  draw.circle(P(cx - 8 * s, cy - 36 * s), radius: 10 * s * u, fill: white, stroke: none)
  // 喙
  draw.line(..(P(cx + (if flip { 14 } else { -14 }) * s, cy - 40 * s), P(cx + (if flip { 36 } else { -36 }) * s, cy - 34 * s), P(cx + (if flip { 14 } else { -14 }) * s, cy - 30 * s)), close: true, fill: luma(90), stroke: luma(40))
  // 眼
  draw.circle(P(cx - 10 * s, cy - 40 * s), radius: 2.6 * s * u, fill: ink, stroke: none)
  // 脚
  draw.line(P(cx - 12 * s, cy + 50 * s), P(cx - 20 * s, cy + 60 * s), stroke: 3pt + rgb("#d08a2a"))
  draw.line(P(cx + 8 * s, cy + 50 * s), P(cx + 4 * s, cy + 60 * s), stroke: 3pt + rgb("#d08a2a"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三幅并排照片底框（浅灰/浅蓝示意海水与礁石）
  let panels = ((10, 250), (288, 260), (566, 250))
  let fills = (rgb("#dbe6ee"), rgb("#c9dce9"), rgb("#e4e0d4"))
  for (i, (x0, w)) in panels.enumerate() {
    draw.rect(P(x0, 14), P(x0 + w, 520), fill: fills.at(i), stroke: 0.8pt + luma(160))
  }
  // ---- 左图：一只企鹅，前方同心波前 ----
  penguin(120, 360, s: 1.2, flip: true)
  for r in (70, 115, 160) {
    let pts = ()
    for k in range(0, 41) {
      let a = (-55 + k * 2.75) * 1deg
      pts.push(P(155 + calc.cos(a) * r, 310 + calc.sin(a) * r))
    }
    draw.line(..pts, stroke: 2.0pt + blue)
  }
  draw.content(P(215, 150), anchor: "center", text(size: 10pt, fill: ink)[a) 近场])
  // ---- 中图：两只企鹅，传播距离 ----
  penguin(330, 360, s: 1.1, flip: true)
  penguin(500, 420, s: 0.9, flip: false)
  draw.line(P(330, 280), P(500, 340), stroke: (paint: red, thickness: 1.2pt, dash: (5pt, 4pt)))
  draw.content(P(420, 250), anchor: "center", text(size: 10pt, fill: ink)[b) 中距离])
  // ---- 右图：远距离接收 ----
  penguin(640, 350, s: 1.1, flip: true)
  penguin(760, 440, s: 0.8, flip: false)
  draw.line(P(640, 270), P(770, 360), stroke: (paint: green, thickness: 1.2pt, dash: (5pt, 4pt)))
  draw.content(P(715, 200), anchor: "center", text(size: 10pt, fill: ink)[c) 远距离])
  // 底部说明文字
  draw.content(P(410, 548), anchor: "center", text(size: 9pt, fill: ink)[注：原图为企鹅野外照片，此处以矢量剪影示意其相对位置与声传播路径。])
})
