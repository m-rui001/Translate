// 图 18.43：两幅分子解离/俄歇电子角分布图（A、B）：黑色圆点为测量数据
// 原图 1074×542 px；每幅面板以中心十字为原点，右上角为分子取向图标；B 图含绿色 Auger 箭头。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1074
#let H = 542
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let green = rgb("#2f9e57")
#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

// 分子图标：两个黑球 + 水平连线
#let mol(cx, cy, r: 21) = {
  draw.line(P(cx - 32, cy), P(cx + 32, cy), stroke: 4.5pt + black)
  draw.circle(P(cx - 32, cy), radius: r * u, fill: rgb("#222222"), stroke: none)
  draw.circle(P(cx + 32, cy), radius: r * u, fill: rgb("#222222"), stroke: none)
}

// 椭圆瓣上的数据点（按参数方程取点，并加小抖动）
#let lobe(cx, cy, rx, ry, rot, t0, t1, n, seed) = {
  for k in range(0, n) {
    let t = (t0 + (t1 - t0) * k / (n - 1)) * 1deg
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    let xr = x * calc.cos(rot) - y * calc.sin(rot)
    let yr = x * calc.sin(rot) + y * calc.cos(rot)
    let jx = (rv(seed + k * 2) - 0.5) * 9
    let jy = (rv(seed + k * 2 + 1) - 0.5) * 9
    draw.circle(P(cx + xr + jx, cy + yr + jy), radius: 8 * u, fill: rgb("#1e1e1e"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 面板 A ============
  // 边框与中心十字
  draw.rect(P(14, 12), P(537, 528), stroke: 1.3pt + black)
  draw.line(P(14, 279), P(537, 279), stroke: 1.8pt + black)
  draw.line(P(270, 12), P(270, 528), stroke: 1.8pt + black)
  // 右瓣（长椭圆，略向下倾斜）
  lobe(330, 290, 128, 45, 2deg, -65, 65, 18, 11)
  // 左瓣
  lobe(168, 272, 100, 52, 0deg, -72, 72, 16, 51)
  // 上瓣
  lobe(332, 178, 46, 86, 25deg, -80, 80, 15, 91)
  // 下瓣
  lobe(246, 378, 60, 92, -18deg, -78, 78, 16, 131)
  // 中心小点
  draw.circle(P(270, 279), radius: 10 * u, fill: rgb("#1e1e1e"), stroke: none)
  // 分子图标
  mol(442, 48)
  draw.content(P(42, 480), text(size: 22pt, weight: "bold")[A])

  // ============ 面板 B ============
  draw.rect(P(537, 12), P(1060, 528), stroke: 1.3pt + black)
  draw.line(P(537, 279), P(1060, 279), stroke: 1.8pt + black)
  draw.line(P(848, 12), P(848, 528), stroke: 1.8pt + black)
  // 沿 x 轴的扁长瓣（细长、带锯齿抖动）
  lobe(782, 266, 150, 28, -4deg, -75, 75, 22, 211)
  // 下方短瓣
  lobe(828, 330, 42, 62, 35deg, -70, 70, 14, 251)
  // 右侧竖直短瓣
  lobe(886, 300, 22, 44, 0deg, -80, 80, 10, 291)
  draw.circle(P(848, 279), radius: 9 * u, fill: rgb("#1e1e1e"), stroke: none)
  // 分子图标
  mol(974, 50)
  // Auger 标注 + 绿点 + 绿箭头
  draw.content(P(660, 58), text(size: 19pt, fill: green)[俄歇])
  draw.circle(P(838, 86), radius: 14 * u, fill: green, stroke: none)
  draw.line(P(806, 266), P(834, 106), stroke: 4.5pt + green)
  draw.line(P(820, 130), P(834, 106), stroke: 4.5pt + green)
  draw.line(P(848, 126), P(834, 106), stroke: 4.5pt + green)
  draw.content(P(552, 480), text(size: 22pt, weight: "bold")[B])
})
