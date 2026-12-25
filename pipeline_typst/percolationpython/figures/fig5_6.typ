// 图 5.6：关联长度 ξ 随占据概率 p 的发散示意图（p_c 附近 ξ 发散）
// 原图 858×577 px；虚线标出有限尺寸 L 与临界点 p_c，红色箭头标出临界区宽度。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 858
#let H = 577
#let w-cm = 12
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

// 坐标原点与轴端点
#let ox = 55
#let oy = 520
#let pc = 515       // 临界点 p_c 的像素 x
#let xl = 478       // 左支渐近线
#let xr = 560       // 右支渐近线
#let yL = 186       // 有限尺寸 L 的水平虚线

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴（带箭头） ----
  draw.line(P(ox, 558), P(ox, 42), stroke: 1.3pt + black)
  draw.line(P(ox - 9, 58), P(ox, 42), stroke: 1.3pt + black)
  draw.line(P(ox + 9, 58), P(ox, 42), stroke: 1.3pt + black)
  draw.line(P(16, oy), P(824, oy), stroke: 1.3pt + black)
  draw.line(P(808, oy - 9), P(824, oy), stroke: 1.3pt + black)
  draw.line(P(808, oy + 9), P(824, oy), stroke: 1.3pt + black)
  // 轴标签
  draw.content(P(20, 32), text(size: 13pt, style: "italic")[ξ])
  draw.content(P(836, 512), text(size: 13pt, style: "italic")[p])
  draw.content(P(30, 178), text(size: 12pt, style: "italic")[L])
  draw.content(P(pc - 10, 540), text(size: 12pt, style: "italic")[p#sub[c]])

  // ---- 有限尺寸 L 的水平虚线 ----
  draw.line(P(10, yL), P(820, yL), stroke: (paint: black, thickness: 1.0pt, dash: (4pt, 3pt)))
  // ---- p_c 的竖直虚线 ----
  draw.line(P(pc, 65), P(pc, 520), stroke: (paint: black, thickness: 1.0pt, dash: (4pt, 3pt)))

  // ---- ξ(p) 左支：随 p 接近 p_c 发散 ----
  let left = ()
  for k in range(0, 61) {
    let t = k / 60
    let x = 140 + t * (xl - 140)
    // 双曲线型发散：x → xl 时 y → 65
    let y = 58 + 450 * calc.pow((xl - x) / (xl - 140), 1.75)
    left.push(P(x, calc.min(y, 508)))
  }
  draw.line(..left, stroke: 1.35pt + black)

  // ---- ξ(p) 右支：从 p_c 右侧发散后迅速衰减 ----
  let right = ()
  for k in range(0, 61) {
    let t = k / 60
    let x = xr + t * (775 - xr)
    let y = 58 + 450 * calc.pow((x - xr) / (775 - xr), 1.6)
    right.push(P(x, calc.min(y, 512)))
  }
  draw.line(..right, stroke: 1.35pt + black)

  // ---- 红色临界区竖线与底部双箭头 ----
  let red = rgb("#d62728")
  draw.line(P(xl, yL), P(xl, oy), stroke: 1.2pt + red)
  draw.line(P(xr, yL), P(xr, oy), stroke: 1.2pt + red)
  draw.line(P(xl - 18, oy - 10), P(pc + 6, oy - 10), stroke: 1.2pt + red)
  draw.line(P(xl - 4, oy - 15), P(xl - 18, oy - 10), stroke: 1.2pt + red)
  draw.line(P(xl - 4, oy - 5), P(xl - 18, oy - 10), stroke: 1.2pt + red)
  draw.line(P(pc - 6, oy - 10), P(xr + 18, oy - 10), stroke: 1.2pt + red)
  draw.line(P(xr + 4, oy - 15), P(xr + 18, oy - 10), stroke: 1.2pt + red)
  draw.line(P(xr + 4, oy - 5), P(xr + 18, oy - 10), stroke: 1.2pt + red)
})
