// ============================================================
// 图 4.7 黑色金属仪器（汤姆逊式罗盘/测量仪，照片矢量示意）
// 原图：figures/fig-4.7.jpg（1235×2119 px）
// 斜置黑色长柱（带检修门、铜牌、旋钮）+ 右侧青铜侧管支架 +
// 下部黑色箱座与圆形底盘。细节作示意性近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1235
#let PH = 2119
#let W = 8.0
#let u = W / PW
#let ky = 1.32
#let P(x, y) = (x * u, -y * ky * u)
#let S(col, t) = (paint: col, thickness: t)

#let bodyc = rgb("#202020")
#let body2 = rgb("#2a2a2a")
#let body3 = rgb("#171717")
#let bronze = rgb("#8a6440")
#let bronze2 = rgb("#6e4e30")
#let bronze3 = rgb("#aa8256")

// 沿柱体斜轴的局部坐标系：p0 顶端中心，v 指向底部
#let p0 = (230, 135)
#let p1 = (612, 962)
#let dx = p1.at(0) - p0.at(0)
#let dy = p1.at(1) - p0.at(1)
#let LL = calc.sqrt(dx * dx + dy * dy)
#let vx = dx / LL
#let vy = dy / LL
#let nx = -vy
#let ny = vx
#let LP(t, s) = (p0.at(0) + vx * t + nx * s, p0.at(1) + vy * t + ny * s)
#let quad(t0, t1, s0, s1, fill, stroke: none) = {
  let a = LP(t0, s0)
  let b = LP(t1, s0)
  let c = LP(t1, s1)
  let d = LP(t0, s1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), P(d.at(0), d.at(1)),
    fill: fill, stroke: stroke, close: true)
}
// 局部圆点（半径像素）
#let ldot(t, s, r, fill, stroke: none) = {
  let q = LP(t, s)
  draw.circle(P(q.at(0), q.at(1)), radius: r * u, fill: fill, stroke: stroke)
}

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 下部箱座与圆盘底座 =================
  // 圆盘底座（底与顶椭圆）
  draw.circle(P(592, 1440), radius: (300 * u, 68 * u), fill: rgb("#1e1e1e"), stroke: none)
  draw.line(P(292, 1440), P(292, 1360), P(440, 1400), P(750, 1400), P(892, 1360), P(892, 1440),
    fill: rgb("#1a1a1a"), stroke: none, close: true)
  draw.circle(P(592, 1355), radius: (300 * u, 62 * u), fill: rgb("#262626"), stroke: none)
  draw.circle(P(592, 1355), radius: (300 * u, 62 * u), fill: none, stroke: S(rgb("#4a4a4a"), 1.5pt))

  // 箱座主体（前面与右侧面）
  draw.line(P(330, 955), P(600, 1020), P(600, 1330), P(340, 1375),
    fill: rgb("#242424"), stroke: S(rgb("#0e0e0e"), 2pt), close: true)
  draw.line(P(600, 1020), P(835, 950), P(855, 1320), P(600, 1330),
    fill: rgb("#181818"), stroke: S(rgb("#0e0e0e"), 2pt), close: true)
  // 箱座顶面
  draw.line(P(330, 955), P(590, 895), P(835, 950), P(600, 1020),
    fill: rgb("#2c2c2c"), stroke: S(rgb("#0e0e0e"), 2pt), close: true)
  // 前面检修板（内嵌框）
  draw.line(P(390, 1015), P(590, 1065), P(590, 1310), P(395, 1345),
    fill: rgb("#202020"), stroke: S(rgb("#3a3a3a"), 2pt), close: true)
  // 竖排铭牌（旋转小字）
  draw.content(P(465, 1120), rotate(-90deg, reflow: true,
    text(size: 4.6pt, fill: rgb("#6e6e6e"), weight: "bold")[SIR WILLIAM THOMSON]))
  draw.content(P(478, 1120), rotate(-90deg, reflow: true,
    text(size: 3.2pt, fill: rgb("#6e6e6e"))[COMPASS · GOVERNMENT]))
  // 面板螺栓
  for (bx, by) in ((404, 1030), (585, 1075), (585, 1300), (405, 1330)) {
    draw.circle(P(bx, by), radius: 5 * u, fill: rgb("#4a4a4a"), stroke: S(rgb("#111111"), 1pt))
  }
  // 右下侧圆形旋钮
  draw.circle(P(812, 1210), radius: 30 * u, fill: rgb("#2c2c2c"), stroke: S(rgb("#111111"), 2pt))
  draw.circle(P(812, 1210), radius: 18 * u, fill: rgb("#1a1a1a"), stroke: S(rgb("#444444"), 1.5pt))
  // 底部固定螺栓
  for (bx, by) in ((360, 1390), (470, 1410), (580, 1420), (720, 1405), (840, 1375)) {
    draw.circle(P(bx, by), radius: 6 * u, fill: rgb("#3a3a3a"), stroke: S(rgb("#111111"), 1pt))
  }

  // ================= 上部长柱 =================
  // 柱体主面（朝左前）
  quad(0, 900, -195, 195, bodyc)
  // 柱体右侧面（暗）
  quad(0, 900, 195, 235, body3)
  quad(0, 30, -205, 240, body2)
  // 顶端方块（上部方形端头）
  quad(0, 235, -205, 205, rgb("#262626"))
  quad(25, 215, -180, -30, rgb("#202020"), stroke: S(rgb("#3c3c3c"), 2pt))
  // 端头铜旋钮（顶部三个）
  for (t, s, r) in ((5, -150, 20), (5, 0, 22), (20, 170, 18)) {
    let q = LP(t, s)
    draw.circle(P(q.at(0), q.at(1)), radius: r * u, fill: bronze, stroke: S(bronze2, 2pt))
    draw.circle(P(q.at(0), q.at(1)), radius: r * 0.55 * u, fill: bronze3, stroke: none)
  }
  // 右侧铜挂钩
  draw.catmull(P(LP(40, 210).at(0), LP(40, 210).at(1)), P(LP(70, 265).at(0), LP(70, 265).at(1)),
    P(LP(120, 250).at(0), LP(120, 250).at(1)), P(LP(105, 215).at(0), LP(105, 215).at(1)),
    stroke: S(bronze, 3pt))
  // 端头面板上的铜旋钮
  ldot(120, -105, 18, bronze, stroke: S(bronze2, 2pt))
  ldot(120, -105, 8, bronze3, stroke: none)

  // 长柱体上的圆盖与凸棱
  ldot(230, 110, 26, rgb("#2e2e2e"), stroke: S(rgb("#161616"), 1.5pt))
  quad(235, 248, -195, -175, rgb("#303030"))
  // 检修门（左侧凸出，带面板、缝隙、铜牌）
  quad(400, 690, -170, 15, rgb("#262626"), stroke: S(rgb("#101010"), 2pt))
  quad(430, 660, -150, -45, rgb("#1c1c1c"), stroke: S(rgb("#3a3a3a"), 1.5pt))
  quad(495, 585, -110, -95, rgb("#0c0c0c"))       // 投币/观察狭缝
  // 门上铜铭牌
  quad(600, 660, -160, -148, rgb("#c9b084"), stroke: S(rgb("#8a744a"), 1pt))
  // 门侧铜旋钮与铰链
  ldot(520, 25, 18, bronze, stroke: S(bronze2, 2pt))
  ldot(425, -168, 12, bronze, stroke: S(bronze2, 1.5pt))
  ldot(665, -158, 12, bronze, stroke: S(bronze2, 1.5pt))
  ldot(665, -20, 9, bronze, stroke: S(bronze2, 1.2pt))
  // 门下小圆孔
  ldot(680, -90, 14, rgb("#0f0f0f"), stroke: S(rgb("#3a3a3a"), 1.5pt))
  // 柱体左侧小铜件
  ldot(520, -205, 16, bronze, stroke: S(bronze2, 2pt))
  ldot(520, -205, 7, bronze3, stroke: none)
  // 柱体与箱座交接处的凸缘
  quad(870, 915, -215, 245, rgb("#1c1c1c"), stroke: S(rgb("#0a0a0a"), 1.5pt))
  quad(760, 780, 195, 225, rgb("#2a2a2a"))
  // 左侧小钩环
  draw.catmull(P(330, 1390), P(305, 1370), P(300, 1410), stroke: S(rgb("#222222"), 3pt))

  // ================= 右侧青铜侧管与支架 =================
  // 支架底板（斜置于柱侧）
  draw.line(P(720, 760), P(840, 735), P(870, 900), P(760, 935),
    fill: bronze2, stroke: S(rgb("#4a3320"), 2pt), close: true)
  // 支架螺栓
  for (bx, by) in ((742, 778), (826, 762), (852, 890), (776, 910), (808, 830)) {
    draw.circle(P(bx, by), radius: 8 * u, fill: rgb("#3a3a3a"), stroke: S(rgb("#1a1a1a"), 1pt))
  }
  // 支撑斜臂
  draw.line(P(790, 860), P(860, 850), P(880, 910), P(800, 930),
    fill: bronze, stroke: S(bronze2, 2pt), close: true)
  // 侧管外筒
  draw.line(P(795, 755), P(1040, 742), P(1044, 822), P(800, 838),
    fill: bronze, stroke: S(bronze2, 2.5pt), close: true)
  // 筒身高光与斑驳
  draw.line(P(820, 765), P(1020, 755), stroke: S(bronze3, 6pt))
  for k in range(9) {
    draw.circle(P(850 + k * 20, 790 + calc.rem(k * 17, 30)), radius: 6 * u, fill: bronze2.lighten(10%), stroke: none)
  }
  // 管口端面（椭圆环）
  draw.circle(P(1045, 783), radius: (20 * u, 42 * u), fill: bronze2, stroke: S(rgb("#3f2c1a"), 2.5pt))
  draw.circle(P(1045, 783), radius: (13 * u, 30 * u), fill: rgb("#3a2a1a"), stroke: none)
  // 管口小凸耳与螺钉（顶部/底部）
  draw.line(P(870, 738), P(884, 710), P(900, 712), P(898, 738), fill: bronze2, stroke: S(rgb("#4a3320"), 1.5pt), close: true)
  draw.circle(P(888, 708), radius: 8 * u, fill: rgb("#3a3a3a"), stroke: none)
  draw.line(P(880, 830), P(900, 850), P(930, 850), P(925, 820), fill: bronze2, stroke: S(rgb("#4a3320"), 1.5pt), close: true)
})
