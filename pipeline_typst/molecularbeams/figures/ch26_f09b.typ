// 图 26.9(b)　H₂O 分子四个价层分子轨道的网格等值面示意（1b₁, 3a₁, 1b₂, 2a₁）
// 原图为黑白经纬网格曲面，左侧有引向能级图的细线。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 410
#let H = 979
#let w-cm = 5.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.2pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#1a1a1a")
  // 通用：经纬网格椭球（cx,cy 为椭圆中心；rx,ry 半轴；tilt 旋转角）
  let lobe(cx, cy, rx, ry, tilt: 0deg) = {
    // 外轮廓
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), stroke: 1.1pt + ink, fill: white)
  }
  // 在椭圆内画经纬线（近似用缩放/裁剪的直线与椭圆弧）
  let mesh(cx, cy, rx, ry, tilt: 0deg) = {
    let t = tilt / 1deg * calc.pi / 180
    let rot(x, y) = (cx + x * calc.cos(t) - y * calc.sin(t), cy + x * calc.sin(t) + y * calc.cos(t))
    // 经线：若干横向椭圆弧（用椭圆画出后半/前半）
    for k in (-3, -2, -1, 0, 1, 2, 3) {
      let f = k / 4
      let ry2 = ry * calc.sqrt(calc.max(0.01, 1 - f * f))
      let cx2 = cx + f * rx * calc.cos(t)
      let cy2 = cy + f * rx * calc.sin(t)
      draw.circle(P(cx2, cy2), radius: (0.20 * rx * u, ry2 * u), stroke: 0.5pt + ink, fill: none)
    }
    // 纬线：一系列小椭圆（旋转方向）
    for k in (-3, -2, -1, 0, 1, 2, 3) {
      let f = k / 4
      let rx2 = rx * calc.sqrt(calc.max(0.01, 1 - f * f))
      let dx = -f * ry * calc.sin(t)
      let dy = f * ry * calc.cos(t)
      draw.circle(P(cx + dx, cy + dy), radius: (rx2 * u, 0.13 * ry * u), stroke: 0.5pt + ink, fill: none)
    }
  }

  // 1) 1b₁：上下两个近球形瓣（上瓣略小）
  lobe(190, 92, 62, 54)
  lobe(188, 152, 54, 48)
  mesh(190, 88, 62, 52)
  mesh(188, 156, 54, 44)
  draw.line(P(140, 130), P(140, 130), stroke: none)
  // 2) 3a₁：上方一瓣 + 下方大扁瓣 + 两个小点（原子核位置）
  lobe(205, 262, 46, 52)
  lobe(192, 330, 96, 52, tilt: -12deg)
  mesh(205, 260, 46, 50)
  mesh(192, 332, 96, 48, tilt: -12deg)
  draw.circle(P(152, 330), radius: 3.6 * u, fill: ink)
  draw.circle(P(260, 372), radius: 3.6 * u, fill: ink)
  // 3) 1b₂：左右两个斜置水滴形瓣
  lobe(150, 495, 62, 48, tilt: -35deg)
  lobe(262, 505, 58, 68, tilt: 25deg)
  mesh(150, 495, 62, 46, tilt: -35deg)
  mesh(262, 505, 58, 66, tilt: 25deg)
  draw.circle(P(152, 512), radius: 3.6 * u, fill: ink)
  draw.circle(P(262, 540), radius: 3.6 * u, fill: ink)
  // 4) 2a₁：单个近球形椭球
  lobe(196, 700, 88, 78, tilt: -15deg)
  mesh(196, 700, 88, 76, tilt: -15deg)
  draw.circle(P(222, 728), radius: 3.6 * u, fill: ink)
  draw.circle(P(160, 688), radius: 3.6 * u, fill: ink)

  // 左侧引线（指向能级图）
  draw.line(P(0, 180), P(100, 145), stroke: 0.8pt + ink)
  draw.line(P(0, 400), P(95, 345), stroke: 0.8pt + ink)
  draw.line(P(0, 540), P(85, 500), stroke: 0.8pt + ink)
  draw.line(P(0, 760), P(105, 700), stroke: 0.8pt + ink)

  // 轨道对称性标签
  let lab(x, y, t) = draw.content(P(x, y), text(size: 6.5pt, style: "italic")[#t])
  lab(335, 122, [1b₁])
  lab(340, 335, [3a₁])
  lab(340, 505, [1b₂])
  lab(340, 705, [2a₁])
  // 面板编号
  draw.content(P(190, 940), text(size: 7.2pt)[b)])
})
