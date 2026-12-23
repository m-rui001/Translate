// =====================================================================
// 图 3.67 —— 带夹套搅拌釜 + 摄像观测系统的实验装置示意
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_67.png（772×821 px）
//
// 组成：
//   * 搅拌釜：外壁（夹套）与内壁、顶部法兰板、两侧挡板、蓝色液相、
//     搅拌轴 + 双叶片搅拌桨、液面高度符号；
//   * 进料罐 4（黄色液体）经管 1 通入釜内；
//   * 釜顶法兰（3）内的搅拌轴、探入液相的观测管（7）与“体内观测”标注；
//   * 光学系统：摄像机、触发器、闪光灯、PC（主机 + 显示器）；
//   * 测量点：5 = QI（釜壁接口），6 = TI（釜壁接口），2 = 底部阀门。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 772 : 821，宽 16 cm
#let u = 16 / 772
#set page(width: 16cm, height: 821 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-blue = rgb("#0EAEE5") // 釜内液相（蓝）
#let c-yel  = rgb("#FDBD29") // 进料罐内液体（黄）
#let c-ink  = rgb("#1A1A1A") // 轮廓 / 文字
#let c-dash = rgb("#6F6D6E") // 信号虚线（灰）

// 线型
#let ln = stroke(paint: c-ink, thickness: 1.1pt, join: "round")
#let thin = stroke(paint: c-ink, thickness: 0.9pt, join: "round")
#let dsh = stroke(paint: c-dash, thickness: 0.8pt, dash: (3pt, 3pt), cap: "butt")

// 文字
#let T(x, y, body, sz: 10pt, bold: true) = {
  draw.content(P(x, y), text(size: sz, weight: if bold { "bold" } else { "regular" }, fill: c-ink, body), anchor: "center")
}

// 折线
#let pline(pts, st: ln) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)

// 矩形（像素坐标）
#let box(x0, y0, x1, y1, st: ln, fill: none) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st)

// 虚线折线：把每段按 8 px 实 / 8 px 空手工划段（便于控制虚线外观）
#let dashed(pts) = {
  let segs = ()
  for i in range(0, pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let n = int(calc.ceil(len / 12))
    for j in range(0, n) {
      let t0 = (j * 1.0) / n
      let t1 = (j + 0.55) / n
      draw.line(P(a.at(0) + dx * t0, a.at(1) + dy * t0), P(a.at(0) + dx * t1, a.at(1) + dy * t1), stroke: dsh)
    }
  }
}

// 箭头（open 箭头，两条斜线）：tip = 箭头尖，dir 为单位方向
#let arrow-tip(tip, dx, dy, hl: 16, hw: 7) = {
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (px, py) = (-uy, ux)
  let bx = tip.at(0) - ux * hl
  let by = tip.at(1) - uy * hl
  draw.line(P(bx + px * hw, by + py * hw), P(tip.at(0), tip.at(1)), P(bx - px * hw, by - py * hw), stroke: ln)
}

#canvas({
  // -------------------------------------------------------------------
  // 一、搅拌釜主体
  // -------------------------------------------------------------------
  // 釜内液相（蓝）：直壁部分 + 底部半椭圆（中心 (246,700)，rx=161，ry=80）
  draw.rect(P(85, 367), P(407, 700), fill: c-blue, stroke: none)
  draw.arc(P(85, 700), start: 180deg, stop: 360deg, radius: (161 * u, 80 * u), fill: c-blue, stroke: none)

  // 内壁 x=84 / 407：自顶板 (y=264) 至 y=700，再接底部半椭圆弧
  draw.line(P(84, 264), P(84, 700), stroke: ln)
  draw.line(P(407, 264), P(407, 700), stroke: ln)
  draw.arc(P(84, 700), start: 180deg, stop: 360deg, radius: (161 * u, 80 * u), stroke: ln)

  // 外壁（夹套）x=66 / 426：自 y=307 至 y=700，再接底部半椭圆弧（中心 (246,700)，rx=180，ry=99）
  draw.line(P(66, 307), P(66, 700), stroke: ln)
  draw.line(P(426, 307), P(426, 700), stroke: ln)
  draw.arc(P(66, 700), start: 180deg, stop: 360deg, radius: (180 * u, 99 * u), stroke: ln)

  // 顶部法兰板 y=264：左平台 (34,84)、中段（让开搅拌轴与观测管）、右平台 (407,463)
  pline(((34, 264), (241, 264)))
  pline(((255, 264), (330, 264)))
  pline(((348, 264), (463, 264)))
  // 两侧平台外缘与底边
  pline(((34, 264), (34, 307), (84, 307)))
  pline(((463, 264), (463, 307), (407, 307)))

  // 挡板（白色矩形，覆盖在蓝色液相之上）
  box(92, 387, 111, 691, fill: white)
  box(380, 387, 399, 691, fill: white)

  // 液面高度符号：倒三角 + 三条短横线（位于蓝色液面下方）
  draw.line(..((181, 341), (199, 341), (190, 356)).map(p => P(p.at(0), p.at(1))), close: true, stroke: thin)
  for dy in (366, 376, 386) {
    draw.line(P(182, dy), P(198, dy), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  }

  // -------------------------------------------------------------------
  // 二、进料罐 4 与进料管 1
  // -------------------------------------------------------------------
  // 罐体外形：细颈 (140..156, y=146) → 圆肩 → 直壁 (x=114/183, y=166..230) → 半椭圆底 (y=230..252)
  // 先铺黄色液体（液面 y=184）
  draw.rect(P(114, 184), P(183, 230), fill: c-yel, stroke: none)
  draw.arc(P(114, 230), start: 180deg, stop: 360deg, radius: (34.5 * u, 22 * u), fill: c-yel, stroke: none)
  // 罐体轮廓
  pline(((114, 166), (114, 230)))
  pline(((183, 166), (183, 230)))
  draw.line(P(114, 230), P(183, 230), stroke: none)
  draw.arc(P(114, 230), start: 180deg, stop: 360deg, radius: (34.5 * u, 22 * u), stroke: ln)
  draw.line(P(114, 166), P(114, 230), stroke: ln)
  draw.line(P(183, 166), P(183, 230), stroke: ln)
  // 圆肩：左 (114,166)→(136,146)，右 (160,146)→(183,166)
  draw.bezier(P(114, 166), P(136, 146), P(114, 152), P(124, 146), stroke: ln)
  draw.bezier(P(160, 146), P(183, 166), P(174, 146), P(183, 152), stroke: ln)
  draw.line(P(136, 146), P(160, 146), stroke: ln)
  // 罐内液面线（黄色顶部）与液位符号
  draw.line(P(115, 184), P(182, 184), stroke: stroke(paint: c-ink, thickness: 0.8pt))
  draw.line(..((141, 180), (151, 180), (146, 188)).map(p => P(p.at(0), p.at(1))), close: true, stroke: thin)
  for dy in (193, 199, 205) {
    draw.line(P(142, dy), P(150, dy), stroke: thin)
  }
  T(148, 212, sz: 9.5pt)[4]

  // 进料管：自罐底 (148,252) 竖直向下穿过顶板，伸入液面以下至 y=398
  draw.line(P(148, 252), P(148, 398), stroke: ln)

  // 标签 1（左平台）
  T(101, 285, sz: 17pt)[1]

  // -------------------------------------------------------------------
  // 三、搅拌轴、法兰（3）与搅拌桨
  // -------------------------------------------------------------------
  // 顶部法兰箱 (230,193)-(268,255)
  box(230, 193, 268, 255, fill: white)
  T(248, 174, sz: 10pt)[3]
  // 搅拌轴（白色矩形 x=241..255，自法兰底 255 至桨毂 518）
  box(241, 255, 255, 518, fill: white)
  // 搅拌桨：左右矩形叶片 + 桨毂 + 支撑
  box(185, 517, 214, 532, fill: white)
  box(309, 517, 338, 532, fill: white)
  // 水平连接臂与轮毂
  box(214, 522, 241, 529, fill: white)
  box(255, 522, 309, 529, fill: white)
  box(228, 511, 240, 539, fill: white)
  box(255, 511, 268, 539, fill: white)
  // 叶片与轮毂之间的斜撑（上下各一条）
  draw.line(P(214, 522), P(228, 524), stroke: thin)
  draw.line(P(214, 529), P(228, 533), stroke: thin)
  draw.line(P(309, 522), P(268, 524), stroke: thin)
  draw.line(P(309, 529), P(268, 533), stroke: thin)

  // -------------------------------------------------------------------
  // 四、观测管 7（摄像机光路）与“体内观测”管
  // -------------------------------------------------------------------
  // 摄像机机箱 (308,20)-(372,134) 与下方小接头
  box(308, 33, 372, 134, fill: white)
  T(340, 87, sz: 5.5pt)[摄像机]
  box(326, 134, 352, 141, fill: white)
  // 相机下方直管（白色，穿过顶板伸入釜内，上段略宽，至 y=447 收窄）
  box(328, 141, 353, 447, fill: white)
  T(339, 207, sz: 16pt)[7]

  // 釜内悬垂观测管 (331,447)-(347,626)，底端开口
  box(331, 447, 347, 626, fill: white)
  draw.line(P(331, 626), P(336, 626), stroke: ln)
  draw.line(P(342, 626), P(347, 626), stroke: ln)
  // 标注“体内观测”
  T(343, 387, sz: 5pt)[体内观测]

  // -------------------------------------------------------------------
  // 五、光学与采集系统（右上方）
  // -------------------------------------------------------------------
  // 触发器箱 (461,65)-(556,107)；闪光箱 (461,137)-(556,179)
  box(461, 65, 556, 107, fill: white)
  T(508, 87, sz: 11pt)[触发器]
  box(461, 137, 556, 179, fill: white)
  T(508, 159, sz: 11pt)[闪光]

  // PC 主机 (631,82)-(665,162)（含电源符号）与显示器
  box(631, 82, 665, 162, fill: white)
  draw.circle(P(648, 139), radius: 7.5 * u, stroke: thin, fill: none)
  draw.line(P(648, 131.5), P(648, 139), stroke: thin)
  // 显示器：外框、内屏、底座
  box(669, 82, 758, 138, fill: white)
  box(679, 91, 748, 129, fill: white, st: thin)
  T(712, 112, sz: 9pt)[PC]
  box(701, 138, 721, 148, fill: white)
  box(682, 148, 752, 154, fill: white)

  // 信号虚线：
  // 1) 摄像机 → 顶部 → PC 显示器（自相机顶端向上至 y=13，右行至 x=715，下行指向显示器）
  dashed(((341, 33), (341, 13), (715, 13), (715, 72)))
  arrow-tip((715, 74), 0, 1, hl: 14, hw: 6)
  // 2) 触发器 → 摄像机（左向箭头）
  dashed(((461, 85), (377, 85)))
  arrow-tip((372, 85), -1, 0, hl: 14, hw: 6)
  // 3) 触发器 → 闪光（下向箭头）
  dashed(((510, 107), (510, 130)))
  arrow-tip((510, 135), 0, 1, hl: 14, hw: 6)
  // 4) 触发器 → PC 主机
  dashed(((556, 85), (591, 85), (591, 125), (631, 125)))
  // 5) 闪光 → 光路（左向虚线至相机光管右侧）
  dashed(((461, 160), (352, 160)))

  // -------------------------------------------------------------------
  // 六、测量点 5（QI）与 6（TI）及底部阀门 2
  // -------------------------------------------------------------------
  // QI 圆（中心 (482,536)，r=30），接釜壁引线
  draw.line(P(426, 536), P(452, 536), stroke: ln)
  draw.line(P(512, 536), P(522, 536), stroke: ln)
  draw.circle(P(482, 536), radius: 30 * u, stroke: ln, fill: white)
  T(482, 549, sz: 8pt)[QI]
  T(534, 544, sz: 10pt)[5]

  // TI 圆（中心 (482,626)，r=30）
  draw.line(P(426, 626), P(452, 626), stroke: ln)
  draw.line(P(512, 626), P(522, 626), stroke: ln)
  draw.circle(P(482, 626), radius: 30 * u, stroke: ln, fill: white)
  T(482, 632, sz: 8pt)[TI]
  T(535, 625, sz: 10pt)[6]

  // 底部阀门 2：圆 + 阀芯符号 + 接管
  draw.line(P(56, 679), P(84, 679), stroke: ln)
  draw.line(P(14, 679), P(40, 679), stroke: none)
  draw.circle(P(40, 680), radius: 27 * u, stroke: ln, fill: white)
  // 阀芯：两个相对的三角形构成的“蝴蝶结”
  draw.line(P(24, 663), P(24, 697), P(56, 680), close: true, stroke: thin)
  draw.line(P(56, 663), P(56, 697), P(24, 680), close: true, stroke: thin)
  T(40, 641, sz: 17pt)[2]
})
