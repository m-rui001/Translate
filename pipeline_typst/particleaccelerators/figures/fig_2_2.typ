// 图 2.2  三种 RF 腔/耦合器总成的三维外观（原图为 CAD 渲染照片，此处用 CeTZ 金属灰渐变矢量示意）
// 说明：无文字标注；三件总成从左到右依次增大，均由竖直接头、圆形法兰盘、水平腔筒和端部法兰组成。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 9.37cm, margin: 0pt)
#let W = 1358
#let H = 848
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 像素线宽 → 长度
#let lw(px) = px * u * 1cm
// 线性渐变简写
#let grad(a, b, angle: 0deg) = gradient.linear(rgb(a), rgb(b), angle: angle)
// 带高光的金属灰三段渐变
#let metal(angle) = gradient.linear(
  (rgb("#9aa0a4"), 0%), (rgb("#eef0f1"), 32%), (rgb("#c3c7ca"), 58%), (rgb("#7d8286"), 100%),
  angle: angle,
)
// 椭圆（CeTZ 0.5.3 无 draw.ellipse，用闭合折线采样）
#let ellp(cx, cy, rx, ry, fill: none, stroke: none, n: 72) = {
  let pts = ()
  for i in range(n) {
    let t = i / n * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 法兰螺栓孔：一圈深色小圆孔，带内阴影
#let bolts(cx, cy, R, count, r, start: 20deg, ry: 1) = {
  for i in range(count) {
    let a = start + i / count * 360deg
    let x = cx + R * calc.cos(a)
    let y = cy + R * ry * calc.sin(a)
    ellp(x, y, r, r * 0.86, fill: grad("#4d5155", "#8b9094"), stroke: (paint: rgb("#6e7377"), thickness: 0.25pt))
    ellp(x - r * 0.15, y - r * 0.15, r * 0.55, r * 0.45, fill: rgb("#3f4347"))
  }
}
// 竖直/水平圆柱体外壳（以矩形渐变 + 两端端面椭圆近似）
#let vcyl(x, y0, y1, rx) = {
  let fill = grad("#d7dadd", "#7f8488", angle: 0deg)
  draw.rect(P(x - rx, y0), P(x + rx, y1), fill: fill, stroke: none)
  // 左侧高光与右侧暗边
  draw.line(P(x - rx * 0.45, y0), P(x - rx * 0.45, y1), stroke: (paint: rgb("#f6f7f8"), thickness: lw(rx * 0.28)))
  draw.line(P(x + rx * 0.72, y0), P(x + rx * 0.72, y1), stroke: (paint: rgb("#6d7276"), thickness: lw(rx * 0.34)))
  ellp(x, y0, rx, rx * 0.30, fill: rgb("#e9ebec"), stroke: (paint: rgb("#8b9094"), thickness: 0.4pt))
}
// 水平腔筒：从 cx,cy 向左延伸到 ex,ey，半径 r
#let barrel(cx, cy, ex, ey, r, col-light: "#dde0e2") = {
  // 筒身：粗线近似，再叠加高光/暗部细线
  draw.line(P(cx, cy), P(ex, ey), stroke: (paint: grad(col-light, "#878c90", angle: 90deg), thickness: lw(r * 2)))
  draw.line(P(cx, cy - r * 0.72), P(ex, ey - r * 0.72), stroke: (paint: rgb("#f5f6f7"), thickness: lw(r * 0.20)))
  draw.line(P(cx, cy + r * 0.80), P(ex, ey + r * 0.80), stroke: (paint: rgb("#62676b"), thickness: lw(r * 0.30)))
  // 筒身加强筋/纵向拉杆
  let dx = ex - cx
  let dy = ey - cy
  let L = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / L
  let ny = dx / L
  for s in (-0.55, 0.55) {
    draw.line(P(cx + nx * r * s, cy + ny * r * s), P(ex + nx * r * s, ey + ny * r * s),
      stroke: (paint: rgb("#777c80"), thickness: lw(r * 0.12)))
    draw.line(P(cx + nx * r * s - 2, cy + ny * r * s - 2), P(ex + nx * r * s - 2, ey + ny * r * s - 2),
      stroke: (paint: rgb("#e8eaeb"), thickness: lw(r * 0.06)))
  }
}
// 端部法兰（左端口）：外环 + 内孔
#let endflange(ex, ey, rx, ry, brx, bry) = {
  ellp(ex, ey, rx, ry, fill: metal(0deg), stroke: (paint: rgb("#74797d"), thickness: 0.6pt))
  ellp(ex - rx * 0.18, ey, rx * 0.92, ry * 0.95, fill: rgb("#c9cdd0"), stroke: (paint: rgb("#8b9094"), thickness: 0.5pt))
  ellp(ex - rx * 0.28, ey, brx * 1.15, bry * 1.12, fill: grad("#2f3336", "#666b6f"), stroke: (paint: rgb("#4d5155"), thickness: 0.6pt))
  ellp(ex - rx * 0.42, ey, brx * 0.72, bry * 0.76, fill: rgb("#222528"))
  // 端面上的小螺钉
  for i in range(8) {
    let a = i / 8 * 360deg + 12deg
    let x = ex - rx * 0.12 + rx * 0.74 * calc.cos(a)
    let y = ey + ry * 0.76 * calc.sin(a)
    ellp(x, y, rx * 0.09, ry * 0.07, fill: rgb("#565b5f"), stroke: (paint: rgb("#3c4043"), thickness: 0.25pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：小型总成 =================
  // 顶部细轴、加粗段、法兰接头、颈部（在主法兰之后）
  vcyl(228, 312, 386, 11)
  vcyl(228, 386, 464, 18)
  ellp(228, 458, 57, 16, fill: metal(0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.6pt))
  draw.rect(P(171, 474), P(285, 486), fill: grad("#c9cdd0", "#7b8084", angle: 0deg), stroke: none)
  ellp(228, 486, 57, 16, fill: grad("#b6bbbf", "#74797d", angle: 0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.5pt))
  for i in range(6) {
    let a = i / 6 * 360deg + 15deg
    ellp(228 + 43 * calc.cos(a), 480 + 10 * calc.sin(a), 6, 4, fill: rgb("#6a6f73"), stroke: none)
  }
  vcyl(236, 496, 592, 17)
  // 主法兰盘（厚盘：后盘偏移 + 前盘）
  ellp(268, 606, 136, 143, fill: grad("#aeb3b7", "#656a6e", angle: 0deg), stroke: (paint: rgb("#6e7377"), thickness: 0.7pt))
  ellp(250, 598, 137, 145, fill: metal(0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.8pt))
  // 外缘高光与内凹环
  ellp(250, 598, 122, 129, fill: none, stroke: (paint: rgb("#93989c"), thickness: 1.2pt))
  bolts(250, 598, 102, 8, 10, start: 20deg, ry: 1.03)
  // 中心凸环与腔体入口
  ellp(252, 598, 86, 92, fill: grad("#d2d6d8", "#8c9195", angle: 0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.8pt))
  ellp(254, 598, 74, 80, fill: grad("#a8adb1", "#5b6064", angle: 0deg), stroke: (paint: rgb("#666b6f"), thickness: 0.7pt))
  // 水平腔筒与左端法兰
  barrel(250, 598, 40, 650, 60)
  // 筒身窗口/槽（深色短槽与拉杆）
  for k in (-1, 0, 1) {
    let y = 598 + k * 34
    draw.line(P(82, y + 15 - k * 4), P(214, y - 2 - k * 4), stroke: (paint: rgb("#5d6266"), thickness: lw(13)))
    draw.line(P(86, y + 11 - k * 4), P(208, y - 6 - k * 4), stroke: (paint: rgb("#c9cdd0"), thickness: lw(4)))
  }
  endflange(38, 650, 38, 72, 22, 48)
  // 左端面内孔（深孔）
  ellp(16, 652, 20, 48, fill: grad("#2e3235", "#5a5f63"), stroke: (paint: rgb("#3f4347"), thickness: 0.5pt))
  ellp(20, 652, 30, 58, fill: none, stroke: (paint: rgb("#7b8084"), thickness: 0.8pt))

  // ================= 中：中型总成 =================
  // 竖直接头
  vcyl(606, 250, 328, 12)
  vcyl(604, 328, 414, 21)
  ellp(604, 408, 59, 17, fill: metal(0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.6pt))
  draw.rect(P(545, 425), P(663, 440), fill: grad("#c9cdd0", "#7b8084", angle: 0deg), stroke: none)
  ellp(604, 440, 59, 17, fill: grad("#b6bbbf", "#74797d", angle: 0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.5pt))
  ellp(604, 440, 42, 12, fill: grad("#9fa4a8", "#6a6f73", angle: 0deg), stroke: none)
  for i in range(6) {
    let a = i / 6 * 360deg + 10deg
    ellp(604 + 45 * calc.cos(a), 433 + 10 * calc.sin(a), 6, 4, fill: rgb("#6a6f73"), stroke: none)
  }
  vcyl(614, 454, 548, 20)
  // 主法兰
  ellp(652, 566, 142, 147, fill: grad("#aeb3b7", "#656a6e", angle: 0deg), stroke: (paint: rgb("#6e7377"), thickness: 0.7pt))
  ellp(622, 560, 148, 152, fill: metal(0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.8pt))
  ellp(622, 560, 131, 135, fill: none, stroke: (paint: rgb("#93989c"), thickness: 1.2pt))
  // 外圈螺孔 + 内圈减重孔
  bolts(622, 560, 114, 9, 10, start: 12deg, ry: 1.02)
  for i in range(8) {
    let a = i / 8 * 360deg + 18deg
    ellp(622 + 82 * calc.cos(a), 560 + 86 * calc.sin(a), 15, 15, fill: grad("#9da2a6", "#d5d8da"), stroke: (paint: rgb("#757a7e"), thickness: 0.5pt))
    ellp(622 + 82 * calc.cos(a), 560 + 86 * calc.sin(a), 10, 10, fill: grad("#c9cdd0", "#9da2a6"), stroke: none)
  }
  ellp(624, 560, 52, 56, fill: grad("#b9bdc0", "#6a6f73", angle: 0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.8pt))
  // 水平腔筒
  barrel(622, 560, 430, 600, 66)
  for k in (-1, 0, 1) {
    let y = 560 + k * 38
    draw.line(P(455, y + 18 - k * 5), P(590, y - 2 - k * 5), stroke: (paint: rgb("#5d6266"), thickness: lw(14)))
    draw.line(P(460, y + 13 - k * 5), P(584, y - 7 - k * 5), stroke: (paint: rgb("#c9cdd0"), thickness: lw(4)))
  }
  endflange(430, 600, 42, 80, 25, 52)
  ellp(404, 603, 22, 52, fill: grad("#2e3235", "#5a5f63"), stroke: (paint: rgb("#3f4347"), thickness: 0.5pt))

  // ================= 右：大型总成 =================
  // 竖直接头（顶部伸到画面上缘）
  vcyl(1193, 8, 178, 18)
  ellp(1193, 8, 18, 7, fill: rgb("#8b9094"), stroke: none)
  vcyl(1193, 178, 338, 26)
  // 接头卡箍：上下两片法兰 + 螺钉
  ellp(1193, 170, 72, 18, fill: metal(0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.6pt))
  draw.rect(P(1121, 182), P(1265, 206), fill: grad("#d2d6d8", "#7f8488", angle: 0deg), stroke: none)
  ellp(1193, 206, 72, 18, fill: grad("#b6bbbf", "#74797d", angle: 0deg), stroke: (paint: rgb("#7b8084"), thickness: 0.5pt))
  for i in range(8) {
    let a = i / 8 * 360deg + 8deg
    let x = 1193 + 58 * calc.cos(a)
    ellp(x, 190 + 10 * calc.sin(a), 7, 5, fill: rgb("#5f6468"), stroke: none)
    draw.line(P(x, 190 + 10 * calc.sin(a)), P(x, 166 + 10 * calc.sin(a)), stroke: (paint: rgb("#6e7377"), thickness: lw(5)))
  }
  // 主法兰盘
  ellp(1222, 456, 160, 158, fill: grad("#aeb3b7", "#656a6e", angle: 0deg), stroke: (paint: rgb("#6e7377"), thickness: 0.7pt))
  ellp(1190, 446, 166, 164, fill: metal(105deg), stroke: (paint: rgb("#7b8084"), thickness: 0.8pt))
  ellp(1190, 446, 147, 145, fill: none, stroke: (paint: rgb("#93989c"), thickness: 1.2pt))
  bolts(1190, 446, 128, 11, 11, start: 10deg, ry: 1.0)
  // 内环减重孔
  for i in range(10) {
    let a = i / 10 * 360deg + 16deg
    ellp(1190 + 96 * calc.cos(a), 446 + 94 * calc.sin(a), 13, 13, fill: grad("#a2a7ab", "#d5d8da"), stroke: (paint: rgb("#757a7e"), thickness: 0.45pt))
  }
  // 中央轮毂与蓝色内环（原图中心有深色密封环）
  ellp(1192, 446, 82, 80, fill: grad("#c2c6c9", "#7a7f83", angle: 0deg), stroke: (paint: rgb("#6e7377"), thickness: 0.8pt))
  ellp(1192, 446, 64, 62, fill: grad("#5f7a8a", "#314754", angle: 0deg), stroke: (paint: rgb("#4a5f6d"), thickness: 0.7pt))
  ellp(1192, 446, 48, 46, fill: grad("#9ea4a8", "#666b6f", angle: 0deg), stroke: none)
  // 水平腔筒（更长、更粗）
  barrel(1190, 446, 890, 462, 92)
  // 筒身多道加强环与窗口
  for x in (1100, 1010, 930) {
    let y = 446 + (1190 - x) * 0.053
    ellp(x, y, 20, 92, fill: none, stroke: (paint: rgb("#8b9094"), thickness: lw(12)))
    draw.line(P(x - 4, y - 86), P(x - 4, y + 86), stroke: (paint: rgb("#eceeef"), thickness: lw(4)))
  }
  // 三根纵向拉杆（上、中、下）
  for k in (-1, 0, 1) {
    let y0 = 446 + k * 66
    draw.line(P(900, y0 + 8), P(1170, y0 - 6), stroke: (paint: rgb("#9ea3a7"), thickness: lw(9)))
    draw.line(P(900, y0 + 5), P(1170, y0 - 9), stroke: (paint: rgb("#f0f1f2"), thickness: lw(3)))
  }
  // 左侧大端法兰
  // 外盘与内孔（椭圆端面）
  ellp(864, 426, 86, 128, fill: metal(0deg), stroke: (paint: rgb("#74797d"), thickness: 0.8pt))
  ellp(850, 432, 62, 110, fill: grad("#d5d8da", "#8b9094", angle: 0deg), stroke: (paint: rgb("#8b9094"), thickness: 0.7pt))
  ellp(842, 434, 46, 94, fill: grad("#33373a", "#666b6f"), stroke: (paint: rgb("#4d5155"), thickness: 0.8pt))
  ellp(836, 436, 32, 78, fill: grad("#24272a", "#4a4f53"))
  ellp(828, 438, 20, 60, fill: rgb("#1d2022"))
  // 端面螺钉
  for i in range(8) {
    let a = i / 8 * 360deg + 10deg
    ellp(862 + 58 * calc.cos(a), 428 + 112 * calc.sin(a), 6, 9, fill: rgb("#565b5f"), stroke: (paint: rgb("#3c4043"), thickness: 0.25pt))
  }
  // 拉杆两端的夹紧块
  for k in (-1, 0, 1) {
    let y = 436 + k * 66
    draw.rect(P(880, y - 12), P(920, y + 12), fill: grad("#e0e3e5", "#8b9094", angle: 90deg), stroke: (paint: rgb("#74797d"), thickness: 0.5pt))
  }
})
