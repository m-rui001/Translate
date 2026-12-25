// =====================================================================
// 图 5.18 —— Chogha Golan 遗址的磨制石器
// 原图：figures/fig_5.18.jpg（1037×757）
// 说明：无文字标注的器物图版：磨盘、磨棒、石杵、石球、石砧等约 20 件，
//       每件附正视 / 侧视或剖面轮廓。用点刻（stipple）表示岩石质感，
//       手绘椭圆与不规则轮廓近似原图布局。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1037
#let H = 757
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let stone = rgb("#f3f2ed")
#let frac(x) = x - calc.floor(x)

// 不规则石器轮廓（椭圆加扰动）
#let stone-path(cx, cy, rx, ry, seed: 1, n: 36) = {
  let pts = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let k = 0.95 + 0.035 * calc.sin(0.75 * i + seed * 1.7) + 0.025 * calc.cos(1.35 * i + seed)
    pts.push(P(cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
  }
  pts
}

// 点刻质感（在椭圆内散点）
#let stipple(cx, cy, rx, ry, seed: 1, count: 120, radius: 0.9) = {
  for j in range(count) {
    let h1 = frac(calc.sin(j * 12.9898 + seed * 78.233) * 43758.5453)
    let h2 = frac(calc.sin(j * 4.1414 + seed * 13.7) * 23421.631)
    let a = 2 * calc.pi * h1
    let rr = calc.sqrt(h2)
    let x = cx + rx * rr * calc.cos(a) * 0.92
    let y = cy + ry * rr * calc.sin(a) * 0.92
    draw.circle(P(x, y), radius: radius * u, fill: ink, stroke: none)
  }
}

// 一件石器：正视（填充 + 点刻）+ 下方/旁侧剖面
#let piece(cx, cy, rx, ry, seed: 1, section: "下方", dots: 90, inner: false) = {
  // 正视
  draw.line(..stone-path(cx, cy, rx, ry, seed: seed), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(cx, cy, rx, ry, seed: seed, count: dots)
  // 中央凹窝 / 穿孔
  if inner {
    let r = calc.min(rx, ry) * 0.34
    draw.line(..stone-path(cx, cy, r, r * 0.92, seed: seed + 3), close: true, fill: rgb("#e2e0d8"), stroke: (paint: ink, thickness: 0.5pt))
    stipple(cx, cy, r * 0.9, r * 0.85, seed: seed + 5, count: int(dots * 0.3), radius: 1.1)
  }
  // 剖面
  if section == "下方" {
    draw.line(..stone-path(cx, cy + ry * 1.55, rx * 0.62, ry * 0.42, seed: seed + 7), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
    // 凹槽线
    draw.line(
      P(cx - rx * 0.42, cy + ry * 1.30),
      P(cx - rx * 0.10, cy + ry * 1.42),
      P(cx + rx * 0.10, cy + ry * 1.42),
      P(cx + rx * 0.42, cy + ry * 1.30),
      stroke: (paint: ink, thickness: 0.4pt),
    )
  } else if section == "右" {
    draw.line(..stone-path(cx + rx * 1.5, cy, rx * 0.42, ry * 0.72, seed: seed + 7), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第 1 行 =================
  // 1 大磨盘（左上）
  piece(70, 100, 55, 82, seed: 1, dots: 40)
  // 2 带凹窝的磨盘
  piece(185, 95, 50, 55, seed: 3, section: "none", dots: 200, inner: true)
  // 3 小凹窝石器 + 剖面
  piece(300, 65, 44, 34, seed: 5, section: "none", dots: 150, inner: true)
  draw.line(..stone-path(300, 150, 46, 44, seed: 6), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(280, 126), P(288, 142), P(300, 146), P(312, 142), P(320, 126), stroke: (paint: ink, thickness: 0.4pt))
  // 4 小凹窝石器 + 剖面（右）
  piece(440, 62, 46, 32, seed: 7, section: "none", dots: 150, inner: true)
  draw.line(..stone-path(440, 150, 48, 40, seed: 8), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 5 长方磨石（中）
  piece(555, 70, 26, 56, seed: 9, dots: 180)
  piece(555, 150, 26, 22, seed: 10, section: "none", dots: 60)
  // 6 椭圆柱状磨棒
  piece(640, 74, 16, 54, seed: 11, dots: 120)
  draw.line(..stone-path(640, 150, 22, 18, seed: 12), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 7 长条磨棒
  piece(725, 76, 24, 58, seed: 13, dots: 170)
  draw.line(..stone-path(790, 78, 28, 18, seed: 14), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 8 圆形石球 + 椭圆球
  piece(880, 60, 28, 28, seed: 15, section: "none", dots: 100, inner: true)
  piece(900, 145, 30, 40, seed: 16, section: "none", dots: 180)
  piece(960, 120, 28, 42, seed: 17, section: "none", dots: 40)
  // 剖面小球
  draw.line(..stone-path(880, 112, 24, 16, seed: 18), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))

  // ================= 第 2 行 =================
  // 9 方座穿孔石器
  piece(52, 300, 40, 42, seed: 21, section: "none", dots: 150, inner: true)
  draw.line(..stone-path(52, 385, 42, 40, seed: 22), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 10 穿孔石环
  piece(160, 285, 34, 38, seed: 23, section: "none", dots: 150, inner: true)
  draw.line(..stone-path(160, 368, 42, 38, seed: 24), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 11 新月形石片 + 侧面
  draw.line(P(245, 265), P(262, 245), P(288, 248), P(300, 280), P(292, 310), P(272, 292), P(258, 300), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(274, 280, 22, 26, seed: 25, count: 60)
  draw.line(P(322, 255), P(352, 240), P(380, 246), P(386, 286), P(360, 310), P(328, 305), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(355, 278, 26, 26, seed: 26, count: 80)
  draw.line(..stone-path(410, 280, 26, 30, seed: 27), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(410, 280, 22, 26, seed: 27, count: 50)
  draw.line(..stone-path(345, 365, 40, 22, seed: 28), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 12–17 五根石杵 / 磨棒（右半）
  for (i, cx) in (530, 620, 715, 800, 885, 965).enumerate() {
    let ry = 62 + 3 * calc.sin(i * 1.7)
    piece(cx, 300, 20 + 4 * calc.sin(i * 2.1), ry, seed: 30 + i * 3, section: "none", dots: 140)
    draw.line(..stone-path(cx, 388, 24, 16, seed: 31 + i * 3), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  }

  // ================= 第 3 行 =================
  // 18 环形石器
  piece(58, 520, 40, 42, seed: 41, section: "none", dots: 180, inner: true)
  draw.line(..stone-path(58, 600, 40, 20, seed: 42), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 19 半月形石片 + 剖面
  draw.line(P(150, 520), P(170, 490), P(204, 482), P(218, 506), P(210, 540), P(180, 550), P(156, 546), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(186, 518, 26, 24, seed: 43, count: 70)
  draw.line(..stone-path(160, 570, 20, 12, seed: 44), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  draw.line(..stone-path(280, 520, 44, 20, seed: 45), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(..stone-path(370, 520, 34, 40, seed: 46), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(370, 520, 28, 34, seed: 46, count: 90)
  // 20 长方形石砧 + 剖面
  draw.line(P(430, 490), P(560, 486), P(566, 540), P(434, 546), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(497, 516, 60, 24, seed: 47, count: 110)
  draw.line(..stone-path(497, 578, 58, 14, seed: 48), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 21 圆形石球组
  for (i, cx) in (610, 690, 760, 830, 900, 965).enumerate() {
    let r = 26 + 4 * calc.sin(i * 2.3)
    piece(cx, 512, r, r * 0.95, seed: 50 + i * 3, section: "none", dots: 120, inner: i == 2)
    draw.line(..stone-path(cx, 566, r * 0.9, r * 0.42, seed: 51 + i * 3), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  }

  // ================= 第 4 行 =================
  // 22 三角形石片
  draw.line(P(35, 640), P(100, 630), P(118, 678), P(84, 710), P(40, 700), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(76, 670, 34, 30, seed: 61, count: 80)
  draw.line(..stone-path(78, 738, 40, 16, seed: 62), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 23 细长条形 + 扁平大石片
  draw.line(P(250, 620), P(360, 616), P(364, 626), P(252, 630), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(200, 660), P(270, 645), P(350, 660), P(410, 690), P(400, 726), P(320, 738), P(240, 726), P(196, 700), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(300, 692, 90, 38, seed: 63, count: 160)
  // 24 小三角形石片 + 剖面
  draw.line(P(470, 650), P(530, 632), P(545, 700), P(500, 728), P(462, 700), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(502, 685, 34, 36, seed: 64, count: 90)
  draw.line(..stone-path(500, 738, 36, 14, seed: 65), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 25 大石凿（左）
  draw.line(P(640, 620), P(670, 616), P(684, 680), P(696, 730), P(660, 738), P(646, 690), P(636, 650), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(662, 680, 20, 46, seed: 66, count: 90)
  draw.line(..stone-path(712, 672, 12, 60, seed: 67), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 26 大石凿（中）
  draw.line(P(800, 610), P(840, 615), P(848, 690), P(830, 736), P(790, 730), P(778, 680), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(812, 675, 26, 50, seed: 68, count: 110)
  draw.line(..stone-path(872, 672, 12, 60, seed: 69), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 27 三角石斧（右）
  draw.line(P(910, 680), P(972, 652), P(1002, 696), P(990, 742), P(942, 746), P(906, 716), close: true, fill: stone, stroke: (paint: ink, thickness: 0.6pt))
  stipple(958, 704, 40, 36, seed: 70, count: 130)
  draw.line(..stone-path(1020, 690, 14, 36, seed: 71), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
})
