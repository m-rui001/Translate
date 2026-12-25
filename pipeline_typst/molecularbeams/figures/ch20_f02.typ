// 图 20.02　Stark 减速器装置与工作原理示意
// 左半：上方为手持 Stark 减速器实物照片（以矢量色块示意近似），下方为实验装置示意
//   （脉冲阀、撇取器、Stark 减速器电极阵列、紫外激光束与探测器）；右半：上下两组电极极性
//   排列（HV / −HV / ground）、红色电力线与黄色 NO 分子、以及对应的势能曲线。
// 需要精确的内容：全部文字标注、电极圆圈位置、极性符号、势能曲线与场线形状。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1452
#let H = 842
#let w-cm = 19
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// Catmull-Rom 插值：稀疏测点 → 平滑折线
#let sample(pts, sub: 10) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= n { pts.at(n - 1) } else { pts.at(i + 2) }
    for k in range(sub) {
      let t = k / sub
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(n - 1))
  out
}

// 势能曲线（红色，实测像素点）
#let pot-top = (
  (930, 349), (950, 372.5), (970, 387.5), (990, 392.5), (1010, 388.5), (1030, 377.5),
  (1050, 357.5), (1070, 325.5), (1090, 293.5), (1110, 267), (1115, 265.5), (1130, 269.5),
  (1150, 297), (1170, 334.5), (1190, 360.5), (1210, 380), (1230, 390.5), (1250, 392.5),
  (1270, 386.5), (1290, 368.5), (1310, 343.5), (1330, 307.5), (1350, 274.5), (1370, 264.5),
  (1390, 282), (1410, 312.5), (1430, 345.5),
)
#let pot-bot = (
  (930, 784), (945, 757.5), (960, 732.5), (975, 711.5), (990, 705), (1005, 711.5),
  (1020, 734), (1035, 761.5), (1050, 786), (1065, 804.5), (1080, 819), (1095, 822),
  (1110, 822), (1125, 820), (1140, 816), (1155, 811.5), (1170, 794.5), (1185, 773.5),
  (1200, 746.5), (1215, 721), (1230, 706.5), (1245, 706.5), (1260, 723.5), (1275, 747.5),
  (1290, 772.5), (1305, 794.5), (1320, 811.5), (1335, 818), (1350, 822), (1365, 822),
  (1380, 821), (1395, 819), (1410, 805.5), (1425, 790.5), (1432, 783),
)

#context canvas({
  // 白色满幅底板固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let grey = rgb("#808080")
  let dgrey = rgb("#5a5a5a")
  let red = rgb("#e05a5a")
  let redline = rgb("#ef9a9a")
  let navy = rgb("#141a2a")
  let skin = rgb("#6a4636")
  let metal = rgb("#c2c6c8")
  let metal-dark = rgb("#707478")
  let blue = rgb("#3555c0")

  // ============================================================
  // 一、左上照片示意（像素区 0..911 × 0..385）
  // ============================================================
  // 白色背景
  draw.rect(P(0, 0), P(911, 385), fill: rgb("#f2f2f2"), stroke: none)
  // 左侧浅色墙条与左下深蓝
  draw.rect(P(0, 0), P(48, 230), fill: rgb("#e6e6e6"), stroke: none)
  // 右下地面
  draw.line(P(730, 300), P(911, 300), P(911, 385), P(730, 385), closed: true, fill: rgb("#6e5c50"), stroke: none)
  // 深蓝工装（躯干）
  let shirt = ((55, 0), (470, 0), (540, 55), (690, 100), (735, 385), (150, 385), (130, 280), (40, 235), (40, 30))
  let ps-shirt = ()
  for p in sample(shirt, sub: 4) { ps-shirt.push(P(p.at(0), p.at(1))) }
  draw.line(..ps-shirt, closed: true, fill: navy, stroke: none)
  // 右上肩部
  draw.line(P(455, 0), P(735, 0), P(735, 95), P(560, 62), closed: true, fill: navy, stroke: none)
  // 左前臂（肤色）
  let larm = ((8, 70), (90, 55), (140, 90), (150, 180), (120, 260), (60, 310), (8, 320))
  let ps-la = ()
  for p in sample(larm, sub: 4) { ps-la.push(P(p.at(0), p.at(1))) }
  draw.line(..ps-la, closed: true, fill: skin, stroke: none)
  // 右前臂（肤色）
  let rarm = ((560, 55), (620, 35), (720, 75), (790, 160), (770, 215), (700, 230), (640, 170), (590, 110))
  let ps-ra = ()
  for p in sample(rarm, sub: 4) { ps-ra.push(P(p.at(0), p.at(1))) }
  draw.line(..ps-ra, closed: true, fill: skin, stroke: none)
  // 减速器本体（自左上到右下的长条组件）：方向 (0.95, 0.312)，半宽约 24 px
  // 暗色内槽
  draw.line(P(128, 56), P(700, 244), P(690, 296), P(118, 108), closed: true, fill: rgb("#2c2c30"), stroke: none)
  // 上下两条金属导轨
  draw.line(P(122, 49), P(694, 237), stroke: 4.4pt + metal)
  draw.line(P(124, 50), P(692, 236), stroke: 1.6pt + rgb("#eceeee"))
  draw.line(P(116, 100), P(688, 288), stroke: 4.4pt + metal)
  draw.line(P(118, 101), P(686, 287), stroke: 1.6pt + rgb("#eceeee"))
  // 电极小格（沿组件方向等距排列的两排暗色小方块）
  for k in range(0, 27) {
    let t = k / 26
    let cx = 136 + 548 * t
    let cy = 78 + 180 * t
    draw.line(P(cx - 4, cy - 7), P(cx + 4, cy - 10), stroke: 2.2pt + rgb("#8a8e90"))
    draw.line(P(cx - 4, cy + 7), P(cx + 4, cy + 4), stroke: 2.2pt + rgb("#8a8e90"))
  }
  // 左端板（亮灰）与右端接头
  draw.line(P(112, 42), P(140, 34), P(132, 118), P(104, 126), closed: true, fill: rgb("#b0b4b6"), stroke: rgb("#666") + 0.6pt)
  draw.line(P(664, 226), P(692, 216), P(684, 292), P(656, 302), closed: true, fill: rgb("#d6d6d6"), stroke: rgb("#888") + 0.6pt)
  // 白色手套：左手（下）与绕到组件上方的手指
  draw.circle(P(196, 252), radius: 62 * u * 1cm, fill: rgb("#f6f6f6"), stroke: rgb("#d8d8d8") + 0.8pt)
  draw.circle(P(155, 192), radius: 44 * u * 1cm, fill: rgb("#f6f6f6"), stroke: rgb("#d8d8d8") + 0.8pt)
  draw.circle(P(135, 88), radius: 40 * u * 1cm, fill: rgb("#f6f6f6"), stroke: rgb("#d8d8d8") + 0.8pt)
  draw.line(P(150, 140), P(175, 62), stroke: 9pt + rgb("#f6f6f6"))
  // 白色手套：右手
  draw.circle(P(722, 262), radius: 68 * u * 1cm, fill: rgb("#f6f6f6"), stroke: rgb("#d8d8d8") + 0.8pt)
  draw.line(P(662, 190), P(678, 232), stroke: 10pt + rgb("#f6f6f6"))

  // ============================================================
  // 二、左下实验装置示意（y 386..842）
  // ============================================================
  // 分子束轴线：从脉冲阀喷嘴经撇取器、沿减速器轴线到探测器
  draw.line(P(195, 715), P(810, 484), stroke: 1.3pt + dgrey)
  // --- 脉冲阀 ---
  // 阀体（浅灰圆柱，渐变示意）
  draw.rect(P(98, 694), P(182, 752), fill: rgb("#c8c8c8"), stroke: rgb("#888") + 0.7pt, radius: 14 * u * 1cm)
  draw.rect(P(140, 694), P(182, 752), fill: rgb("#9a9a9a"), stroke: none, radius: 10 * u * 1cm)
  draw.circle(P(104, 723), radius: 29 * u * 1cm, fill: rgb("#dcdcdc"), stroke: rgb("#888") + 0.7pt)
  // 喷嘴
  draw.rect(P(174, 713), P(201, 728), fill: rgb("#b8b8b8"), stroke: rgb("#777") + 0.7pt, radius: 4 * u * 1cm)
  // 上下两根手柄杆及端头
  draw.line(P(68, 672), P(136, 660), stroke: 4pt + rgb("#c0c0c0"))
  draw.line(P(136, 660), P(140, 696), stroke: 4pt + rgb("#c0c0c0"))
  draw.line(P(66, 752), P(136, 762), stroke: 4pt + rgb("#c0c0c0"))
  draw.line(P(136, 762), P(140, 742), stroke: 4pt + rgb("#c0c0c0"))
  draw.circle(P(62, 673), radius: 8 * u * 1cm, fill: rgb("#d0d0d0"), stroke: rgb("#888") + 0.7pt)
  draw.circle(P(60, 752), radius: 8 * u * 1cm, fill: rgb("#d0d0d0"), stroke: rgb("#888") + 0.7pt)
  draw.content(P(218, 782), text(size: 7pt)[pulsed valve])
  // --- 撇取器（锥形） ---
  let skim = ((208, 700), (232, 683), (236, 681), (236, 715), (232, 713))
  let ps-sk = ()
  for p in sample(skim, sub: 4) { ps-sk.push(P(p.at(0), p.at(1))) }
  draw.line(..ps-sk, closed: true, fill: rgb("#9a9a9a"), stroke: rgb("#666") + 0.7pt)
  draw.content(P(286, 721), text(size: 7pt)[skimmer])
  // --- Stark 减速器电极阵列 ---
  // 10 组电极：顶杆（左）、底杆（右）、倾斜横杆；沿束轴排列
  for i in range(0, 10) {
    let xi = 345 + 29.7 * i
    let yi = 690.5 - 0.3739 * (xi - 240)
    // 顶部电极杆
    let xt = xi
    draw.rect(P(xt - 5.5, yi - 68), P(xt + 5.5, yi + 4), fill: metal, stroke: metal-dark + 0.7pt, radius: 5 * u * 1cm)
    draw.rect(P(xt - 2.5, yi - 66), P(xt + 1.5, yi), fill: rgb("#e4e6e8"), stroke: none, radius: 2 * u * 1cm)
    // 底部电极杆
    let xb = xi + 17
    draw.rect(P(xb - 5.5, yi - 4), P(xb + 5.5, yi + 66), fill: metal, stroke: metal-dark + 0.7pt, radius: 5 * u * 1cm)
    draw.rect(P(xb - 2.5, yi), P(xb + 1.5, yi + 64), fill: rgb("#e4e6e8"), stroke: none, radius: 2 * u * 1cm)
    // 横杆（两根平行，稍向下倾斜）
    draw.line(P(xi - 22, yi - 7), P(xi + 24, yi + 5), stroke: 3.4pt + metal)
    draw.line(P(xi - 22, yi - 1), P(xi + 24, yi + 11), stroke: 3.4pt + rgb("#a9adb0"))
  }
  draw.content(P(371, 538), text(size: 7pt)[Stark decelerator])
  // --- 紫外激光器光束（粗灰条，自左上斜向右下） ---
  draw.line(P(20, 528), P(562, 808), stroke: 4.2pt + rgb("#767676"))
  draw.line(P(20, 528), P(562, 808), stroke: 2.4pt + rgb("#b4b4b4"))
  draw.content(P(586, 736), text(size: 7pt)[UV laser beam])
  // --- 探测器：灰色斜置板 + 出射电子箭头与 e⁻ 标注 ---
  draw.line(P(777, 440), P(840, 462), P(842, 508), P(780, 493), closed: true, fill: rgb("#b8b8b8"), stroke: rgb("#666") + 0.8pt)
  draw.line(P(840, 462), P(851, 470), P(851, 514), P(842, 508), closed: true, fill: rgb("#8a8a8a"), stroke: rgb("#666") + 0.8pt)
  // 减速器末端灰色圆柱（探测器左侧）
  draw.circle(P(700, 458), radius: 10 * u * 1cm, fill: rgb("#8a8a8a"), stroke: none)
  draw.circle(P(716, 470), radius: 11 * u * 1cm, fill: rgb("#7a7a7a"), stroke: none)
  // 电子箭头（两支黑色粗箭头，指向左上方 e⁻ 标注）
  draw.line(P(802, 470), P(762, 479), stroke: 2.0pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(806, 482), P(760, 491), stroke: 2.0pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(763, 466), text(size: 7pt)[e#super[−]])
  draw.content(P(763, 509), text(size: 7pt)[e#super[−]])
  draw.content(P(732, 402), text(size: 7pt)[detector])

  // ============================================================
  // 三、右侧：电极极性、电力线与势能曲线
  // ============================================================
  let circle(x, y) = draw.circle(P(x, y), radius: 22.5 * u * 1cm, fill: white, stroke: rgb("#7a7a7a") + 1.2pt)
  // 接地符号：lead-from（连接圆边）至第一横条；三横条宽度 40/20/10，朝向由 dir 决定
  let ground-sym(x, y-start, y-long, y-mid, y-short) = {
    draw.line(P(x, y-start), P(x, y-long), stroke: 1.0pt + ink)
    draw.line(P(x - 20, y-long), P(x + 20, y-long), stroke: 1.1pt + ink)
    draw.line(P(x - 10, y-mid), P(x + 10, y-mid), stroke: 1.1pt + ink)
    draw.line(P(x - 5, y-short), P(x + 5, y-short), stroke: 1.1pt + ink)
  }
  // 高压一列的场线：左右各三条嵌套“C”形弧（开口朝向电极），以及两圆之间竖直红线
  // 弧的半宽依次为 27、59、88 px（相对电极中心），端点高度按原图实测
  let hv-field(x, yu, yl) = {
    // 中央竖直红线
    draw.line(P(x, yu + 21), P(x, yl - 26), stroke: 2.4pt + red)
    for s in (-1, 1) {
      // 内弧
      let inner = (
        (x + s * 16, yu + 25.5), (x + s * 22, yu + 29), (x + s * 26, yu + 36),
        (x + s * 27, yu + 45), (x + s * 27, yu + 52), (x + s * 26, yu + 61),
        (x + s * 22, yu + 68), (x + s * 16, yu + 70.5),
      )
      // 中弧
      let middle = (
        (x + s * 27, yu + 9.5), (x + s * 38, yu + 12), (x + s * 48, yu + 18),
        (x + s * 56, yu + 27), (x + s * 59, yu + 40), (x + s * 59, yu + 56),
        (x + s * 56, yu + 68), (x + s * 48, yu + 79), (x + s * 38, yu + 84),
        (x + s * 27, yu + 86),
      )
      // 外弧
      let outer = (
        (x + s * 30, yu + 6.5), (x + s * 58, yu + 6.5), (x + s * 70, yu + 9),
        (x + s * 78, yu + 15), (x + s * 84, yu + 22), (x + s * 87, yu + 32),
        (x + s * 88, yu + 48), (x + s * 87, yu + 62), (x + s * 84, yu + 72),
        (x + s * 78, yu + 80), (x + s * 70, yu + 86), (x + s * 58, yu + 89),
        (x + s * 30, yu + 89),
      )
      for arc in (inner, middle, outer) {
        let pa = ()
        for p in sample(arc, sub: 6) { pa.push(P(p.at(0), p.at(1))) }
        draw.line(..pa, stroke: (paint: redline, thickness: 1.3pt))
      }
    }
  }

  // ---------- 上组（面板 1）：ground, HV, ground, HV ----------
  let yua = 78.5
  let yla = 174
  // 1) ground @ 987
  circle(987, yua)
  circle(987, yla)
  ground-sym(987, 56, 34, 29, 24)
  ground-sym(987, 196.5, 218, 224, 230)
  // 2) HV @ 1115
  circle(1115, yua)
  circle(1115, yla)
  draw.line(P(1115, 56), P(1115, 27), stroke: 1.1pt + ink)
  draw.content(P(1115, 18), text(size: 7.5pt)[HV])
  draw.line(P(1115, 196.5), P(1115, 232), stroke: 1.1pt + ink)
  draw.content(P(1112, 241), text(size: 7.5pt)[−HV])
  hv-field(1115, yua, yla)
  // 3) ground @ 1243.5
  circle(1243.5, yua)
  circle(1243.5, yla)
  ground-sym(1243.5, 56, 34, 29, 24)
  ground-sym(1243.5, 196.5, 218, 224, 230)
  // 4) HV @ 1372
  circle(1372, yua)
  circle(1372, yla)
  draw.line(P(1372, 56), P(1372, 27), stroke: 1.1pt + ink)
  draw.content(P(1372, 18), text(size: 7.5pt)[HV])
  draw.line(P(1372, 196.5), P(1372, 232), stroke: 1.1pt + ink)
  draw.content(P(1369, 241), text(size: 7.5pt)[−HV])
  hv-field(1372, yua, yla)
  // 左侧边缘：上一列 HV 电极的右侧残余场线（开口向左的嵌套弧）
  let edge-top = (
    ((900, 86), (915, 86), (928, 90), (935, 96), (940, 104), (943, 114), (943, 126), (943, 138), (940, 148), (935, 154), (928, 160), (915, 164), (900, 167)),
    ((887, 95), (904, 95), (912, 100), (917, 110), (919, 126), (917, 142), (912, 152), (904, 157), (887, 157)),
    ((887, 104), (895, 106), (900, 112), (903, 120), (903, 126), (903, 132), (900, 140), (895, 146), (887, 148)),
  )
  for arc in edge-top {
    let pa = ()
    for p in sample(arc, sub: 6) { pa.push(P(p.at(0), p.at(1))) }
    draw.line(..pa, stroke: (paint: redline, thickness: 1.3pt))
  }
  // 黄色 NO 分子与蓝色箭头
  draw.circle(P(1003, 118), radius: 6 * u * 1cm, fill: rgb("#f7e85a"), stroke: rgb("#3a6a2a") + 0.9pt)
  draw.circle(P(1013, 135), radius: 6 * u * 1cm, fill: rgb("#f7e85a"), stroke: rgb("#3a6a2a") + 0.9pt)
  draw.line(P(1005, 131), P(1078, 125), stroke: 2.2pt + blue, mark: (end: "stealth", fill: blue, scale: 0.75))

  // ---------- 下组（面板 2）：HV, ground, HV, ground ----------
  let yub = 519.5
  let ylb = 613.5
  // 1) HV @ 986
  circle(986, yub)
  circle(986, ylb)
  draw.line(P(986, 497.5), P(986, 479), stroke: 1.1pt + ink)
  draw.content(P(986, 468), text(size: 7.5pt)[HV])
  draw.line(P(986, 635.5), P(986, 647), stroke: 1.1pt + ink)
  draw.content(P(983, 663), text(size: 7.5pt)[−HV])
  hv-field(986, yub, ylb)
  // 2) ground @ 1113
  circle(1113, yub)
  circle(1113, ylb)
  ground-sym(1113, 497.5, 469, 463, 457)
  ground-sym(1113, 635.5, 675, 681, 687)
  // 3) HV @ 1241
  circle(1241, yub)
  circle(1241, ylb)
  draw.line(P(1241, 497.5), P(1241, 479), stroke: 1.1pt + ink)
  draw.content(P(1241, 468), text(size: 7.5pt)[HV])
  draw.line(P(1241, 635.5), P(1241, 647), stroke: 1.1pt + ink)
  draw.content(P(1238, 663), text(size: 7.5pt)[−HV])
  hv-field(1241, yub, ylb)
  // 4) ground @ 1369.5
  circle(1369.5, yub)
  circle(1369.5, ylb)
  ground-sym(1369.5, 497.5, 469, 463, 457)
  ground-sym(1369.5, 635.5, 675, 681, 687)
  // 右侧边缘残余弧（下一列 HV 的左侧弧）
  let edge-bot2 = (
    ((1428, 527), (1415, 530), (1407, 542), (1405, 566.5), (1407, 590), (1415, 602), (1428, 605)),
    ((1448, 536), (1442, 539), (1439, 552), (1439, 566.5), (1439, 581), (1442, 594), (1448, 597)),
  )
  for arc in edge-bot2 {
    let pa = ()
    for p in sample(arc, sub: 6) { pa.push(P(p.at(0), p.at(1))) }
    draw.line(..pa, stroke: (paint: redline, thickness: 1.3pt))
  }
  // 黄色 NO 分子与蓝色箭头
  draw.circle(P(1100.5, 557), radius: 6 * u * 1cm, fill: rgb("#f7e85a"), stroke: rgb("#3a6a2a") + 0.9pt)
  draw.circle(P(1110, 574), radius: 6 * u * 1cm, fill: rgb("#f7e85a"), stroke: rgb("#3a6a2a") + 0.9pt)
  draw.line(P(1104, 566), P(1140, 561), stroke: 2.2pt + blue, mark: (end: "stealth", fill: blue, scale: 0.75))

  // ---------- 势能曲线 ----------
  let pt = ()
  for p in sample(pot-top, sub: 8) { pt.push(P(p.at(0), p.at(1))) }
  draw.line(..pt, stroke: 1.4pt + red)
  let pb = ()
  for p in sample(pot-bot, sub: 8) { pb.push(P(p.at(0), p.at(1))) }
  draw.line(..pb, stroke: 1.4pt + red)
  // 旋转的“potential energy”标注（自下而上，位于各曲线左端）
  draw.content(P(910, 362), text(size: 9.5pt, rotate(-90deg, reflow: true)[potential energy]))
  draw.content(P(910, 686), text(size: 9.5pt, rotate(-90deg, reflow: true)[potential energy]))
})
