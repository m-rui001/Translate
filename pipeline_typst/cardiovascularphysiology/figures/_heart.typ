// 心脏与大血管解剖示意图（先天性心脏病图 6.3 / 6.4 / 6.7 共用）
// 坐标以 fig6.7 的像素网格（870×1036，左上原点）为基准；各图用 P(x,y) 映射到页面。
// 颜色：体循环静脉与右心为棕褐色，主动脉与左心为暗红色，肺循环动脉为浅棕，外轮廓为浅灰。
#import "@preview/cetz:0.5.3": draw
#import draw: *

#let c-body = rgb("#dedede")
#let c-body-line = rgb("#bdbdbd")
#let c-right = rgb("#b08a5c")
#let c-right-line = rgb("#7c5a33")
#let c-left = rgb("#7b2c26")
#let c-left-line = rgb("#511a16")
#let c-pulm = rgb("#a8895c")
#let c-pulm-line = rgb("#7c5a33")
#let c-lumen = rgb("#cdbfb6")
#let c-lumen-r = rgb("#c9aca0")
#let c-white = rgb("#f2f2f2")

// 把一串 (x,y) 像素点映射到页面坐标
#let pp(P, pts) = pts.map(p => P(p.at(0), p.at(1)))


// Catmull-Rom 闭合样条加密，使心脏轮廓更圆滑
#let catmull(pts, n: 8) = {
  let m = pts.len()
  let out = ()
  for i in range(0, m) {
    let p0 = pts.at(calc.rem(i - 1 + m, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    for k in range(0, n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out
}

// 多边形填充 + 描边（闭合样条平滑）
#let poly(P, pts, fill: none, stroke: none, width: 1.2, smooth: true) = {
  let src = if smooth { catmull(pts) } else { pts }
  let q = pp(P, src)
  if fill != none {
    line(..q, close: true, fill: fill, stroke: (paint: fill, thickness: 0pt))
  }
  if stroke != none {
    line(..q, close: true, stroke: (paint: stroke, thickness: width))
  }
}

// 用多边形近似椭圆（避免依赖椭圆绘制 API）
#let ell-pts(cx, cy, rx, ry, n: 28) = range(0, n).map(i => {
  let a = 2 * calc.pi * i / n
  (cx + rx * calc.cos(a), cy + ry * calc.sin(a))
})
#let ell(P, cx, cy, rx, ry, fill: none, stroke: none, width: 1.2, n: 28) = {
  poly(P, ell-pts(cx, cy, rx, ry, n: n), fill: fill, stroke: stroke, width: width)
}

// 描边管状结构（用粗折线模拟）
#let tube(P, lw, pts, fill, stroke, width) = {
  let q = pp(P, pts)
  line(..q, stroke: (paint: fill, thickness: lw(width + 4)))
  line(..q, stroke: (paint: stroke, thickness: lw(width)))
}

// 绘制基础心脏与出入大血管
#let heart-base(P, lw: 1.2) = {
  // ---------- 1. 浅灰色心脏外轮廓 ----------
  let body = (
    (158, 510), (150, 610), (155, 710), (190, 780), (255, 830), (340, 862),
    (450, 880), (560, 888), (660, 878), (735, 845), (790, 790), (812, 710),
    (810, 620), (790, 545), (745, 495), (680, 470), (590, 465), (480, 478),
    (380, 488), (280, 500), (205, 505),
  )
  poly(P, body, fill: c-body, stroke: c-body-line, width: lw(1.2))

  // ---------- 2. 肺静脉与肺动脉的肺门分支（位于心脏后方） ----------
  // 右侧（图左侧）上支：肺动脉右支（浅棕），末端椭圆开口
  tube(P, lw, ((150, 268), (310, 275)), c-pulm, c-pulm-line, 46)
  ell(P, 148, 268, 13, 23, fill: c-lumen-r, stroke: c-pulm-line, width: lw(1.2))
  // 右侧上、下肺静脉（暗红）
  tube(P, lw, ((150, 352), (320, 380), (430, 430)), c-left, c-left-line, 38)
  ell(P, 148, 352, 12, 19, fill: c-lumen, stroke: c-left-line, width: lw(1.2))
  tube(P, lw, ((150, 428), (310, 470), (420, 510)), c-left, c-left-line, 36)
  ell(P, 148, 428, 12, 19, fill: c-lumen, stroke: c-left-line, width: lw(1.2))

  // 左侧（图右侧）肺静脉分支（暗红），末端淡色开口
  tube(P, lw, ((620, 430), (710, 392)), c-left, c-left-line, 42)
  ell(P, 716, 388, 12, 20, fill: c-lumen, stroke: c-left-line, width: lw(1.2))
  tube(P, lw, ((650, 520), (735, 470)), c-left, c-left-line, 38)
  ell(P, 742, 466, 12, 19, fill: c-lumen, stroke: c-left-line, width: lw(1.2))

  // ---------- 3. 主动脉与左心（暗红色） ----------
  // 主动脉升部、弓部与降部整体轮廓
  let aorta = (
    (330, 470), (300, 400), (295, 300), (305, 190), (340, 110), (395, 62),
    (455, 58), (510, 88), (560, 150), (600, 230), (640, 300), (650, 390),
    (640, 460), (600, 500), (520, 470), (430, 445), (370, 455),
  )
  poly(P, aorta, fill: c-left, stroke: c-left-line, width: lw(1.2))
  // 主动脉弓上三大分支（头臂干、左颈总、左锁骨下）
  tube(P, lw, ((342, 150), (338, 60)), c-left, c-left-line, 44)
  ell(P, 338, 55, 18, 12, fill: c-lumen, stroke: c-left-line, width: lw(1.2))
  tube(P, lw, ((420, 115), (420, 48)), c-left, c-left-line, 42)
  ell(P, 420, 44, 18, 11, fill: c-lumen, stroke: c-left-line, width: lw(1.2))
  tube(P, lw, ((495, 120), (505, 70)), c-left, c-left-line, 38)
  ell(P, 508, 66, 16, 11, fill: c-lumen, stroke: c-left-line, width: lw(1.2))
  // 降主动脉与髂动脉分叉
  tube(P, lw, ((610, 440), (610, 800), (600, 860)), c-left, c-left-line, 62)
  tube(P, lw, ((585, 865), (520, 945)), c-left, c-left-line, 42)
  ell(P, 514, 952, 16, 20, fill: c-lumen, stroke: c-left-line, width: lw(1.2))
  tube(P, lw, ((610, 865), (640, 950)), c-left, c-left-line, 42)
  ell(P, 646, 957, 16, 20, fill: c-lumen, stroke: c-left-line, width: lw(1.2))

  // 左心房、左心室（右侧暗红色团块）
  let lv = (
    (590, 455), (660, 455), (720, 500), (765, 560), (805, 635), (805, 700),
    (780, 745), (730, 760), (680, 740), (640, 690), (600, 630), (575, 560),
  )
  poly(P, lv, fill: c-left, stroke: c-left-line, width: lw(1.2))

  // ---------- 4. 体循环静脉与右心（棕褐色） ----------
  // 上腔静脉、右心房、下腔静脉与右心室轮廓
  let right = (
    (175, 92), (250, 92), (255, 260), (255, 440), (335, 475),
    (345, 560), (360, 640), (340, 700), (300, 735), (250, 735),
    (250, 885), (178, 885), (178, 735), (160, 690), (152, 600),
    (155, 520), (175, 460),
  )
  poly(P, right, fill: c-right, stroke: c-right-line, width: lw(1.2))
  // 上腔静脉上端开口
  ell(P, 212, 92, 38, 14, fill: c-lumen, stroke: c-right-line, width: lw(1.2))
  // 上腔静脉头臂分支小残端
  poly(P, ((248, 108), (300, 128), (292, 164), (250, 150)), fill: c-right, stroke: c-right-line, width: lw(1.2))
  ell(P, 296, 146, 15, 20, fill: c-lumen, stroke: c-right-line, width: lw(1.2))
  // 下腔静脉下端口
  ell(P, 214, 885, 38, 14, fill: c-lumen, stroke: c-right-line, width: lw(1.2))

  // 右心室心肌（中央棕褐色，底部锯齿状肌小梁）
  let rv = (
    (290, 550), (360, 500), (450, 495), (540, 510), (600, 560),
    (630, 640), (625, 720), (590, 780), (540, 805), (480, 795),
    (430, 810), (380, 795), (335, 780), (300, 745), (290, 670),
  )
  poly(P, rv, fill: c-right, stroke: c-right-line, width: lw(1.2))
  // 右心室底部锯齿（肌小梁）装饰
  let zz = ((430, 795), (445, 780), (460, 800), (477, 782), (494, 803), (512, 785),
            (530, 805), (548, 788), (566, 806), (585, 785), (605, 795))
  line(..pp(P, zz), stroke: (paint: c-right-line, thickness: lw(1.1)))

  // ---------- 5. 肺动脉干（浅棕，覆盖于主动脉与右心室前方） ----------
  let pa = (
    (430, 310), (468, 310), (462, 380), (470, 440), (462, 500),
    (425, 505), (415, 430), (410, 370),
  )
  poly(P, pa, fill: c-pulm, stroke: c-pulm-line, width: lw(1.2))
  // 左右肺动脉分支
  tube(P, lw, ((462, 300), (655, 290)), c-pulm, c-pulm-line, 50)
  ell(P, 662, 290, 13, 23, fill: c-lumen, stroke: c-pulm-line, width: lw(1.2))
  tube(P, lw, ((415, 300), (255, 275)), c-pulm, c-pulm-line, 42)
  // 肺动脉干起始部椭圆（右室流出道）
  ell(P, 441, 477, 34, 15, fill: rgb("#c9b08a"), stroke: c-pulm-line, width: lw(1.2))

  // ---------- 6. 房室瓣口 / 间隔缺损等淡色椭圆区 ----------
  ell(P, 452, 566, 32, 19, fill: c-lumen, stroke: c-left-line, width: lw(1.1))
  ell(P, 548, 590, 30, 27, fill: c-lumen, stroke: c-left-line, width: lw(1.1))
  // 右室与左室之间的淡色间隔带（房室管/室间隔区）
  let septum = (
    (520, 648), (576, 628), (624, 642), (616, 686), (580, 706),
    (540, 698), (512, 674),
  )
  poly(P, septum, fill: c-white, stroke: c-body-line, width: lw(1.1))
  // 心尖部白色纤维带
  let band = ((480, 770), (520, 792), (575, 786), (600, 760), (565, 748), (515, 756))
  poly(P, band, fill: c-body, stroke: c-body-line, width: lw(1.1))

  // ---------- 7. 简化血流方向箭头 ----------
  let arrow(pts, th: 1.5) = {
    let q = pp(P, pts)
    line(..q, stroke: (paint: black, thickness: lw(th * 1.2)), mark: (end: (symbol: ">", fill: black)))
  }
  // 上腔静脉 → 右心房
  arrow(((200, 420), (205, 490), (230, 560), (252, 590)))
  // 右心房 → 右心室
  arrow(((205, 655), (260, 655), (310, 675), (345, 690)))
  // 右心室 → 肺动脉干 → 左、右肺动脉
  arrow(((445, 470), (438, 400), (430, 340)))
  arrow(((430, 320), (415, 315), (360, 300), (310, 292)))
  arrow(((455, 320), (510, 312), (580, 300), (625, 296)))
  // 肺静脉 → 左心房
  arrow(((345, 460), (400, 470), (455, 450)))
  arrow(((640, 470), (650, 510), (668, 540)))
  // 左心室 → 主动脉（弓部）
  arrow(((430, 400), (395, 340), (360, 280), (350, 220)))
  arrow(((390, 170), (440, 120), (500, 130), (545, 170)))
  // 降主动脉向下的箭头（图底外侧）
  arrow(((540, 905), (540, 1005)))
  // 下腔静脉向上的小箭头
  arrow(((192, 920), (192, 880)))
}

// 虚线椭圆/圆形标记
#let dashed-ring(P, cx, cy, rx, ry, lw: 2.4) = {
  let q = pp(P, ell-pts(cx, cy, rx, ry, n: 40))
  line(..q, close: true, stroke: (paint: black, thickness: lw * 1.0, dash: (5pt, 4pt)))
}
