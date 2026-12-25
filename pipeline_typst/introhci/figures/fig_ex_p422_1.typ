// ============================================================
// 练习题图（p422 第 1 题）—— 真实植物与屏幕虚拟植物 / 生成植物形态对照
// 上排两张照片（真实兰花、盆栽 + 显示器上的对应可视化）；
// 下排三幅计算机生成的植物形态示意。照片以灰阶/色块矢量示意近似。
// 原图：figures/fig_ex_p422_1.png（1305×741 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1305
#let H = 741
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 9pt)

// 小圆点
#let dot(cx, cy, r) = draw.circle(P(cx, cy), radius: r * u, fill: ink, stroke: none)
// 椭圆（采样折线）
#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  let pts = range(0, 41).map(i => {
    let a = i / 40 * 2 * calc.pi
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts, fill: fill, stroke: stroke, close: true)
}
// 折线：把原始像素点转换为画布坐标
#let pz(pts) = pts.map(p => P(p.at(0), p.at(1)))
// 白色小花（几个椭圆花瓣）
#let flower(cx, cy, r: 14) = {
  for a in (0, 60, 120, 180, 240, 300) {
    let x = cx + r * calc.cos(a * 1deg)
    let y = cy + r * calc.sin(a * 1deg)
    ell(x, y, r * 0.55, r * 0.4, fill: white,
      stroke: (paint: rgb("#d8d4c8"), thickness: 0.5pt))
  }
  draw.circle(P(cx, cy), radius: r * 0.32 * u, fill: rgb("#e4d86a"), stroke: none)
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============== 上排左：真实兰花 + 显示器 ==============
  draw.rect(P(5, 8), P(656, 372), fill: rgb("#e6e6e4"), stroke: none)
  draw.rect(P(5, 296), P(656, 372), fill: rgb("#f4f4f2"), stroke: none)
  // 手臂
  draw.line(P(20, 125), P(120, 112), P(222, 118), stroke: (paint: rgb("#d8a48e"), thickness: 14pt, cap: "round"))
  draw.rect(P(5, 92), P(48, 140), fill: rgb("#3a3230"), stroke: none) // 衣袖
  // 花盆
  draw.rect(P(188, 228), P(246, 300), fill: rgb("#b8b8b4"), stroke: (paint: ink, thickness: 0.8pt))
  // 茎与叶
  draw.line(..pz(((214, 228), (208, 175), (190, 130), (155, 88), (105, 55), (70, 45))),
    stroke: (paint: rgb("#3d5a2a"), thickness: 2.2pt))
  draw.line(..pz(((208, 180), (165, 150), (120, 170))), stroke: (paint: rgb("#4a6a30"), thickness: 1.6pt))
  // 叶片
  ell(150, 200, 56, 20, fill: rgb("#4e7034"))
  ell(105, 180, 35, 13, fill: rgb("#436230"))
  // 白花
  flower(182, 70, r: 26)
  flower(125, 45, r: 22)
  flower(80, 50, r: 12)
  // 显示器
  draw.rect(P(315, 104), P(612, 270), fill: rgb("#202426"), stroke: (paint: ink, thickness: 1.2pt))
  draw.rect(P(322, 112), P(600, 262), fill: rgb("#111416"), stroke: none)
  // 屏幕上的虚拟植物
  draw.rect(P(420, 150), P(480, 170), fill: rgb("#7fd4c8"), stroke: none)
  draw.line(..pz(((440, 150), (438, 110), (455, 80), (480, 60))),
    stroke: (paint: rgb("#5ec8e0"), thickness: 2pt))
  ell(462, 150, 14, 9, fill: rgb("#5ec8e0"))
  ell(482, 70, 22, 12, fill: rgb("#5ec8e0"))
  draw.circle(P(438, 132), radius: 10 * u, fill: rgb("#e8d84a"), stroke: none)
  // 支架与线缆
  draw.rect(P(438, 270), P(492, 298), fill: rgb("#1a1c1e"), stroke: none)
  draw.line(..pz(((246, 268), (290, 290), (360, 285), (420, 280))),
    stroke: (paint: rgb("#555555"), thickness: 1.4pt))

  // ============== 上排右：真实盆栽 + 显示器 ==============
  draw.rect(P(665, 8), P(1300, 372), fill: rgb("#e8e8e6"), stroke: none)
  draw.rect(P(665, 262), P(1300, 372), fill: rgb("#f5f5f3"), stroke: none)
  // 手臂
  draw.line(P(650, 135), P(740, 140), P(800, 172), stroke: (paint: rgb("#d8a48e"), thickness: 14pt, cap: "round"))
  draw.rect(P(650, 108), P(690, 160), fill: rgb("#3a3230"), stroke: none)
  // 盆栽
  draw.rect(P(796, 205), P(846, 292), fill: rgb("#6b2f38"), stroke: none)
  for (cx, cy, rx, ry) in ((818, 180, 46, 26), (790, 195, 26, 18), (848, 188, 30, 20),
                            (812, 158, 34, 20), (838, 165, 28, 16)) {
    ell(cx, cy, rx, ry, fill: rgb("#4d6b3c"))
  }
  draw.circle(P(808, 170), radius: 6 * u, fill: rgb("#3a5230"), stroke: none)
  // 显示器（蓝色散点屏）
  draw.rect(P(946, 145), P(1190, 278), fill: rgb("#202426"), stroke: (paint: ink, thickness: 1.2pt))
  draw.rect(P(952, 152), P(1184, 270), fill: rgb("#8fc6e8"), stroke: none)
  // 屏幕散点（固定伪随机分布）
  let seed = 7
  for i in range(0, 240) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let x = 958 + calc.rem(seed / 4096, 220)
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let y = 158 + calc.rem(seed / 4096, 106)
    draw.circle(P(x, y), radius: 1.6 * u, fill: rgb("#1c3a58"), stroke: none)
  }
  draw.rect(P(1035, 278), P(1088, 296), fill: rgb("#1a1c1e"), stroke: none)
  draw.line(..pz(((848, 270), (890, 282), (940, 280))), stroke: (paint: rgb("#555555"), thickness: 1.4pt))

  // ============== 下排：计算机生成的植物形态 ==============
  draw.rect(P(5, 376), P(1300, 736), fill: rgb("#f2f2f1"), stroke: none)
  // (1) 左：灰色花盆 + 少数弯曲茎
  draw.rect(P(128, 658), P(200, 718), fill: rgb("#c9c9c7"), stroke: none)
  for (pts) in (
    ((160, 660), (140, 600), (130, 560)),
    ((165, 660), (175, 590), (180, 520), (205, 470), (260, 430)),
    ((170, 660), (190, 600), (230, 560), (290, 500)),
    ((155, 660), (120, 630), (95, 610)),
  ) {
    draw.line(..pz(pts), stroke: (paint: rgb("#2a2a2a"), thickness: 1.0pt))
  }
  for p in ((130, 558), (262, 430), (290, 500), (95, 610), (180, 520), (205, 470)) {
    dot(p.at(0), p.at(1), 2.5)
  }
  for p in ((232, 408), (252, 415), (275, 402), (300, 412), (245, 438), (270, 436), (296, 428)) {
    dot(p.at(0), p.at(1), 2.5)
  }
  // (2) 中：花盆 + 扇形放射茎
  draw.rect(P(608, 655), P(662, 718), fill: rgb("#c9c9c7"), stroke: none)
  for i in range(0, 13) {
    let t = (i / 12 - 0.5)
    let ex = 640 + t * 430
    let ey = 500 + calc.abs(t) * 40
    draw.line(..pz(((638 + t * 16, 655), (638 + t * 120, 600), (636 + t * 260, 550), (ex, ey))),
      stroke: (paint: rgb("#2a2a2a"), thickness: 0.9pt))
    for k in (0.45, 0.62, 0.78, 0.93) {
      let px = 638 + t * 16 + (ex - 638 - t * 16) * k
      let py = 655 + (ey - 655) * k
      dot(px, py, 2.2)
    }
  }
  // (3) 右：大碗 + 竖直枝条与短刻线
  ell(1074, 660, 80, 28, fill: rgb("#c9c9c7"))
  draw.rect(P(1000, 655), P(1148, 700), fill: rgb("#bcbcba"), stroke: none)
  ell(1074, 700, 74, 22, fill: rgb("#c9c9c7"))
  ell(1074, 652, 74, 18, fill: rgb("#3a3a3a"))
  for i in range(0, 7) {
    let x0 = 1008 + i * 22
    let bend = (i - 3) * 8
    draw.line(..pz(((x0, 648), (x0 + bend * 0.4, 560), (x0 + bend, 470), (x0 + bend * 0.6, 420))),
      stroke: (paint: rgb("#d8d8d6"), thickness: 1.2pt))
    for y in (450, 480, 515, 550, 585, 620) {
      let px = x0 + bend * (650 - y) / 230
      draw.line(P(px - 12, y - 3), P(px + 12, y + 3), stroke: (paint: rgb("#2a2a2a"), thickness: 0.9pt))
      dot(px, y, 2.0)
    }
  }
  draw.line(..pz(((1000, 420), (1050, 405), (1074, 400), (1100, 405), (1148, 420))),
    stroke: (paint: rgb("#d8d8d6"), thickness: 1.2pt))
}, length: 1cm)
