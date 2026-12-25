// 图 18.44：激发态（理论/实验）与基态（理论）的二维渐近碎片动量分布（a、b、c）
// 原图 1370×572 px；色带采用 Viridis 类配色（绿→蓝→紫→红→黄），此处以嵌套色块定性示意。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1370
#let H = 572
#let w-cm = 14.5
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

// 渐变色阶（低→高）：绿、蓝、紫、红、橙、黄
#let vir = (
  rgb("#9ccf6a"), rgb("#5aa86a"), rgb("#3a6ab0"), rgb("#6a3f9a"),
  rgb("#a03040"), rgb("#d65030"), rgb("#f09a20"), rgb("#f7d830"),
)

// 在 (cx,cy) 画一个沿倾斜方向的 2D 高斯亮斑（多层椭圆叠出渐变）
#let gauss2(cx, cy, sx, sy, rot, peak, nlayers: 4) = {
  for i in range(0, nlayers) {
    let t = 1 - i / nlayers
    let rx = sx * t * 2.4
    let ry = sy * t * 2.4
    let idx = calc.min(vir.len() - 1, calc.floor((1 - t) * (vir.len() - 1)))
    // 画旋转椭圆用多边形近似
    let pts = ()
    for k in range(0, 17) {
      let th = 2 * calc.pi * k / 16
      let x = rx * calc.cos(th)
      let y = ry * calc.sin(th)
      let xr = x * calc.cos(rot) - y * calc.sin(rot)
      let yr = x * calc.sin(rot) + y * calc.cos(rot)
      pts.push(P(cx + xr, cy + yr))
    }
    draw.line(..pts, close: true, fill: vir.at(idx), stroke: none)
  }
  // 核心亮点
  if peak {
    let r = calc.min(sx, sy) * 0.28
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f7e25a"), stroke: none)
  }
}

// 散射背景噪声点（浅绿色小点）
#let haze(x0, y0, x1, y1, n, seed, cx, cy, spread) = {
  for k in range(0, n) {
    let a = rv(k * 3 + seed)
    let b = rv(k * 3 + seed + 1)
    let x = x0 + a * (x1 - x0)
    let y = y0 + b * (y1 - y0)
    // 越靠近右侧越稀疏（原图分布特征）
    if rv(k * 3 + seed + 2) > 0.35 * (x - x0) / (x1 - x0) {
      draw.circle(P(x, y), radius: 2.2 * u, fill: rgb("#a6d47a"), stroke: none)
    }
  }
}

// 色标（竖直，8 级）
#let cbar(x, y0, y1) = {
  let nb = 8
  let bh = (y1 - y0) / nb
  for i in range(nb) {
    draw.rect(P(x, y0 + i * bh), P(x + 14, y0 + (i + 1) * bh), fill: vir.at(nb - 1 - i), stroke: none)
  }
  draw.rect(P(x, y0), P(x + 14, y1), stroke: 0.6pt + black)
}

// 面板通用框架（横轴 A，纵轴刻度为给定数组）
#let frame(x0, y0, x1, y1, xticks, yticks, tag) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.9pt + black)
  let X(v, vmin, vmax) = x0 + (v - vmin) / (vmax - vmin) * (x1 - x0)
  let Y(v, vmin, vmax) = y1 - (v - vmin) / (vmax - vmin) * (y1 - y0)
  // 横轴刻度
  let xv0 = xticks.at(0)
  let xv1 = xticks.at(-1)
  for v in xticks.slice(1) {
    let xx = X(v, xv0, xv1)
    draw.line(P(xx, y1), P(xx, y1 + 7), stroke: 0.8pt + black)
    draw.content(P(xx, y1 + 18), text(size: 7.5pt)[#v])
  }
  // 纵轴刻度
  let yv0 = yticks.at(0)
  let yv1 = yticks.at(-1)
  for v in yticks.slice(1) {
    let yy = Y(v, yv0, yv1)
    draw.line(P(x0, yy), P(x0 - 7, yy), stroke: 0.8pt + black)
    draw.content(P(x0 - 20, yy - 5), text(size: 7.5pt)[#v])
  }
  draw.content(P(x1 - 10, y1 + 46), text(size: 11pt)[A])
  draw.content(P(x0 - 14, y0 + 8), text(size: 10pt)[A])
  draw.content(P(x0 + 18, y0 + 22), text(size: 13pt, weight: "bold")[#tag])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  draw.content(P(320, 18), text(size: 10pt)[激发态：理论])
  draw.content(P(700, 18), text(size: 10pt)[激发态：实验])
  draw.content(P(1090, 18), text(size: 10pt)[基态：理论])

  // 三个面板的公共范围
  // (a) x: -90..90, y: -100..150（下方主显示区 0..-100，上方 0..150）
  let a = (196, 42, 452, 508)
  frame(a.at(0), a.at(1), a.at(2), a.at(3), (-90, -80, -40, 0, 40, 80, 90), (-100, -50, 0, 50, 100, 150), "a")
  // 零线
  let ax0 = a.at(0)
  let ax1 = a.at(2)
  let ay0 = a.at(1)
  let ay1 = a.at(3)
  let AX(v) = ax0 + (v + 90) / 180 * (ax1 - ax0)
  let AY(v) = ay1 - (v + 100) / 250 * (ay1 - ay0)
  let zeroY = AY(0)
  draw.line(P(ax0, zeroY), P(ax1, zeroY), stroke: 0.5pt + rgb("#777777"))
  draw.line(P(AX(0), ay0), P(AX(0), ay1), stroke: 0.5pt + rgb("#777777"))
  // 上半区：绿色扇形
  haze(AX(-5), AY(10), AX(75), AY(145), 140, 11, AX(0), AY(0), 50)
  // 下半区：扇形背景
  haze(AX(-85), AY(-95), AX(80), AY(-10), 150, 71, AX(0), AY(0), 60)
  // 上方的竖直窄亮斑（靠 x=0）
  gauss2(AX(2), AY(60), 3.5, 46, 0.06, true)
  // 下方主亮斑（x≈8, y≈-30，向右下倾斜）
  gauss2(AX(8), AY(-30), 16, 26, -0.55, true)
  // 下方次亮斑（靠 x=0, y≈-15）
  gauss2(AX(0), AY(-18), 8, 14, -0.3, false, nlayers: 6)
  cbar(462, ay0, ay1)

  // (b) 实验：x -90..90, y -100..150
  let b = (640, 42, 896, 508)
  frame(b.at(0), b.at(1), b.at(2), b.at(3), (-90, -80, -40, 0, 40, 80, 90), (-100, -50, 0, 50, 100, 150), "b")
  let bx0 = b.at(0)
  let bx1 = b.at(2)
  let by0 = b.at(1)
  let by1 = b.at(3)
  let BX(v) = bx0 + (v + 90) / 180 * (bx1 - bx0)
  let BY(v) = by1 - (v + 100) / 250 * (by1 - by0)
  draw.line(P(bx0, BY(0)), P(bx1, BY(0)), stroke: 0.5pt + rgb("#777777"))
  draw.line(P(BX(0), by0), P(BX(0), by1), stroke: 0.5pt + rgb("#777777"))
  haze(BX(-3), BY(25), BX(72), BY(145), 120, 121, BX(0), BY(0), 50)
  haze(BX(-85), BY(-95), BX(76), BY(-5), 140, 151, BX(0), BY(0), 60)
  // 上方窄条（x≈0..10，竖直）
  gauss2(BX(3), BY(78), 4, 40, 0.08, true, nlayers: 7)
  // 下方斜向两个亮斑
  gauss2(BX(-2), BY(-28), 15, 19, -0.4, true, nlayers: 7)
  gauss2(BX(9), BY(-41), 10, 20, -0.35, true, nlayers: 7)
  cbar(906, by0, by1)

  // (c) 基态理论：x -10..10，y -10..15
  let c = (1086, 42, 1320, 508)
  frame(c.at(0), c.at(1), c.at(2), c.at(3), (-10, -8, -4, 0, 4, 8, 10), (-10, -5, 0, 5, 10, 15), "c")
  let cx0 = c.at(0)
  let cx1 = c.at(2)
  let cy0 = c.at(1)
  let cy1 = c.at(3)
  let CX(v) = cx0 + (v + 10) / 20 * (cx1 - cx0)
  let CY(v) = cy1 - (v + 10) / 25 * (cy1 - cy0)
  draw.line(P(cx0, CY(0)), P(cx1, CY(0)), stroke: 0.5pt + rgb("#777777"))
  draw.line(P(CX(0), cy0), P(CX(0), cy1), stroke: 0.5pt + rgb("#777777"))
  haze(CX(0), CY(0), CX(9), CY(15), 120, 201, CX(0), CY(0), 40)
  haze(CX(-9), CY(-10), CX(9), CY(-0.5), 120, 241, CX(0), CY(0), 40)
  // 上方亮斑（x≈0.5, y≈5）
  gauss2(CX(0.4), CY(5.6), 0.9, 3.1, -0.25, true, nlayers: 4)
  // 下方左亮斑（x≈-2.4, y≈-1.6）
  gauss2(CX(-2.4), CY(-1.7), 1.8, 1.8, 0.0, true, nlayers: 7)
  // 下方右亮斑（x≈1.4, y≈-4.4，竖长）
  gauss2(CX(1.5), CY(-4.4), 1.1, 2.6, 0.1, true, nlayers: 4)
  cbar(1328, cy0, cy1)
})
