// =====================================================================
// 图 5.55 —— 不同多级分离网络的确定性全局优化（左）
//            在参数区域 A 得到相同最优多级构型（右）
// 原图：work/scratch/audit/p480_rot.png（原书 p.444，旋转后）
//
// 左侧：分离过程基本单元（膜分离 + 混合/溶解/结晶/分离 + 温度–组成相图）；
// 中部：1 级、2 级、3 级逆流分离网络结构及其流股定义；
// 右上：微分分布系数 k_diff 与归一化进料组成 z̄_norm 的参数区域图
//       （区域 A 及 1-1st … 3-3rd 各构型最优区，色标为相对结晶能效）；
// 右下：全局优化得到的三级分离网络。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1400
#let H = 760
#let u = 18 / W
#set page(width: 18cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let grey = rgb("#8A8A8A")
#let light = rgb("#D8D8D8")
#let c1 = rgb("#B56A64") // 深红（高能效区）
#let c2 = rgb("#C9A47A") // 棕黄
#let c3 = rgb("#D7C98A") // 浅黄
#let c4 = rgb("#DDE3B8") // 浅绿

#let thin = stroke(paint: ink, thickness: 0.55pt)
#let mid = stroke(paint: ink, thickness: 0.8pt)
#let bold = stroke(paint: ink, thickness: 1.25pt)
#let faint = stroke(paint: grey, thickness: 0.5pt)

// 小箭头
#let arrow(a, b, s: thin) = {
  draw.line(a, b, stroke: s)
  let dx = (b.at(0) - a.at(0))
  let dy = (b.at(1) - a.at(1))
  let l = calc.sqrt(dx * dx + dy * dy)
  if l > 0 {
    let ux = dx / l
    let uy = dy / l
    let hl = 6 * u
    draw.line(b, (b.at(0) - hl * ux + hl * 0.45 * uy, b.at(1) - hl * uy - hl * 0.45 * ux), stroke: s)
    draw.line(b, (b.at(0) - hl * ux - hl * 0.45 * uy, b.at(1) - hl * uy + hl * 0.45 * ux), stroke: s)
  }
}

// 分离级方框（带内部虚线）
#let stage(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), stroke: bold)
  draw.line(P(x + 6, y + h * 0.62), P(x + w - 6, y + h * 0.62), stroke: faint)
}

#canvas({
  // ================= 左侧：基本单元与相图 =================
  draw.rect(P(20, 30), P(640, 725), radius: 14 * u, stroke: thin)

  // 膜分离模块
  draw.line(P(70, 80), P(600, 80), stroke: thin)
  draw.rect(P(70, 80), P(600, 230), stroke: thin)
  // 膜（灰色带）与向下渗透箭头
  draw.rect(P(120, 120), P(470, 175), fill: rgb("#C8C8C8"), stroke: none)
  for i in range(8) {
    let x = 150 + i * 40
    draw.line(P(x, 150), P(x, 200), stroke: thin)
    draw.line(P(x - 4, 194), P(x, 200), stroke: thin)
    draw.line(P(x + 4, 194), P(x, 200), stroke: thin)
  }
  draw.content(P(80, 155), anchor: "east", text(fill: ink)[进料])
  arrow(P(78, 155), P(115, 155))
  draw.content(P(540, 150), anchor: "west", text(fill: ink)[截留液])
  arrow(P(470, 150), P(535, 150))
  draw.content(P(540, 210), anchor: "west", text(fill: ink)[渗透液])
  arrow(P(470, 205), P(535, 205))
  // retentate impurity（上方回流箭头）与 permeate impurity（下方）
  // 标签位于箭线正上方（原图如此），避免文字被线穿过
  draw.content(P(270, 88), anchor: "center", text(fill: ink)[截留液杂质])
  arrow(P(420, 100), P(110, 100))
  let zl = P(90, 100)
  draw.content(P(300, 216), anchor: "center", text(fill: ink)[渗透液杂质])
  arrow(P(120, 228), P(520, 228))
  // z 标注（置于箭线上方）
  draw.content(P(470, 108), anchor: "west", text(style: "italic")[z])
  draw.content(P(520, 216), anchor: "west", text(style: "italic")[z])

  // 四个操作单元：混合、溶解、结晶、分离
  let xs = (110, 270, 430, 578)
  let names = ([混合], [溶解], [结晶], [分离])
  let feeds = ([晶体], [液体溶剂], [溶剂], [液晶])
  for i in range(4) {
    let x = xs.at(i)
    // 容器（原图为带液体的圆底烧杯：内部填灰表示液相，点状小圆表示晶体）
    draw.rect(P(x - 45, 315), P(x + 45, 385), radius: 6 * u, fill: white, stroke: mid)
    // 液相：混合/结晶/分离后半满，溶解近满
    let lvl = if i == 1 { 322 } else { 340 }
    draw.rect(P(x - 44, lvl), P(x + 44, 384), radius: 4 * u, fill: rgb("#A9A9A9"), stroke: none)
    // 搅拌桨（原图为小领结形，位于液面下）
    draw.line(P(x, 300), P(x, 362), stroke: thin)
    draw.line(P(x - 9, 352), P(x + 9, 362), P(x - 9, 372), close: true, fill: white, stroke: thin)
    draw.line(P(x + 9, 352), P(x - 9, 362), P(x + 9, 372), close: true, fill: white, stroke: thin)
    // 晶体小圆点：混合（底部分散）、结晶（上下分散）、分离（上层聚集）
    let dots = if i == 0 { ((x - 26, 366), (x - 8, 374), (x + 14, 368), (x + 28, 376)) }
      else if i == 2 { ((x - 24, 350), (x - 2, 368), (x + 18, 352), (x + 26, 374), (x - 12, 380)) }
      else if i == 3 { ((x - 26, 330), (x - 8, 334), (x + 12, 328), (x + 28, 336)) }
      else { () }
    for (dx, dy) in dots {
      draw.circle(P(dx, dy), radius: 2.3 * u, fill: white, stroke: thin)
    }
    // 进料箭头与标签
    draw.content(P(x, 278), anchor: "south", text(fill: ink)[#feeds.at(i)])
    arrow(P(x, 282), P(x, 310))
    // 名称
    draw.content(P(x, 400), anchor: "north", text(fill: ink)[#names.at(i)])
  }
  // 工序间连接
  for i in range(3) {
    arrow(P(xs.at(i) + 48, 350), P(xs.at(i + 1) - 48, 350), s: thin)
  }

  // 温度–组成相图
  draw.rect(P(110, 455), P(600, 690), stroke: thin)
  draw.line(P(160, 660), P(520, 660), stroke: mid)
  draw.line(P(160, 660), P(160, 490), stroke: mid)
  draw.content(P(170, 510), anchor: "west", text(fill: ink)[#rotate(-90deg, reflow: true)[温度]])
  draw.content(P(350, 690), anchor: "south", text(fill: ink)[成分])
  draw.content(P(170, 680), anchor: "north", text(fill: ink)[B])
  draw.content(P(520, 680), anchor: "north", text(fill: ink)[A])
  // 相界曲线（原图：左右两条液相线在上方汇合于顶点，下方以水平共晶线封闭，
  // 右侧另有虚线分界线；标注 1（顶点）、2（左支，箭头指向上）、3（右虚线，箭头指向上））
  draw.line(P(175, 630), P(220, 560), P(270, 520), P(320, 505), P(360, 520), P(400, 555), P(440, 610), P(510, 650), stroke: thin)
  draw.line(P(200, 600), P(250, 545), P(300, 520), P(340, 525), P(390, 570), P(440, 635), P(490, 655), stroke: thin)
  draw.line(P(240, 610), P(300, 570), P(350, 560), P(420, 600), P(470, 645), stroke: thin)
  // 虚线分界（自顶点右下方斜向右下）与共晶水平线
  let dl = (P(345, 520), P(390, 560), P(430, 610), P(470, 650))
  for k in range(0, 3) {
    draw.line(dl.at(k), dl.at(k + 1), stroke: (paint: ink, thickness: 0.55pt, dash: (3pt, 2pt)))
  }
  draw.line(P(185, 655), P(485, 650), stroke: thin)
  // 标注 1、2、3 及指示箭头（原图数字旁均有短箭头指向对应相界）
  draw.content(P(372, 530), anchor: "west", text(fill: ink)[1])
  arrow(P(370, 535), P(358, 522))
  draw.content(P(310, 580), anchor: "west", text(fill: ink)[2])
  arrow(P(316, 578), P(292, 550))
  draw.content(P(408, 575), anchor: "west", text(fill: ink)[3])
  arrow(P(412, 575), P(420, 592))
  draw.content(P(470, 648), anchor: "west", text(fill: ink)[solid])

  // 放大引线：从左侧相图/单元指向中部各级网络
  draw.line(P(640, 140), P(675, 110), stroke: faint)
  draw.line(P(640, 300), P(675, 300), stroke: faint)
  draw.line(P(640, 520), P(675, 530), stroke: faint)

  // ================= 中部：1/2/3 级分离网络 =================
  // n = 1
  draw.rect(P(670, 50), P(900, 190), radius: 8 * u, stroke: thin)
  stage(730, 88, 130, 56)
  draw.content(P(700, 100), anchor: "east", text(fill: ink)[#text(style: "italic")[F], #text(style: "italic")[z]])
  arrow(P(705, 118), P(730, 118))
  draw.content(P(815, 82), anchor: "south", text(fill: ink)[#text(style: "italic")[V], #text(style: "italic")[y]])
  arrow(P(772, 86), P(772, 64))
  draw.content(P(800, 160), anchor: "north", text(fill: ink)[#text(style: "italic")[n]=1])
  draw.content(P(860, 160), anchor: "west", text(fill: ink)[#text(style: "italic")[L], #text(style: "italic")[x]])
  arrow(P(860, 145), P(860, 165))

  // 多级逆流级联（原图为一个大框内 3 级斜向排列的级，分别标注 n=1、n=2、n=3；
  // 左侧 F̄/z̄ 总管分三支进入每一级；顶级 V̄/ȳ 上升、底级 L̄/x̄ 下降；
  // 右侧为级间逆流回流线，箭头向左进入第 2、3 级）
  draw.rect(P(670, 215), P(900, 680), radius: 8 * u, stroke: thin)
  // 三级位置（自右上向左下斜排，全部位于大框内部）
  let stg = ((740, 250), (705, 350), (670, 450))
  for (sx, sy) in stg {
    stage(sx, sy, 82, 42)
  }
  // F̄/z̄ 总管与三支进料箭头
  draw.content(P(608, 370), anchor: "east", text(fill: ink)[#overline[#text(style: "italic")[F]], #overline[#text(style: "italic")[z]]])
  arrow(P(612, 370), P(636, 370))
  draw.line(P(636, 270), P(636, 470), stroke: thin)
  for (sx, sy) in stg {
    let my = sy + 21
    draw.line(P(636, my), P(sx - 9, my), stroke: thin)
    arrow(P(sx - 12, my), P(sx, my))
  }
  // 级名标注（原图位于各级上方偏右）
  draw.content(P(814, 240), anchor: "south", text(fill: ink)[#text(style: "italic")[n]=1])
  draw.content(P(779, 340), anchor: "south", text(fill: ink)[#text(style: "italic")[n]=2])
  draw.content(P(744, 440), anchor: "south", text(fill: ink)[#text(style: "italic")[n]=3])
  // 顶级气相出口 V̄/ȳ（向上箭头，位于第 1 级顶边左侧；标签在其右侧，避免与 n=1 相压）
  draw.content(P(766, 240), anchor: "south", text(fill: ink)[#overline[#text(style: "italic")[V]], #overline[#text(style: "italic")[y]]])
  arrow(P(752, 250), P(752, 222))
  draw.circle(P(752, 271), radius: 2.5 * u, fill: ink)
  // 底级液相出口 L̄/x̄（向下箭头，出口处有实心节点）
  draw.circle(P(711, 496), radius: 2.5 * u, fill: ink)
  arrow(P(711, 500), P(711, 540))
  draw.content(P(724, 530), anchor: "west", text(fill: ink)[#overline[#text(style: "italic")[L]], #overline[#text(style: "italic")[x]]])
  // 右侧级间回流竖线：箭头向左进入第 2、3 级右侧
  draw.line(P(822, 271), P(872, 271), P(872, 471), stroke: thin)
  arrow(P(862, 371), P(790, 371))
  arrow(P(862, 471), P(755, 471))
  draw.line(P(872, 471), P(872, 500), stroke: thin)

  // ================= 右上：参数区域图 =================
  draw.rect(P(920, 30), P(1380, 360), radius: 10 * u, stroke: thin)
  // 坐标框
  let gx0 = 980
  let gx1 = 1250
  let gy0 = 320 // y=0
  let gy1 = 70  // y=1
  draw.rect(P(gx0, gy1), P(gx1, gy0), stroke: mid)
  for t in (0, 0.1, 0.2, 0.3, 0.4, 0.5) {
    let x = gx0 + t / 0.5 * (gx1 - gx0)
    draw.line(P(x, gy0), P(x, gy0 + 7), stroke: thin)
    draw.content(P(x, gy0 + 14), anchor: "north", text(size: 6.5pt)[#t])
  }
  for t in (0, 0.2, 0.4, 0.6, 0.8, 1) {
    let y = gy0 - t * (gy0 - gy1)
    draw.line(P(gx0, y), P(gx0 - 7, y), stroke: thin)
    draw.content(P(gx0 - 12, y), anchor: "east", text(size: 6.5pt)[#t])
  }
  draw.content(P((gx0 + gx1) / 2, gy0 + 42), anchor: "north",
    text(size: 7pt)[differential distribution coefficient #text(style: "italic")[k]#sub[差分] / 1])
  draw.content(P(gx0 - 55, (gy0 + gy1) / 2), anchor: "center",
    text(size: 6.6pt)[#rotate(-90deg, reflow: true)[normalized feed composition #text(style: "italic")[z̄]#sub[范数] / 1]])

  // 各最优构型区域（弯曲色带，示意）
  let bands = (
    (rgb("#A8524D"), ((0.015, 0.90), (0.045, 0.68), (0.085, 0.46), (0.135, 0.30), (0.185, 0.20))),
    (c2, ((0.11, 0.92), (0.15, 0.78), (0.20, 0.60), (0.26, 0.42), (0.33, 0.28))),
    (c3, ((0.20, 0.92), (0.25, 0.78), (0.31, 0.62), (0.37, 0.46), (0.44, 0.34))),
    (c4, ((0.28, 0.88), (0.34, 0.74), (0.40, 0.58), (0.44, 0.44), (0.49, 0.36))),
  )
  // 使用细窄色块近似等高能效带
  for (col, pts) in bands {
    let pp = pts.map(((t, z)) => P(gx0 + t / 0.5 * (gx1 - gx0), gy0 - z * (gy0 - gy1)))
    draw.line(..pp, stroke: stroke(paint: col, thickness: 7pt))
  }
  // 区域标注
  draw.content(P(1020, 145), anchor: "west", text(size: 7.5pt)[A])
  draw.content(P(1068, 92), anchor: "west", text(size: 6pt)[2-2nd])
  draw.content(P(1175, 90), anchor: "west", text(size: 6pt)[3-3rd])
  draw.content(P(1010, 280), anchor: "west", text(size: 6pt)[1-1st])
  draw.content(P(1110, 250), anchor: "west", text(size: 6pt)[2-1st])
  draw.content(P(1190, 225), anchor: "west", text(size: 6pt)[3-2nd])
  draw.content(P(1230, 240), anchor: "west", text(size: 6pt)[3-1st])

  // 色标（右）
  let cby0 = 70
  let cby1 = 300
  let n = 14
  for i in range(n) {
    let t = i / (n - 1)
    let col = rgb(int(calc.round(107 + 121 * t)), int(calc.round(43 + 189 * t)), int(calc.round(44 + 138 * t)))
    let ya = cby0 + t * (cby1 - cby0)
    let yb = cby0 + (t + 1 / n) * (cby1 - cby0)
    draw.rect(P(1272, ya), P(1284, yb), fill: col, stroke: none)
  }
  draw.rect(P(1272, cby0), P(1284, cby1), stroke: thin)
  for t in (0.6, 0.7, 0.8, 0.9, 1.0) {
    let y = cby1 - (t - 0.6) / 0.4 * (cby1 - cby0)
    draw.line(P(1284, y), P(1290, y), stroke: thin)
    draw.content(P(1294, y), anchor: "west", text(size: 6.5pt)[#t])
  }
  draw.content(P(1320, (cby0 + cby1) / 2), anchor: "center",
    text(size: 6.5pt)[#rotate(-90deg, reflow: true)[相对结晶功耗/ 1]])

  // ================= 右下：最优三级网络 =================
  draw.rect(P(920, 400), P(1380, 690), radius: 10 * u, stroke: thin)
  let bx = (965, 1095, 1225)
  for i in range(3) {
    stage(bx.at(i), 520, 90, 46)
  }
  // 主物料流（各级右侧向上，再向左回流）
  arrow(P(1055, 543), P(1095, 543))
  arrow(P(1185, 543), P(1225, 543))
  arrow(P(1315, 530), P(1350, 530))
  // 顶部回流管
  draw.line(P(1315, 480), P(982, 480), stroke: thin)
  arrow(P(982, 480), P(982, 520), s: thin)
  arrow(P(1095, 480), P(1095, 520), s: thin)
  // 中间进料
  arrow(P(1140, 600), P(1140, 566))
  // 左侧进料
  arrow(P(935, 543), P(965, 543))
  // 底部液相出料
  draw.line(P(1315, 556), P(1350, 556), stroke: thin)
  draw.line(P(1350, 480), P(1350, 556), stroke: thin)
})
