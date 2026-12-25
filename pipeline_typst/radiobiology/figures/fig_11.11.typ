// =====================================================================
// 图 11.11 —— 抗氧化纳米酶（Nanozyme with SOD-like activity）被细胞内吞后
// 在胞内发挥 SOD/CAT/GPx 类似活性，清除超氧阴离子/H₂O₂，抑制 ROS 损伤。
// 原图：fig_11.11.png（1248×723 px）
// 纯 CeTZ：左细胞膜与颗粒内吞、线粒体/过氧化物酶体、右侧三个酶框、
// 最右 ROS-induced 列表与抑制线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 723
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.5pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#5a2d8a")
#let blue = rgb("#2b4f9c")
#let orange = rgb("#e09020")
#let green = rgb("#2f8a4a")
#let red = rgb("#c03030")

// 箭头（按颜色）
#let arrow(x1, y1, x2, y2, color: black, th: 1.8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 12 - uy * 6, y2 - uy * 12 + ux * 6), stroke: (paint: color, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * 12 + uy * 6, y2 - uy * 12 - ux * 6), stroke: (paint: color, thickness: th))
}
// 膜（双线，带下凹内吞）
#let membrane(y, dipx) = {
  // 简单双线 + 中央 U 形下凹
  let y0 = y
  draw.line(P(10, y0), P(dipx - 70, y0), stroke: (paint: rgb("#cccccc"), thickness: 4pt))
  draw.line(P(dipx + 70, y0), P(1240, y0), stroke: (paint: rgb("#cccccc"), thickness: 4pt))
  // 下凹半圆
  for i in range(1, 25) {
    let a0 = (180 - i * 180 / 25) * 1deg
    let a1 = (180 - (i - 1) * 180 / 25) * 1deg
    let r = 70
    draw.line(P(dipx + r * calc.cos(a0), y0 - r * calc.sin(a0)), P(dipx + r * calc.cos(a1), y0 - r * calc.sin(a1)), stroke: (paint: rgb("#cccccc"), thickness: 4pt))
  }
}
// 双层膜的 U 形（内吞泡）
#let uinvag(cx, y) = {
  for k in range(2) {
    let r = 66 - k * 10
    let dx = 60
    draw.line(P(cx - dx, y + k * 8), P(cx - 40, y + k * 8), stroke: (paint: rgb("#bbbbbb"), thickness: 3pt))
    draw.line(P(cx + 40, y + k * 8), P(cx + dx, y + k * 8), stroke: (paint: rgb("#bbbbbb"), thickness: 3pt))
    for i in range(1, 25) {
      let a0 = (180 - i * 180 / 25) * 1deg
      let a1 = (180 - (i - 1) * 180 / 25) * 1deg
      draw.line(P(cx + r * calc.cos(a0), y + k * 8 + r * calc.sin(a0)), P(cx + r * calc.cos(a1), y + k * 8 + r * calc.sin(a1)), stroke: (paint: rgb("#bbbbbb"), thickness: 3pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上 Nanozyme 框 =================
  draw.rect(P(25, 25), P(265, 105), fill: white, stroke: (paint: blue, thickness: 1.8pt))
  T(145, 47, [SOD 样活性], size: 8.45pt)
  T(145, 83, [纳米酶], size: 8.45pt)
  // 纳米颗粒（蓝色小椭圆/圆）
  for (dx, dy, rx, ry) in ((310, 60, 18, 10), (345, 55, 14, 8), (325, 95, 16, 9), (360, 100, 12, 7), (390, 80, 14, 8)) {
    draw.circle(P(dx, dy), radius: rx * u, fill: rgb("#cfe0f2"), stroke: (paint: rgb("#8aa8c8"), thickness: 1pt))
  }
  // 弯曲箭头进入内吞
  let prev = P(420, 150)
  for i in range(1, 16) {
    let t = i / 15
    let x = 420 + t * 60
    let y = 150 + t * 60 + 20 * calc.sin(t * calc.pi)
    draw.line(prev, P(x, y), stroke: (paint: black, thickness: 2pt))
    prev = P(x, y)
  }
  draw.line(P(480, 210), P(472, 197), stroke: 2pt)
  draw.line(P(480, 210), P(466, 205), stroke: 2pt)

  // ================= 细胞膜 =================
  // 双线膜（上方 y=200 水平），中央内吞凹
  draw.line(P(15, 195), P(460, 195), stroke: (paint: rgb("#dddddd"), thickness: 4pt))
  // 凹坑（向下）
  for i in range(1, 30) {
    let a0 = (0 - i * 180 / 30) * 1deg
    let a1 = (0 - (i - 1) * 180 / 30) * 1deg
    draw.line(P(540 + 80 * calc.cos(a0), 285 + 90 * calc.sin(a0)), P(540 + 80 * calc.cos(a1), 285 + 90 * calc.sin(a1)), stroke: (paint: rgb("#dddddd"), thickness: 4pt))
  }
  draw.line(P(620, 195), P(1240, 195), stroke: (paint: rgb("#dddddd"), thickness: 4pt))
  draw.line(P(15, 205), P(460, 205), stroke: (paint: rgb("#eeeeee"), thickness: 2pt))
  draw.line(P(620, 205), P(1240, 205), stroke: (paint: rgb("#eeeeee"), thickness: 2pt))
  // 膜受体（蓝色 Y）
  for xx in (95, 245) {
    draw.line(P(xx, 195), P(xx, 170), stroke: (paint: blue, thickness: 3pt))
    draw.line(P(xx, 170), P(xx - 7, 160), stroke: (paint: blue, thickness: 3pt))
    draw.line(P(xx, 170), P(xx + 7, 160), stroke: (paint: blue, thickness: 3pt))
  }
  // 内吞泡中的蓝色圆
  draw.circle(P(540, 250), radius: 26 * u, fill: rgb("#cfe0f2"), stroke: (paint: rgb("#8aa8c8"), thickness: 1.4pt))

  // 箭头：内吞泡 -> 线粒体
  let prev2 = P(490, 280)
  for i in range(1, 12) {
    let t = i / 11
    let x = 490 - t * 60
    let y = 280 + t * 75
    draw.line(prev2, P(x, y), stroke: (paint: black, thickness: 2pt))
    prev2 = P(x, y)
  }
  draw.line(P(430, 355), P(442, 345), stroke: 2pt)
  draw.line(P(430, 355), P(438, 362), stroke: 2pt)

  // ================= 线粒体（左中） =================
  draw.circle(P(360, 360), radius: 58 * u, fill: rgb("#f6f2e8"), stroke: (paint: rgb("#b0a080"), thickness: 1.8pt))
  // 嵴
  for k in range(3) {
    draw.line(P(330, 335 + k * 20), P(390, 335 + k * 20), stroke: (paint: rgb("#c0b090"), thickness: 2pt))
  }
  draw.content(P(275, 335), text(size: 7.8pt, rotate(-90deg, reflow: true)[线粒体]), anchor: "center")
  T(318, 400, [Mn-SOD], size: 8.45pt, fill: orange, weight: "bold")
  // O2•− 与 H2O2 小框
  T(365, 320, [•O₂⁻], size: 7.8pt, weight: "bold")
  T(365, 365, [H₂O₂], size: 7.8pt, weight: "bold")
  draw.circle(P(360, 340), radius: 6 * u, fill: rgb("#f0c040"), stroke: none)
  draw.circle(P(345, 350), radius: 6 * u, fill: rgb("#f0c040"), stroke: none)
  // 箭头向下
  arrow(400, 420, 430, 540, color: black)
  arrow(330, 420, 300, 540, color: black)

  // ================= 左下：过氧化物酶体 / 线粒体 =================
  // 过氧化物酶体
  draw.circle(P(235, 555), radius: 40 * u, fill: rgb("#f0f0ee"), stroke: (paint: rgb("#aaa"), thickness: 1.4pt))
  for (dx, dy) in ((-8, -5), (10, 6), (-5, 12)) {
    draw.circle(P(235 + dx, 555 + dy), radius: 8 * u, fill: rgb("#60b060"), stroke: none)
  }
  T(240, 500, [过氧化物酶体], size: 7.8pt)
  T(200, 612, [CAT 样活性], size: 8.45pt, fill: green, weight: "bold")
  // 第二个线粒体
  draw.circle(P(500, 555), radius: 40 * u, fill: rgb("#f0e8e8"), stroke: (paint: rgb("#c0a0a0"), thickness: 1.4pt))
  for (dx, dy) in ((-10, -8), (8, -2), (-4, 12), (10, 12)) {
    draw.circle(P(500 + dx, 555 + dy), radius: 7 * u, fill: rgb("#e07070"), stroke: none)
  }
  for k in range(2) {
    draw.line(P(475, 545 + k * 16), P(525, 545 + k * 16), stroke: (paint: rgb("#c0a0a0"), thickness: 2pt))
  }
  T(490, 505, [线粒体], size: 7.8pt)
  T(512, 620, [GPx 样活性], size: 7.8pt, fill: red, weight: "bold")

  // 底部 H2O + O2 框
  draw.rect(P(140, 640), P(490, 705), fill: white, stroke: (paint: blue, thickness: 1.8pt))
  T(315, 672, [H₂O + O₂], size: 13.0pt, weight: "bold")
  arrow(280, 600, 300, 640, color: black)
  arrow(440, 595, 300, 640, color: black)

  // ================= 右上标题 =================
  T(860, 38, [抗氧化应答], size: 9.1pt, fill: purple, weight: "bold")
  T(860, 78, [对抗自由基], size: 9.1pt, fill: purple, weight: "bold")

  // ================= 右侧大框 =================
  draw.rect(P(600, 105), P(1080, 705), fill: rgb("#faf8fc"), stroke: (paint: rgb("#666666"), thickness: 2pt))
  // 三个虚框
  draw.rect(P(635, 125), P(1045, 280), fill: rgb("#fdf0f4"), stroke: (paint: rgb("#a86a9a"), thickness: 1.4pt))
  draw.rect(P(635, 305), P(1045, 460), fill: rgb("#fdf0f4"), stroke: (paint: rgb("#a86a9a"), thickness: 1.4pt))
  // 第一框：SOD
  T(840, 139, [超氧化物歧化酶], size: 8.45pt, fill: orange, weight: "bold")
  T(840, 170, [（SOD）], size: 7.15pt, fill: orange, weight: "bold")
  T(840, 196, [将超氧自由基], size: 6.83pt)
  T(840, 225, [（•O₂⁻）转化为过氧化氢], size: 6.83pt)
  T(840, 254, [（H₂O₂）与分子氧（O₂）], size: 6.83pt)
  // 第二框：CAT
  T(840, 322, [过氧化氢酶（CAT）], size: 8.45pt, fill: green, weight: "bold")
  T(840, 352, [将 H₂O₂ 分解为 H₂O 和], size: 6.83pt)
  T(840, 381, [O₂，从而减少自由基], size: 6.83pt)
  T(840, 410, [诱导的损伤], size: 6.83pt)
  // 第三框：GPx（无边框）
  T(840, 498, [谷胱甘肽过氧化物酶], size: 8.45pt, fill: red, weight: "bold")
  T(840, 530, [（GPx）], size: 7.15pt, fill: red, weight: "bold")
  T(840, 558, [将 H₂O₂ 还原为水，并将], size: 6.83pt)
  T(840, 587, [脂质过氧化物还原为], size: 6.83pt)
  T(840, 616, [相应的醇], size: 6.83pt)

  // ================= 最右：ROS-induced 列表 =================
  T(1165, 330, [ROS 诱导的], size: 6.83pt, fill: purple, weight: "bold")
  let items = ("氧化应激", "脂质过氧化", "蛋白质损伤", "DNA 损伤", "细胞死亡")
  for i in range(5) {
    T(1112, 362 + i * 30, [•], size: 5.2pt)
    T(1124, 362 + i * 30, items.at(i), size: 5.2pt, style: "italic", anchor: "west")
  }
  // 抑制线（T 形）
  draw.line(P(1080, 410), P(1098, 410), stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(1098, 392), P(1098, 428), stroke: (paint: black, thickness: 1.8pt))
})
