// 图 6.1：椭圆的单位法向量场（左）与沿椭圆行进时法向量场的变化（右）。
// 右图中黄色切向量的长度表示椭圆在各点处的曲率（顶点处最大）。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (987, 300) 同比例
#let W = 14.0
#let H = 14.0 * 300 / 987
#let u = W / 987
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let green = rgb("#049739")
#let yellow = rgb("#ffdd00")

// 椭圆几何（像素）：左右两图相同
#let a = 162.0
#let b = 80.5
#let cL = (238.0, 156.5)
#let cR = (736.0, 158.5)

// 画箭头：从 base 指向 tip（像素坐标），带实心三角箭头
#let arrow(base, tip, head-len: 22.0, head-wid: 15.0, shaft: 4.0) = {
  let dx = tip.at(0) - base.at(0)
  let dy = tip.at(1) - base.at(1)
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  // 箭杆终点在箭头底部
  let bx = tip.at(0) - ux * head-len
  let by = tip.at(1) - uy * head-len
  draw.line(P(base.at(0), base.at(1)), P(bx, by), stroke: (paint: yellow, thickness: shaft * 1pt))
  // 箭头三角形
  let px = -uy * head-wid / 2
  let py = ux * head-wid / 2
  draw.line(
    P(tip.at(0), tip.at(1)),
    P(bx + px, by + py),
    P(bx - px, by - py),
    close: true, fill: yellow, stroke: none,
  )
}

// 画椭圆
#let ell(c) = {
  let pts = ()
  for i in range(121) {
    let t = 2 * calc.pi * i / 120
    pts.push(P(c.at(0) + a * calc.cos(t), c.at(1) + b * calc.sin(t)))
  }
  draw.line(..pts, stroke: (paint: green, thickness: 2.0pt))
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(987, 300), fill: white, stroke: none)

  // ---- 左：单位法向量场（24 个等参数点，向外） ----
  ell(cL)
  for i in range(24) {
    let t = 2 * calc.pi * i / 24
    let x = cL.at(0) + a * calc.cos(t)
    let y = cL.at(1) + b * calc.sin(t)
    // 外法向：屏幕坐标中 (b cos t, a sin t) 方向
    let nx = b * calc.cos(t)
    let ny = a * calc.sin(t)
    let L = calc.sqrt(nx * nx + ny * ny)
    let len = 58.0
    let tip = (x + nx / L * len, y + ny / L * len)
    arrow((x, y), tip, head-len: 24.0, head-wid: 16.0, shaft: 4.5)
  }

  // ---- 右：切向量（长度正比于曲率） ----
  ell(cR)
  let kmin = b / (a * a)
  let kmax = a / (b * b)
  for i in range(36) {
    let t = 2 * calc.pi * i / 36
    let x = cR.at(0) + a * calc.cos(t)
    let y = cR.at(1) + b * calc.sin(t)
    // 曲率 k = ab / (a^2 sin^2 t + b^2 cos^2 t)^(3/2)
    let q = a * a * calc.pow(calc.sin(t), 2) + b * b * calc.pow(calc.cos(t), 2)
    let k = a * b / calc.pow(q, 1.5)
    let ratio = (k - kmin) / (kmax - kmin)
    let len = 8.0 + 54.0 * calc.pow(calc.max(ratio, 0.0), 0.8)
    // 方向：图像中为切向（y 分量取反，与原图一致）
    let tx = -a * calc.sin(t)
    let ty = -b * calc.cos(t)
    let L = calc.sqrt(tx * tx + ty * ty)
    let tip = (x + tx / L * len, y + ty / L * len)
    arrow((x, y), tip, head-len: 13.0, head-wid: 9.0, shaft: 3.5)
  }
})
