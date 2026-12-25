// =====================================================================
// 插图 wahba2d —— Wahba 问题二维可视化（a/b/c 轴、稠密虚线格网、红色圆柱
//   与绿色“头”形物体）
// 原图：figures/wahba2d.png（1318×973 px）
// 语义：三维坐标投影：红轴 a、绿轴 b（斜交）与蓝色竖轴 c（刻度 1–5）；
//   黑色虚线沿两斜轴构成菱形格网；中央为半透明红色圆柱体（顶部/底部
//   椭圆 + 侧壁），右上为绿色头部网格模型；标注 “Object at”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1318
#let H = 973
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let red = rgb("#d8382a")
#let green = rgb("#2f9a3a")
#let blue = rgb("#2a5ad8")
#let ink = rgb("#222222")
#let dash = (paint: rgb("#555555"), thickness: 0.9pt, dash: (5pt, 4pt))

#let ln(a, b, s: (paint: ink, thickness: 1.2pt), mark: none) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s, mark: mark)
#let txt(x, y, body, size: 9pt, fill: ink, angle: 0deg, anchor: "center", weight: "regular") = {
  let c = text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
// 椭圆多边形
#let ell(cx, cy, rx, ry, fill: none, stroke: none, t: 1.4pt) = {
  let pts = ()
  for k in range(48) {
    let a = k * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: t) })
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 菱形虚线格网（两组平行线，沿斜轴方向） ----------
  // 方向 1：沿红轴方向（左下→右上），平行线簇；端点裁剪在页面范围内
  for i in range(-11, 18) {
    let x0 = 60 + i * 66
    // 直线 y = 900 - (x - x0) * (585 / 640)
    let xa = calc.max(0, x0)
    let xb = calc.min(W, x0 + 640)
    if xb > xa {
      let ya = 900 - (xa - x0) * (585 / 640)
      let yb = 900 - (xb - x0) * (585 / 640)
      ln((xa, ya), (xb, yb), s: dash)
    }
  }
  // 方向 2：沿绿轴方向（左上→右下），平行线簇；端点裁剪在页面范围内
  for i in range(-11, 18) {
    let x0 = 10 + i * 66
    // 直线 y = 200 + (x - x0) * (600 / 640)
    let xa = calc.max(0, x0)
    let xb = calc.min(W, x0 + 640)
    if xb > xa {
      let ya = 200 + (xa - x0) * (600 / 640)
      let yb = 200 + (xb - x0) * (600 / 640)
      let ya2 = calc.max(0, ya)
      let yb2 = calc.min(H, yb)
      // 若 y 被截断则反算对应 x（本图斜率下 y 均在 200–800 内）
      ln((xa, ya2), (xb, yb2), s: dash)
    }
  }

  // ---------- 红色半透明圆柱 ----------
  let cylx = 580
  let topy = 175
  let boty = 835
  let rx = 142
  let ry = 42
  // 侧壁半透明填充
  draw.line(P(cylx - rx, topy), P(cylx - rx, boty), P(cylx + rx, boty), P(cylx + rx, topy), close: true, fill: red.transparentize(72%), stroke: none)
  // 侧边轮廓线
  ln((cylx - rx, topy), (cylx - rx, boty), s: (paint: red, thickness: 1.6pt))
  ln((cylx + rx, topy), (cylx + rx, boty), s: (paint: red, thickness: 1.6pt))
  // 顶/底椭圆
  ell(cylx, topy, rx, ry, fill: red.transparentize(52%), stroke: red, t: 1.6pt)
  ell(cylx, boty, rx, ry, fill: red.transparentize(58%), stroke: red, t: 1.6pt)

  // ---------- 红色斜轴 a（左下→右上） ----------
  ln((140, 205), (990, 845), s: (paint: red, thickness: 2.2pt), mark: (end: "stealth", scale: 0.8, fill: red))
  txt(1010, 862, [a], size: 13pt, fill: red, weight: "bold")
  // 刻度（沿红轴：左上 −4 → 右下 +4）
  let a-ticks = ((180, 235, "-4"), (270, 302, "-3"), (360, 370, "-2"), (450, 437, "-1"), (545, 507, "0"), (635, 575, "1"), (725, 643, "2"), (815, 710, "3"), (905, 778, "4"))
  for (tx, ty, lab) in a-ticks {
    ln((tx - 8, ty - 6), (tx + 8, ty + 6), s: (paint: red, thickness: 1.4pt))
    txt(tx - 6, ty + 18, lab, size: 8pt, fill: red)
  }

  // ---------- 绿色斜轴 b（左上→右下） ----------
  ln((150, 845), (980, 215), s: (paint: green, thickness: 2.2pt), mark: (end: "stealth", scale: 0.8, fill: green))
  txt(1000, 200, [b], size: 13pt, fill: green, weight: "bold")
  let b-ticks = ((190, 818, "-4"), (285, 750, "-3"), (380, 683, "-2"), (475, 615, "-1"), (570, 548, "0"), (665, 480, "1"), (760, 412, "2"), (855, 345, "3"), (950, 277, "4"))
  for (tx, ty, lab) in b-ticks {
    ln((tx - 8, ty + 6), (tx + 8, ty - 6), s: (paint: green, thickness: 1.4pt))
    txt(tx + 16, ty, lab, size: 8pt, fill: green)
  }

  // ---------- 蓝色竖轴 c（向上，刻度 1–5） ----------
  ln((560, 760), (560, 150), s: (paint: blue, thickness: 2.2pt), mark: (end: "stealth", scale: 0.8, fill: blue))
  txt(560, 130, [c], size: 13pt, fill: blue, weight: "bold")
  for i in range(5) {
    let yy = 700 - i * 108
    ln((548, yy), (572, yy), s: (paint: blue, thickness: 1.6pt))
    txt(586, yy, str(i + 1), size: 9pt, fill: blue, anchor: "west")
  }

  // ---------- 右上：绿色“头”形网格模型 ----------
  // 头部主体（圆润块，位于圆柱顶部右侧并与之重叠）
  draw.line(P(720, 135), P(850, 120), P(930, 180), P(915, 275), P(820, 325), P(700, 300), P(660, 225), P(680, 160), close: true, fill: green, stroke: (paint: rgb("#1e6e28"), thickness: 1.6pt))
  // 高光与分面
  draw.line(P(715, 165), P(810, 148), P(880, 185), P(870, 230), P(755, 238), P(700, 205), close: true, fill: rgb("#5dbb66"), stroke: none)
  // 网格分面线
  for k in range(4) {
    let yy = 165 + k * 30
    draw.catmull(P(680 + k * 6, yy), P(775, yy - 8 + k * 4), P(880 - k * 6, yy + 6), stroke: (paint: rgb("#1e6e28"), thickness: 1.2pt))
  }
  for k in range(5) {
    let xx = 700 + k * 40
    draw.catmull(P(xx, 145 + k * 6), P(xx + 25, 225), P(xx - 5, 310 - k * 6), stroke: (paint: rgb("#1e6e28"), thickness: 1.2pt))
  }
  // 顶部脊
  draw.catmull(P(760, 132), P(820, 125), P(880, 142), stroke: (paint: rgb("#1e6e28"), thickness: 2pt))

  // ---------- 文字 “Object at” ----------
  txt(640, 575, [物体位于], size: 12pt, fill: ink, anchor: "west")
})
