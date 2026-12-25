// =====================================================================
// 图 11.103 —— 土丘遗址地形与建筑测绘图及现场照片
// 原图：figures/fig_11.103.jpg（1042×757）
// 说明：左半自上而下：①带等高线（高程 94.00–102.00 余，单位 m）的土丘平面图，
//       内有长方形建筑平面（含 "instrument" 室、小隔间、标高数字）与 A–A′ 剖面线；
//       ②A–A′ 剖面（毛石墙块 + 土丘堆积）；③西立面（WEST ELEVATION，毛石墙、
//       小塔与地面线），附小比例尺。右半为两张现场照片：上为山坡上的毛石墙遗迹
//       （蓝衣人物为比例），下为石砌高台（台上立人）。
//       等高线、石砌块与照片均以简化矢量/灰阶色块示意近似重绘，文字与布局照原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1042
#let H = 757
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let contc = rgb("#7a7a7a")
#let ston = rgb("#b7a480")
#let stond = rgb("#7c6d50")
#let sky = rgb("#a9d4ef")
#let slope = rgb("#8b8762")
#let slope2 = rgb("#6f6c4c")

// 等高线（扰动椭圆环）
#let ring(cx, cy, rx, ry, n: 30, phase: 0) = {
  let pts = ()
  for i in range(n) {
    let a = i * 360deg / n
    let wob = 1 + 0.035 * calc.sin(3 * a + phase * 1deg) + 0.02 * calc.sin(5 * a + phase * 2deg)
    pts.push(P(cx + rx * wob * calc.cos(a), cy + ry * wob * calc.sin(a)))
  }
  draw.line(close: true, ..pts, stroke: (paint: contc, thickness: 0.45pt))
}
// 毛石砌块纹理（矩形区域内画错缝石块）
#let rubble(x0, y0, x1, y1, rh: 9, sw: 16, col: stond, fill: ston) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: col, thickness: 0.7pt))
  let ny = int((y1 - y0) / rh)
  let nx = int((x1 - x0) / sw)
  for j in range(ny) {
    let yy = y0 + j * rh
    let off = if calc.even(j) { 0 } else { sw / 2 }
    for i in range(nx + 1) {
      let xx = x0 + i * sw + off
      if xx < x1 {
        draw.line(P(calc.min(xx, x1), yy), P(calc.min(xx, x1), yy + rh), stroke: (paint: col, thickness: 0.5pt))
      }
    }
    draw.line(P(x0, yy), P(x1, yy), stroke: (paint: col, thickness: 0.45pt))
  }
}
// 点描填充（土丘堆积）
#let stipple(pts, n: 160, seed: 3) = {
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))), fill: rgb("#f0ece2"), stroke: none)
  let x0 = 1000; let x1 = 0; let y0 = 1000; let y1 = 0
  for p in pts {
    x0 = calc.min(x0, p.at(0)); x1 = calc.max(x1, p.at(0))
    y0 = calc.min(y0, p.at(1)); y1 = calc.max(y1, p.at(1))
  }
  let st = 17 + seed * 101
  for k in range(n) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    draw.circle(P(x0 + fx * (x1 - x0), y0 + fy * (y1 - y0)), radius: 0.8 * L, fill: rgb("#555555"), stroke: none)
  }
}
// 小字（标高/编号）
#let n(x, y, s) = {
  draw.content(P(x, y), text(size: 4.6pt)[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左上：等高线平面图 ====================
  // 等高线环（由外向内）
  let cxx = 256
  let cyy = 208
  for k in range(14) {
    let f = calc.pow(0.905, k)
    ring(cxx, cyy, 232 * f, 186 * f, n: 34, phase: k * 14)
  }
  // 西侧/南侧局部附加等高线
  ring(90, 240, 46, 60, n: 22, phase: 20)
  ring(90, 240, 30, 40, n: 22, phase: 20)
  ring(380, 340, 70, 34, n: 22, phase: 8)
  ring(400, 60, 60, 24, n: 22, phase: 5)
  // 等高线标高（稀疏小字，按环大致位置）
  let elevs = (("102.50", 256, 22), ("101.50", 256, 50), ("100.50", 256, 78), ("99.50", 256, 104),
    ("98.50", 256, 128), ("97.50", 150, 96), ("96.50", 120, 146), ("95.50", 108, 196),
    ("94.50", 120, 246), ("94.00", 168, 292), ("95.00", 236, 310), ("96.00", 304, 300),
    ("97.00", 380, 272), ("98.00", 424, 230), ("99.00", 452, 180), ("100.00", 454, 138),
    ("101.00", 428, 92), ("102.00", 382, 54), ("94.50", 78, 310), ("95.50", 60, 270),
    ("96.50", 64, 230), ("93.50", 190, 342), ("93.00", 300, 352), ("92.50", 398, 358))
  for (s, x, y) in elevs { n(x, y, s) }

  // 虚线边界（发掘/坡脚范围，简化）
  draw.line(close: true, ..((40, 90), (256, 12), (490, 80), (508, 210), (440, 330), (300, 362), (160, 340), (70, 280), (44, 180)).map(p => P(p.at(0), p.at(1))),
    stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: (3pt, 2.2pt)))
  // 内部台阶/坡坎线（短弧线群）
  for i in range(6) {
    draw.line(P(180 + i * 8, 130 + i * 2), P(230 + i * 6, 152 - i * 6), stroke: (paint: rgb("#666"), thickness: 0.45pt))
  }

  // 建筑平面（外墙 + 内室）
  draw.line(close: true, P(168, 178), P(348, 180), P(348, 222), P(300, 222), P(300, 268), P(168, 268),
    fill: white, stroke: (paint: ink, thickness: 1.6pt))
  // instrument 室
  draw.rect(P(202, 186), P(280, 234), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(241, 212), text(size: 5.0pt)[仪器], anchor: "center")
  // 小型仪器符号（斜十字）
  draw.line(P(238, 226), P(250, 236), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(250, 226), P(238, 236), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(244, 222), P(244, 240), stroke: (paint: ink, thickness: 0.8pt))
  // 左侧小隔间（三个小室）
  draw.rect(P(174, 196), P(200, 232), fill: white, stroke: (paint: ink, thickness: 1.0pt))
  for yy in (204, 212, 220) {
    draw.line(P(174, yy), P(200, yy), stroke: (paint: ink, thickness: 0.8pt))
  }
  // 下部廊道与隔墙
  draw.line(P(174, 242), P(296, 242), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(200, 242), P(200, 268), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(230, 242), P(230, 268), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(262, 242), P(262, 268), stroke: (paint: ink, thickness: 0.8pt))
  // 东侧附属弧墙（实测的圆弧段）
  draw.line(P(302, 188), P(318, 186), P(322, 210), P(306, 222), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(300, 232), P(322, 236), P(320, 262), P(298, 266), stroke: (paint: ink, thickness: 1.2pt))
  // 建筑内标高小字
  for (s, x, y) in (("94.07", 182, 190), ("94.10", 192, 224), ("94.32", 210, 238), ("94.55", 250, 240),
    ("94.01", 286, 196), ("94.02", 300, 240), ("94.03", 312, 256), ("97.00", 286, 184),
    ("94.00", 182, 250), ("94.00", 240, 252), ("94.00", 282, 252)) {
    n(x, y, s)
  }
  // A–A′ 剖面线（横穿建筑）
  draw.line(P(52, 252), P(504, 250), stroke: (paint: ink, thickness: 0.9pt))
  // A 端箭头
  draw.line(P(58, 252), P(52, 246), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(58, 252), P(52, 258), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(46, 232), text(size: 9pt)[A], anchor: "center")
  draw.content(P(510, 232), text(size: 9pt)[A′], anchor: "center")
  // 剖切符号小三角
  draw.line(P(178, 246), P(178, 258), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(300, 244), P(300, 256), stroke: (paint: ink, thickness: 1.2pt))

  // ==================== 左中：SECTION A-A′ ====================
  // 地面/剖面基线
  draw.line(P(34, 474), P(160, 478), P(280, 492), P(400, 498), P(500, 512), stroke: (paint: ink, thickness: 0.9pt))
  // 土丘堆积（点描）
  stipple(((160, 470), (300, 455), (420, 480), (500, 512), (400, 498), (280, 492), (160, 478)), n: 130, seed: 5)
  // 左毛石墙
  rubble(94, 448, 162, 488, rh: 8, sw: 13)
  // 中部毛石墙墩
  rubble(294, 430, 334, 492, rh: 8, sw: 13)
  // 右侧竖井/小墙
  rubble(420, 470, 438, 502, rh: 8, sw: 12)
  // 轮廓线
  draw.line(close: true, P(94, 448), P(162, 448), P(162, 488), P(94, 488), fill: none, stroke: (paint: ink, thickness: 1.0pt))
  draw.line(close: true, P(294, 430), P(334, 430), P(334, 492), P(294, 492), fill: none, stroke: (paint: ink, thickness: 1.0pt))
  // 剖面内倾斜线
  draw.line(P(162, 448), P(294, 442), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(334, 452), P(420, 474), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(438, 480), P(500, 512), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(225, 522), text(size: 6.6pt)[剖面 A-A′], anchor: "center")

  // ==================== 左下：WEST ELEVATION ====================
  // 地面线（起伏）
  draw.line(P(20, 706), P(100, 704), P(180, 696), P(280, 694), P(380, 700), P(470, 690), P(510, 684),
    stroke: (paint: ink, thickness: 1.0pt))
  // 背景坡线
  draw.line(P(60, 640), P(140, 620), P(240, 612), P(340, 620), P(420, 650), P(500, 684),
    stroke: (paint: ink, thickness: 0.6pt))
  // 毛石墙：左侧弧顶段
  rubble(138, 616, 234, 650, rh: 8, sw: 14)
  draw.line(close: true, P(138, 650), P(138, 632), P(150, 616), P(220, 612), P(234, 626), P(234, 650),
    fill: ston, stroke: (paint: ink, thickness: 0.9pt))
  // 主体墙块
  rubble(170, 630, 262, 692, rh: 9, sw: 15)
  draw.line(close: true, P(170, 630), P(262, 630), P(262, 692), P(170, 692), fill: none, stroke: (paint: ink, thickness: 1.1pt))
  // 小塔（高起方块）
  rubble(250, 594, 274, 646, rh: 8, sw: 12)
  draw.line(close: true, P(250, 594), P(274, 594), P(274, 646), P(250, 646), fill: none, stroke: (paint: ink, thickness: 1.0pt))
  // 右段墙与门洞
  rubble(256, 644, 302, 680, rh: 8, sw: 14)
  draw.line(close: true, P(256, 644), P(302, 644), P(302, 680), P(256, 680), fill: none, stroke: (paint: ink, thickness: 0.9pt))
  draw.rect(P(272, 660), P(286, 680), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 后侧等高/坡线
  for i in range(3) {
    draw.line(P(320 + i * 18, 660 + i * 10), P(420 + i * 14, 672 + i * 8), stroke: (paint: ink, thickness: 0.45pt))
  }
  // 标注 + 小比例尺
  draw.content(P(112, 730), text(size: 6.6pt)[西立面图], anchor: "center")
  draw.rect(P(88, 734), P(112, 738), fill: black, stroke: none)
  draw.rect(P(112, 734), P(136, 738), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(142, 736), text(size: 4.6pt)[5m], anchor: "west")

  // ==================== 右上照片：山坡上的毛石墙遗迹 ====================
  // 天空
  draw.rect(P(520, 8), P(1042, 130), fill: sky, stroke: none)
  // 山坡（棕绿）
  draw.line(close: true, P(520, 150), P(600, 120), P(700, 70), P(780, 40), P(860, 55), P(940, 70),
    P(1020, 95), P(1042, 120), P(1042, 300), P(520, 300),
    fill: rgb("#948a68"), stroke: none)
  // 山坡上亮部（上部偏黄）
  draw.line(close: true, P(700, 70), P(780, 40), P(860, 55), P(960, 80), P(1000, 130), P(880, 150),
    P(760, 120), P(676, 100), fill: rgb("#b8a67e"), stroke: none)
  // 顶部毛石墙（乱石层）
  rubble(690, 44, 800, 86, rh: 8, sw: 13, col: rgb("#5a5140"), fill: rgb("#a49072"))
  rubble(800, 56, 940, 96, rh: 9, sw: 15, col: rgb("#5a5140"), fill: rgb("#9c8a6c"))
  rubble(760, 92, 900, 130, rh: 9, sw: 14, col: rgb("#5a5140"), fill: rgb("#8f7f62"))
  // 墙体阴影与缺口
  draw.line(close: true, P(770, 82), P(830, 80), P(826, 120), P(770, 118), fill: rgb("#5f5747"), stroke: none)
  // 蓝衣人物（比例）
  draw.rect(P(686, 128), P(702, 160), fill: rgb("#2f6fd0"), stroke: none)
  draw.circle(P(694, 122), radius: 5 * L, fill: rgb("#c9a37c"), stroke: none)
  draw.line(P(688, 160), P(686, 176), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  draw.line(P(700, 160), P(703, 176), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  // 前景坡面（灰绿）
  draw.line(close: true, P(520, 250), P(640, 235), P(780, 250), P(900, 240), P(1042, 260), P(1042, 378), P(520, 378),
    fill: slope, stroke: none)
  draw.line(close: true, P(520, 310), P(700, 292), P(860, 300), P(1042, 322), P(1042, 378), P(520, 378),
    fill: slope2, stroke: none)
  // 前景石块与草丛
  let rr = ((560, 285), (610, 300), (660, 270), (720, 290), (800, 268), (850, 300), (900, 280),
    (960, 310), (1010, 290), (580, 330), (640, 345), (700, 320), (760, 350), (830, 330), (880, 356),
    (940, 340), (990, 362))
  for (x, y) in rr {
    draw.line(close: true, ..range(8).map(k => {
      let a = k * 45deg
      P(x + 11 * calc.cos(a), y + 6 * calc.sin(a))
    }), fill: rgb("#8a7f62"), stroke: (paint: rgb("#5a5140"), thickness: 0.7pt))
  }
  let gr = ((540, 350), (620, 362), (690, 372), (760, 360), (840, 370), (920, 366), (1000, 372), (560, 320), (740, 330), (900, 318))
  for (x, y) in gr {
    for k in range(4) {
      draw.line(P(x + k * 5 - 8, y), P(x + k * 6 - 10, y - 12 - calc.rem(k, 2) * 5), stroke: (paint: rgb("#c9bf8e"), thickness: 0.8pt))
    }
  }

  // ==================== 右下照片：石砌高台与立人 ====================
  // 天空
  draw.rect(P(520, 380), P(1042, 660), fill: rgb("#8ec6ee"), stroke: none)
  // 台顶毛石立面
  rubble(560, 540, 720, 640, rh: 10, sw: 17, col: rgb("#6a5c44"), fill: rgb("#b8a480"))
  rubble(700, 530, 860, 650, rh: 10, sw: 18, col: rgb("#6a5c44"), fill: rgb("#c2ad86"))
  rubble(840, 545, 990, 660, rh: 11, sw: 19, col: rgb("#6a5c44"), fill: rgb("#b39c78"))
  // 顶部轮廓（略不齐）
  draw.line(close: true, P(560, 540), P(640, 532), P(720, 528), P(800, 530), P(880, 542), P(970, 556),
    P(990, 660), P(840, 664), P(700, 654), P(560, 644), fill: none, stroke: (paint: rgb("#554936"), thickness: 1.0pt))
  // 左侧斜坡（土）
  draw.line(close: true, P(520, 620), P(560, 580), P(560, 644), P(520, 680), fill: rgb("#8f7f60"), stroke: none)
  // 立人（黑色剪影，台上）
  draw.circle(P(742, 500), radius: 4 * L, fill: rgb("#1a1a1a"), stroke: none)
  draw.line(P(742, 504), P(742, 532), stroke: (paint: rgb("#1a1a1a"), thickness: 4.0pt))
  draw.line(P(738, 510), P(730, 524), stroke: (paint: rgb("#1a1a1a"), thickness: 2.0pt))
  draw.line(P(746, 510), P(752, 526), stroke: (paint: rgb("#1a1a1a"), thickness: 2.0pt))
  draw.line(P(741, 530), P(736, 544), stroke: (paint: rgb("#1a1a1a"), thickness: 2.2pt))
  draw.line(P(743, 530), P(748, 544), stroke: (paint: rgb("#1a1a1a"), thickness: 2.2pt))
  // 前景坡地（灰绿 + 草）
  draw.line(close: true, P(520, 680), P(620, 668), P(740, 672), P(880, 680), P(1042, 690), P(1042, 757), P(520, 757),
    fill: rgb("#7d7a58"), stroke: none)
  draw.line(close: true, P(520, 720), P(680, 706), P(840, 714), P(1042, 724), P(1042, 757), P(520, 757),
    fill: rgb("#62603f"), stroke: none)
  // 前景碎石与草
  let rs = ((600, 730), (660, 742), (720, 726), (790, 744), (850, 730), (910, 748), (970, 734), (1010, 750), (560, 748))
  for (x, y) in rs {
    draw.line(close: true, ..range(8).map(k => {
      let a = k * 45deg
      P(x + 12 * calc.cos(a), y + 6 * calc.sin(a))
    }), fill: rgb("#9a8f70"), stroke: (paint: rgb("#5a5140"), thickness: 0.7pt))
  }
  for (x, y) in ((620, 700), (700, 694), (780, 700), (860, 696), (940, 706), (1000, 700), (650, 720), (820, 724)) {
    for k in range(4) {
      draw.line(P(x + k * 5 - 8, y), P(x + k * 6 - 10, y - 11), stroke: (paint: rgb("#bfb482"), thickness: 0.8pt))
    }
  }
})
