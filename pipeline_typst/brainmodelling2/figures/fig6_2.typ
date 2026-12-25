// 图 6.2  250 轮训练过程中相对于基线的训练误差与测试误差示意
#set page(width: 10cm, height: 8.45cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let PXW = 508
#let PXH = 429
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt
// 纵向文字旋转（避免被 CeTZ 的 draw.rotate 遮蔽）
#let zrot(body) = rotate(-90deg, reflow: true, body)

#let rnd(i, s) = calc.abs(calc.rem(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453, 1))

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  let x0 = 68
  let x1 = 480
  let y0 = 390
  let y1 = 32
  let sx(e) = x0 + e / 250 * (x1 - x0)
  let sy(v) = y0 - v / 0.02 * (y0 - y1)

  // 坐标轴
  line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.9pt))
  line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 0.9pt))
  for e in (0, 50, 100, 150, 200, 250) {
    let x = sx(e)
    line(P(x, y0), P(x, y0 + 7), stroke: (paint: black, thickness: 0.6pt))
    content(P(x, y0 + 20), text(size: fs(23))[#e])
  }
  for v in (0, 0.005, 0.010, 0.015, 0.020) {
    let y = sy(v)
    line(P(x0 - 6, y), P(x0, y), stroke: (paint: black, thickness: 0.6pt))
    let lab = if v == 0 { "0" } else { str(v) }
    content(P(x0 - 10, y), anchor: "east", text(size: fs(23))[#lab])
  }
  content(P(280, 414), text(size: fs(25))[Epoch])
  content(P(25, 215), zrot(text(size: fs(25))[MSE 与基线对比]))

  // 训练误差（蓝）：由 ~0.019 快速下降至 ~0.002，带噪声
  let train = ()
  for e in range(0, 251) {
    let base = 0.0022 + 0.017 * calc.exp(-e / 38)
    let noise = (rnd(e, 1) - 0.5) * 0.0028 * calc.exp(-e / 120)
    let v = calc.max(0.0008, base + noise)
    train.push(P(sx(e), sy(v)))
  }
  // 测试误差（橙）：维持在 ~0.007–0.014，后期收敛到 ~0.005
  let test = ()
  for e in range(0, 251) {
    let base = 0.0055 + 0.008 * calc.exp(-e / 160)
    let noise = (rnd(e, 11) - 0.5) * 0.007 * (0.4 + 0.6 * calc.exp(-e / 140))
    let spike = if calc.rem(e, 37) == 0 { 0.004 } else { 0 }
    let v = calc.max(0.0035, base + noise + spike)
    test.push(P(sx(e), sy(v)))
  }
  draw.line(..train, stroke: (paint: rgb(45, 110, 190), thickness: 1.1pt))
  draw.line(..test, stroke: (paint: rgb(235, 125, 35), thickness: 1.1pt))

  // 图例
  line(P(90, 62), P(135, 62), stroke: (paint: rgb(45, 110, 190), thickness: 1.4pt))
  content(P(145, 62), anchor: "west", text(size: fs(24))[Train])
  line(P(90, 92), P(135, 92), stroke: (paint: rgb(235, 125, 35), thickness: 1.4pt))
  content(P(145, 92), anchor: "west", text(size: fs(24))[Test])
})
