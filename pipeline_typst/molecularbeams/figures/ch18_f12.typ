// 图 18.12　反冲离子飞行时间谱仪装置示意（立体现体图）
// 靶室箱体（含圆柱形反冲离子漂移区、铜网、出口狭缝、加速场电极、低温泵、预冷气入口）
// + 静电透镜 + Fe/Mn 磁铁 + 右下角离子探测器（Ne¹⁺–Ne⁵⁺ 沉积位置）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1370
#let H = 954
#let w-cm = 14
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")
// 像素坐标 → 画布坐标（左上原点，y 向下）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
// 多边形快捷画法
#let poly(fill: none, stroke: none, ..pts) = draw.line(..pts.pos(), close: true, fill: fill, stroke: stroke)

// 在椭圆内绘制斜线阴影（x+y=c 方向）
#let hatch-ellipse(cx, cy, rx, ry, sp: 9, sw: 0.45pt, dir: 1) = {
  let xr = rx
  let yr = ry
  if dir == 1 {
    let c = -(rx + ry) + sp
    while c < rx + ry {
      // 求 (x'/rx)² + ((c-x')/ry)² = 1
      let A = 1 / (xr * xr) + 1 / (yr * yr)
      let B = -2 * c / (yr * yr)
      let C = c * c / (yr * yr) - 1
      let d = B * B - 4 * A * C
      if d > 0 {
        let x1 = (-B - calc.sqrt(d)) / (2 * A)
        let x2 = (-B + calc.sqrt(d)) / (2 * A)
        draw.line(P(cx + x1, cy + c - x1), P(cx + x2, cy + c - x2), stroke: sw + ink)
      }
      c += sp
    }
  } else {
    let c = -(rx + ry) + sp
    while c < rx + ry {
      // x - y' = c 方向
      let A = 1 / (xr * xr) + 1 / (yr * yr)
      let B = -2 * c / (yr * yr)
      let C = c * c / (yr * yr) - 1
      let d = B * B - 4 * A * C
      if d > 0 {
        let x1 = (-B - calc.sqrt(d)) / (2 * A)
        let x2 = (-B + calc.sqrt(d)) / (2 * A)
        draw.line(P(cx + x1, cy + x1 - c), P(cx + x2, cy + x2 - c), stroke: sw + ink)
      }
      c += sp
    }
  }
}

// 接地符号（三横线，两短一短），lines 为引线终点
#let ground(x, y, len: 22) = {
  draw.line(P(x - len / 2, y), P(x + len / 2, y), stroke: 0.8pt + ink)
  draw.line(P(x - len / 3, y + 6), P(x + len / 3, y + 6), stroke: 0.8pt + ink)
  draw.line(P(x - len / 6, y + 12), P(x + len / 6, y + 12), stroke: 0.8pt + ink)
}

#context canvas({
  // 满幅白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 靶室箱体（透视）=====================
  // 左侧面
  poly(fill: rgb("#f4f4f4"), stroke: 1.5pt + ink,
    P(300, 200), P(340, 182), P(340, 525), P(300, 515))
  // 前表面
  poly(fill: white, stroke: 1.5pt + ink,
    P(340, 182), P(600, 300), P(600, 700), P(340, 525))
  // 顶面
  poly(fill: rgb("#fafafa"), stroke: 1.5pt + ink,
    P(340, 182), P(570, 35), P(770, 145), P(600, 300))
  // 右侧板（大平板）
  poly(fill: rgb("#f8f8f8"), stroke: 1.5pt + ink,
    P(600, 300), P(770, 145), P(770, 560), P(600, 700))
  // 顶面接缝/台阶线（近中缝的凸起）
  draw.line(P(570, 35), P(600, 60), stroke: 1.2pt + ink)
  draw.line(P(600, 60), P(680, 30), stroke: 1.2pt + ink)
  draw.line(P(680, 30), P(770, 145), stroke: 1.2pt + ink)
  draw.line(P(600, 60), P(600, 300), stroke: 0.8pt + ink)
  // 顶面小螺钉
  draw.circle(P(735, 175), radius: 9 * u, stroke: 1.0pt + ink, fill: white)
  draw.circle(P(505, 595), radius: 9 * u, stroke: 1.0pt + ink, fill: white)

  // ---- 左侧面进气/束流圆孔（网格圆）----
  draw.circle(P(340, 340), radius: (26 * u, 34 * u), stroke: 1.2pt + ink, fill: white)
  hatch-ellipse(340, 340, 26, 30, sp: 7, sw: 0.4pt, dir: 1)
  hatch-ellipse(340, 340, 26, 30, sp: 7, sw: 0.4pt, dir: 2)

  // ---- 圆柱形漂移区剖面（喇叭形/泪滴形切面）----
  // 外形轮廓（上圆头，颈部收窄，底部外张）
  let horn = (
    (455, 260), (465, 215), (495, 185), (530, 178), (556, 190), (570, 218),
    (572, 250), (560, 290), (566, 330), (585, 375), (590, 410), (575, 445),
    (545, 470), (510, 478), (478, 468), (458, 442), (452, 400), (456, 350),
    (452, 305),
  )
  draw.line(..horn.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f3f3f3"), stroke: 1.4pt + ink)
  // 内部竖直电极栅（漂移区内的平行板）
  for k in range(0, 9) {
    let x = 470 + k * 10.5
    let yt = 258 + 0.0 + k * 0.0
    draw.line(P(x, 250 - k * 1.8), P(x, 432 - k * 1.2), stroke: 0.85pt + ink)
  }
  // 顶部铜网（网格圆球冠）
  draw.circle(P(528, 212), radius: (42 * u, 36 * u), stroke: 1.1pt + ink, fill: rgb("#fafafa"))
  hatch-ellipse(528, 212, 42, 36, sp: 8, sw: 0.42pt, dir: 1)
  hatch-ellipse(528, 212, 42, 36, sp: 8, sw: 0.42pt, dir: 2)
  draw.line(P(486, 210), P(570, 214), stroke: 0.9pt + ink)
  // 出口狭缝横杆（穿过漂移区）
  draw.rect(P(420, 300), P(604, 312), fill: rgb("#e6e6e6"), stroke: 1.0pt + ink)
  for k in range(0, 14) {
    let x = 430 + k * 12
    draw.line(P(x, 301), P(x, 311), stroke: 0.5pt + ink)
  }

  // ---- 右侧板上的网格椭圆（铜网/出口）----
  draw.circle(P(626, 368), radius: (34 * u, 62 * u), stroke: 1.2pt + ink, fill: rgb("#fafafa"))
  hatch-ellipse(626, 368, 34, 62, sp: 8, sw: 0.42pt, dir: 1)
  hatch-ellipse(626, 368, 34, 62, sp: 8, sw: 0.42pt, dir: 2)

  // ---- 加速场电极（台阶状叠片）----
  let spk = ((622, 100), (650, 88), (668, 96), (696, 82), (716, 92), (716, 152), (640, 188), (622, 168))
  draw.line(..spk.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.3pt + ink)
  let spk2 = ((640, 72), (668, 58), (686, 68), (706, 52), (726, 62), (726, 118), (660, 152), (640, 136))
  draw.line(..spk2.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.3pt + ink)
  let spk3 = ((660, 48), (682, 36), (700, 44), (716, 30), (734, 40), (734, 92), (680, 120), (660, 104))
  draw.line(..spk3.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.3pt + ink)
  // 电极连接线
  draw.line(P(622, 100), P(640, 72), P(660, 48), stroke: 1.0pt + ink)

  // ---- 低温泵接口（向下箭头）----
  let arrow = ((300, 540), (318, 546), (318, 578), (326, 578), (309, 608), (292, 578), (300, 578))
  draw.line(..arrow.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.3pt + ink)

  // ---- 底部四块预冷气冷却板 ----
  for k in range(0, 4) {
    let x0 = 380 + k * 26
    poly(fill: white, stroke: 1.1pt + ink,
      P(x0, 528 + k * 4), P(x0 + 22, 520 + k * 4), P(x0 + 22, 575 + k * 5), P(x0, 583 + k * 5))
    // 顶部小钩管
    draw.line(P(x0 + 6, 526 + k * 4), P(x0 + 4, 514 + k * 3), stroke: 1.0pt + ink)
    draw.line(P(x0 + 4, 514 + k * 3), P(x0 - 6, 512 + k * 3), stroke: 1.0pt + ink)
    draw.line(P(x0 + 14, 522 + k * 4), P(x0 + 12, 510 + k * 3), stroke: 1.0pt + ink)
  }
  // 预冷气引入竖管（向下穿过箱底）
  draw.line(P(464, 575), P(464, 640), stroke: 1.3pt + ink)
  draw.line(P(468, 575), P(468, 640), stroke: 1.3pt + ink)
  draw.line(P(464, 520), P(464, 575), stroke: 1.0pt + ink)

  // ---- 箱体到透镜的连接软管 ----
  draw.line(P(500, 540), P(540, 570), stroke: 1.3pt + ink)
  draw.line(P(520, 520), P(600, 585), stroke: 1.3pt + ink)
  draw.line(P(600, 585), P(748, 520), stroke: 1.3pt + ink)
  draw.line(P(600, 620), P(745, 560), stroke: 1.3pt + ink)

  // ---- 接地符号 ----
  draw.line(P(700, 520), P(700, 540), stroke: 0.9pt + ink)
  ground(700, 540)
  draw.line(P(720, 600), P(734, 626), stroke: 0.9pt + ink)
  ground(734, 626)

  // ---- 离子束（左下斜向射入圆孔）----
  draw.line(P(62, 490), P(196, 412), stroke: 1.6pt + ink)
  draw.line(P(72, 508), P(206, 430), stroke: 1.6pt + ink)
  draw.line(P(62, 490), P(72, 508), stroke: 1.6pt + ink)
  draw.line(P(196, 412), P(206, 430), stroke: 1.6pt + ink)
  poly(fill: white, stroke: 1.6pt + ink, P(196, 412), P(212, 398), P(206, 430))
  draw.content(P(54, 420), text(size: 8.2pt, rotate(-24deg, reflow: true)[离子束]))

  // ===================== 静电透镜 =====================
  // 左端法兰（小环）
  draw.circle(P(776, 556), radius: (34 * u, 96 * u), stroke: 1.4pt + ink, fill: rgb("#f8f8f8"))
  draw.circle(P(784, 556), radius: (28 * u, 88 * u), stroke: 1.2pt + ink, fill: white)
  draw.circle(P(796, 558), radius: (24 * u, 84 * u), stroke: 1.1pt + ink, fill: rgb("#f0f0f0"))
  // 筒身
  poly(fill: rgb("#fbfbfb"), stroke: 1.4pt + ink,
    P(796, 474), P(1010, 522), P(1010, 726), P(796, 642))
  draw.line(P(796, 474), P(1010, 522), stroke: 1.4pt + ink)
  draw.line(P(796, 642), P(1010, 726), stroke: 1.4pt + ink)
  // 右端环（带内孔）
  draw.circle(P(1018, 624), radius: (56 * u, 108 * u), stroke: 1.4pt + ink, fill: rgb("#f6f6f6"))
  draw.circle(P(1022, 624), radius: (42 * u, 84 * u), stroke: 1.2pt + ink, fill: rgb("#e9e9e9"))
  draw.circle(P(1026, 626), radius: (22 * u, 48 * u), stroke: 1.2pt + ink, fill: white)
  draw.circle(P(1028, 626), radius: (13 * u, 30 * u), stroke: 1.0pt + ink, fill: rgb("#f4f4f4"))

  // 偏压 -2000 与接地
  draw.line(P(870, 652), P(870, 676), stroke: 0.9pt + ink)
  draw.content(P(858, 690), text(size: 8pt)[-2000], anchor: "center")
  draw.line(P(1010, 728), P(1024, 752), stroke: 0.9pt + ink)
  ground(1024, 752, len: 20)

  // ===================== 磁铁 =====================
  // N 极板（右上）
  poly(fill: rgb("#f0f0f0"), stroke: 1.3pt + ink, P(1288, 552), P(1328, 536), P(1336, 660), P(1296, 676))
  draw.content(P(1312, 606), text(size: 9pt)[N])
  // S 极板（右下）
  poly(fill: rgb("#f0f0f0"), stroke: 1.3pt + ink, P(1004, 730), P(1044, 714), P(1050, 828), P(1010, 844))
  draw.content(P(1026, 778), text(size: 9pt)[S])

  // ===================== 右下角探测器 =====================
  // 圆盘（倾斜椭圆，带厚度）
  draw.circle(P(1272, 850), radius: (78 * u, 70 * u), stroke: 1.4pt + ink, fill: rgb("#f7f7f7"))
  draw.circle(P(1260, 846), radius: (76 * u, 68 * u), stroke: 1.3pt + ink, fill: white)
  // 厚度侧面线
  draw.line(P(1196, 820), P(1212, 915), stroke: 1.2pt + ink)
  draw.line(P(1196, 820), P(1206, 790), stroke: 0.8pt + ink)

  // 五个倾斜的离子沉积位置条（沿盘面斜向排列）
  for k in range(0, 5) {
    let cx = 1284 + k * 4
    let cy = 804 + k * 22
    poly(fill: white, stroke: 1.0pt + ink,
      P(cx - 30, cy + 10), P(cx + 28, cy - 10), P(cx + 32, cy - 3), P(cx - 26, cy + 17))
  }
  // 离子价态标注 Ne¹⁺–Ne⁵⁺
  let ne = ("1+", "2+", "3+", "4+", "5+")
  for k in range(0, 5) {
    let y = 790 + k * 22
    draw.content(P(1226, y), text(size: 7.6pt)[Ne#super[#ne.at(k)]], anchor: "west")
  }

  // ===================== 标注文字与引线 =====================
  // 铜网
  draw.content(P(246, 48), text(size: 8.2pt)[铜网], anchor: "west")
  draw.line(P(370, 42), P(455, 292), stroke: 0.8pt + ink)
  // 反冲离子出口狭缝
  draw.content(P(175, 98), text(size: 8.2pt)[反冲离子], anchor: "west")
  draw.content(P(175, 120), text(size: 8.2pt)[出口狭缝], anchor: "west")
  draw.line(P(292, 124), P(430, 306), stroke: 0.8pt + ink)
  // 圆柱形反冲离子漂移区与气体靶
  draw.content(P(8, 232), text(size: 8.2pt)[圆柱形反冲离子], anchor: "west")
  draw.content(P(8, 254), text(size: 8.2pt)[漂移区与], anchor: "west")
  draw.content(P(8, 276), text(size: 8.2pt)[气体靶], anchor: "west")
  draw.line(P(152, 270), P(318, 348), stroke: 0.8pt + ink)
  draw.line(P(206, 300), P(315, 365), stroke: 0.8pt + ink)
  // +500V 偏压
  draw.content(P(625, 10), text(size: 8.2pt)[+500V], anchor: "west")
  draw.line(P(690, 22), P(662, 56), stroke: 0.8pt + ink)
  // 加速场
  draw.content(P(770, 38), text(size: 8.2pt)[加速电场], anchor: "west")
  draw.line(P(770, 62), P(700, 112), stroke: 0.8pt + ink)
  // 低温泵
  draw.content(P(255, 618), text(size: 8.2pt)[低温泵], anchor: "west")
  // 预冷气
  draw.content(P(382, 702), text(size: 8.2pt)[预冷气体], anchor: "west")
  draw.line(P(464, 662), P(464, 672), stroke: 0.8pt + ink)
  // 静电透镜
  draw.content(P(960, 426), text(size: 8.2pt)[静电透镜], anchor: "west")
  // Fe Mn 磁铁
  draw.content(P(1260, 458), text(size: 8.2pt)[Fe Mn], anchor: "west")
  draw.content(P(1262, 490), text(size: 8.2pt)[磁体], anchor: "west")
})
