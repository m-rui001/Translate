// ============================================================
//  foundationsneuroscience 矢量重绘公共辅助库
//  所有图均为手写 CeTZ 代码（无位图嵌入、无自动描摹）
//  约定：各图沿用原图像素坐标系（左上原点、y 向下），
//        由 P(x, y) = (x*u, -y*u) 换算到 CeTZ 画布坐标。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 常用配色（取自原书信息图的生物医学配色）
#let RED = rgb("#d64541")
#let DRED = rgb("#a52a2a")
#let BLUE = rgb("#3b78b5")
#let DBLUE = rgb("#1f4e79")
#let LBLUE = rgb("#cfe4f4")
#let GREEN = rgb("#3e9b4f")
#let LGREEN = rgb("#d8efd9")
#let ORANGE = rgb("#e58e26")
#let LORANGE = rgb("#fbe3c4")
#let YELLOW = rgb("#f2c94c")
#let PURPLE = rgb("#8e4fa8")
#let LPURPLE = rgb("#e9d9f2")
#let PINK = rgb("#e58aa0")
#let LPINK = rgb("#fbe0e6")
#let TEAL = rgb("#2c8f8a")
#let LTGRAY = rgb("#e9edf0")
#let GRAY = rgb("#9aa3a8")
#let DGRAY = rgb("#4a5258")
#let BROWN = rgb("#8b5a2b")

// 文字标签：c 为画布坐标，body 为标签内容
#let T(c, body, size: 7pt, fill: black, weight: "regular", anchor: "center") = {
  draw.content(c, text(size: size, fill: fill, weight: weight, body), anchor: anchor)
}

// 带箭头的线段
#let ARR(a, b, stroke: 0.9pt + black, fill: black, scale: 0.55) = {
  draw.line(a, b, stroke: stroke, mark: (end: ">", fill: fill, scale: scale))
}

// 双向箭头线段
#let ARR2(a, b, stroke: 0.9pt + black, fill: black, scale: 0.55) = {
  draw.line(a, b, stroke: stroke, mark: (start: ">", end: ">", fill: fill, scale: scale))
}

// 折线/折线箭头（points 为已换算的坐标数组）
#let POLY(pts, stroke: 1pt + black, fill: none, close: false) = {
  draw.line(..pts, stroke: stroke, fill: fill, close: close)
}

// 箭头折线
#let POLYARR(pts, stroke: 1pt + black, fill: black, scale: 0.5) = {
  draw.line(..pts, stroke: stroke, mark: (end: ">", fill: fill, scale: scale))
}

// 矩形框（a、b 为对角坐标）
#let BOX(a, b, fill: white, stroke: 0.9pt + black, radius: 0) = {
  draw.rect(a, b, fill: fill, stroke: stroke, radius: radius)
}

// 椭圆（c 为中心坐标，rx/ry 为半轴长度，单位与画布一致）
#let ELL(c, rx, ry, fill: white, stroke: 0.9pt + black) = {
  draw.circle(c, radius: (rx, ry), fill: fill, stroke: stroke)
}

// 细胞/神经元胞体示意（带深色描边）
#let CELL(c, r, fill: LBLUE, stroke: 1pt + DBLUE) = {
  draw.circle(c, radius: r, fill: fill, stroke: stroke)
}

// 标签小圆点（图例用）
#let DOT(c, r, fill: black, stroke: none) = {
  draw.circle(c, radius: r, fill: fill, stroke: stroke)
}

// ---------- FoN 标准神经元基底（用于 1-x 系列插图） ----------
// u 为像素→cm 比例；hl 指定绿色高亮部位：
// "dendrites" / "soma" / "axon" / "myelin" / "terminal" / "all" / none
#let neuron(u, hl: none, soma-white: false) = {
  let P(x, y) = (x * u, -y * u)
  let is-hl(k) = hl == k or hl == "all"
  // 树突主支（贝塞尔四点）
  let mains = (
    ((448, 252), (400, 205), (340, 150), (300, 80)),
    ((430, 270), (360, 245), (280, 215), (190, 185)),
    ((424, 300), (340, 305), (240, 315), (140, 305)),
    ((430, 340), (350, 375), (270, 405), (180, 435)),
    ((452, 366), (415, 425), (370, 470), (310, 505)),
    ((472, 248), (478, 190), (470, 125), (440, 60)),
    ((500, 248), (515, 185), (545, 135), (595, 90)),
  )
  let dcol = if is-hl("dendrites") { GREEN } else { rgb("#3a3a3a") }
  let dw = if is-hl("dendrites") { 3.2pt } else { 1.8pt }
  for b in mains {
    draw.bezier(P(b.at(0).at(0), b.at(0).at(1)), P(b.at(1).at(0), b.at(1).at(1)),
                P(b.at(2).at(0), b.at(2).at(1)), P(b.at(3).at(0), b.at(3).at(1)),
                stroke: dw + dcol)
    // 每支末端再分两小叉（沿分支方向偏转 ±20°）
    let (x3, y3) = b.at(3)
    let (x2, y2) = b.at(2)
    let ang = calc.atan2(y3 - y2, x3 - x2)
    let ll = calc.sqrt(calc.pow(x3 - x2, 2) + calc.pow(y3 - y2, 2)) * 0.55
    draw.line(P(x3, y3), P(x3 + calc.cos(ang - 20deg) * ll, y3 + calc.sin(ang - 20deg) * ll), stroke: 1.4pt + dcol)
    draw.line(P(x3, y3), P(x3 + calc.cos(ang + 20deg) * ll, y3 + calc.sin(ang + 20deg) * ll), stroke: 1.4pt + dcol)
  }
  // 轴突：自胞体右下方出发，向右弯曲后水平延伸
  let acol = if is-hl("axon") { GREEN } else { rgb("#2b7bb9") }
  let aw = if is-hl("axon") { 3.2pt } else { 2.2pt }
  draw.bezier(P(525, 330), P(590, 380), P(620, 450), P(690, 468), stroke: aw + acol)
  draw.line(P(690, 468), P(1100, 468), stroke: aw + acol)
  // 髓鞘节段（灰色圆角块）
  if not is-hl("axon") {
    for i in range(4) {
      let x0 = 730 + i * 95
      let col = if is-hl("myelin") { GREEN } else { rgb("#9a9a9a") }
      draw.rect(P(x0, 448), P(x0 + 76, 488), radius: 0.09,
               fill: if is-hl("myelin") { LGREEN } else { rgb("#c8c8c8") }, stroke: 1.1pt + col)
    }
  }
  // 突触末梢（右侧分支与终扣）
  let tcol = if is-hl("terminal") { GREEN } else { rgb("#3a3a3a") }
  let tw = if is-hl("terminal") { 3pt } else { 1.8pt }
  let tips = ((1150, 410), (1170, 440), (1185, 470), (1170, 500), (1145, 525))
  for (tx, ty) in tips {
    draw.bezier(P(1100, 468), P(1120, 465), P(1135, (468 + ty) / 2), P(tx, ty), stroke: tw + tcol)
    draw.line(P(tx, ty), P(tx + 14, ty - 8), stroke: 1.4pt + tcol)
    draw.line(P(tx, ty), P(tx + 10, ty + 12), stroke: 1.4pt + tcol)
  }
  // 胞体
  let scol = if is-hl("soma") { GREEN } else { rgb("#1a1a1a") }
  if soma-white {
    draw.circle(P(480, 310), radius: 0.84, fill: white, stroke: 1.8pt + scol)
    draw.circle(P(480, 330), radius: (0.26, 0.20), fill: white, stroke: 1.4pt + scol)
  } else {
    draw.circle(P(480, 310), radius: 0.90, fill: if is-hl("soma") { rgb("#2e9b47") } else { rgb("#2a2a2a") }, stroke: 1.6pt + scol)
    draw.circle(P(480, 310), radius: 0.32, fill: if is-hl("soma") { rgb("#2e9b47") } else { rgb("#2a2a2a") }, stroke: 0.8pt + rgb("#f0f0f0"))
  }
}

// 轴丘绿色高亮块（标准神经元基底配套）
#let hillock(u) = {
  let P(x, y) = (x * u, -y * u)
  draw.line(..(P(520, 300), P(560, 318), P(648, 400), P(566, 392), P(532, 348)), close: true, fill: GREEN, stroke: none)
}

// 单胺类递质清除面板（13-4/13-5/13-6 共用，原图 1281x761 布局）
#let monoamine-panel(u, name, transporter) = {
  let P(x, y) = (x * u, -y * u)
  // 突触前末梢轮廓（左侧开口囊袋）
  draw.bezier(P(300, 175), P(560, 200), P(410, 210), P(490, 225), stroke: 2.2pt + black)
  draw.bezier(P(560, 200), P(575, 340), P(578, 255), P(582, 305), stroke: 2.2pt + black)
  draw.bezier(P(575, 340), P(545, 380), P(570, 355), P(558, 372), stroke: 2.2pt + black)
  draw.bezier(P(545, 380), P(575, 440), P(550, 400), P(568, 425), stroke: 2.2pt + black)
  draw.bezier(P(575, 440), P(565, 620), P(580, 510), P(575, 570), stroke: 2.2pt + black)
  draw.bezier(P(565, 620), P(400, 690), P(520, 665), P(455, 685), stroke: 2.2pt + black)
  draw.bezier(P(400, 690), P(340, 520), P(370, 620), P(350, 570), stroke: 2.2pt + black)
  draw.bezier(P(340, 520), P(320, 280), P(330, 420), P(325, 350), stroke: 2.2pt + black)
  // 突触前囊泡
  for (cx, cy) in ((470, 380), (470, 560)) {
    draw.circle(P(cx, cy), radius: 0.44, fill: white, stroke: 1.8pt + black)
    for (dx, dy) in ((-13, -11), (11, -9), (-5, 11), (11, 11)) {
      draw.circle(P(cx + dx, cy + dy), radius: 0.085, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
    }
  }
  // 间隙中的递质
  let nts = ((610, 300), (660, 360), (610, 440), (680, 470), (640, 560), (720, 580), (760, 390), (820, 330), (850, 420), (900, 500), (780, 480), (880, 560), (700, 320))
  for (x, y) in nts {
    draw.circle(P(x, y), radius: 0.085, fill: rgb("#3fa9d8"), stroke: 0.8pt + DBLUE)
  }
  // 突触后膜与受体
  draw.line(P(980, 130), P(960, 690), stroke: 2.4pt + black)
  for y in (220, 310, 400, 490, 580) {
    draw.rect(P(950, y - 18), P(974, y + 18), fill: LORANGE, stroke: 1.1pt + ORANGE, radius: 0.04)
    draw.line(P(950, y), P(974, y), stroke: 0.8pt + BROWN)
  }
  // MAO / COMT 降解酶块
  draw.rect(P(390, 245), P(450, 275), fill: rgb("#6b6b6b"), stroke: 1pt + black, radius: 0.04)
  draw.rect(P(390, 290), P(450, 320), fill: rgb("#6b6b6b"), stroke: 1pt + black, radius: 0.04)
  T(P(420, 232), [MAO], size: 9.5pt)
  T(P(420, 335), [COMT], size: 9.5pt)
  // 降解产物箭头（向左）
  ARR(P(390, 260), P(350, 255), stroke: 1.1pt + black, scale: 0.45)
  ARR(P(390, 305), P(350, 320), stroke: 1.1pt + black, scale: 0.45)
  // 膜上的转运体
  draw.rect(P(545, 195), P(585, 245), fill: rgb("#e8e6a0"), stroke: 1.2pt + rgb("#8a8a20"), radius: 0.05)
  T(P(650, 165), transporter, size: 10pt)
  // 箭头：递质回收进入末梢，指向毛刺状回路线
  draw.bezier(P(490, 280), P(560, 290), P(520, 285), P(545, 292), stroke: 1.3pt + black)
  draw.bezier(P(560, 290), P(600, 240), P(585, 260), P(595, 250), stroke: 1.3pt + black)
  ARR(P(600, 240), P(500, 300), stroke: 1.2pt + black, scale: 0.45)
}

// 核小体/组蛋白圆柱（15-3/15-4/15-5 共用，像素坐标）
#let nuc(u, cx, cy, w: 94, h: 40) = {
  let P(x, y) = (x * u, -y * u)
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), radius: 0.16, fill: rgb("#c9a26a"), stroke: 1.1pt + rgb("#6b4a1f"))
  draw.circle(P(cx, cy - h / 2 + 5), radius: (w / 2 * u, h * 0.28 * u), fill: rgb("#d8b57c"), stroke: 0.9pt + rgb("#6b4a1f"))
  for i in range(1, 3) {
    draw.line(P(cx - w / 2 + 8, cy - h / 2 + i * h / 3), P(cx + w / 2 - 8, cy - h / 2 + i * h / 3), stroke: 0.7pt + rgb("#8a6533"))
  }
}

// ---------- 大脑外侧面示意（18-x 系列、19-x 等共用，1281x~711 像素坐标） ----------
// hl 可取："cerebrum" / "frontal" / "parietal" / "temporal" / "occipital" /
//          "cerebellum" / "brainstem" / "spinal" / none
#let brain-lat(u, hl: none) = {
  let P(x, y) = (x * u, -y * u)
  let c-fr = if hl == "frontal" or hl == "cerebrum" { rgb("#48aade") } else { white }
  let c-pa = if hl == "parietal" or hl == "cerebrum" { rgb("#ec7aa3") } else { white }
  let c-te = if hl == "temporal" or hl == "cerebrum" { rgb("#37a55f") } else { white }
  let c-oc = if hl == "occipital" or hl == "cerebrum" { rgb("#e8892e") } else { white }
  let outline = (
    P(170, 365), P(185, 300), P(225, 230), P(290, 170), P(380, 125), P(480, 105),
    P(590, 98), P(700, 102), P(800, 120), P(890, 155), P(960, 205), P(1015, 270),
    P(1048, 345), P(1050, 410), P(1020, 462), P(960, 486), P(900, 500), P(870, 520),
    P(790, 552), P(700, 560), P(620, 552), P(540, 532), P(470, 508), P(390, 495),
    P(310, 475), P(245, 440), P(195, 405),
  )
  // 各脑叶彩色区域
  draw.line(..(P(178, 360), P(190, 300), P(230, 232), P(295, 172), P(385, 128), P(480, 110), P(520, 250), P(500, 380), P(440, 450), P(350, 480), P(240, 440), P(192, 400)), close: true, fill: c-fr, stroke: none)
  draw.line(..(P(480, 110), P(590, 102), P(700, 106), P(800, 124), P(890, 158), P(900, 280), P(840, 400), P(740, 430), P(620, 400), P(520, 300), P(515, 240)), close: true, fill: c-pa, stroke: none)
  draw.line(..(P(890, 158), P(960, 206), P(1015, 270), P(1048, 345), P(1050, 410), P(1020, 462), P(960, 486), P(900, 470), P(860, 380), P(860, 280)), close: true, fill: c-oc, stroke: none)
  draw.line(..(P(440, 445), P(520, 380), P(640, 400), P(740, 430), P(840, 450), P(880, 510), P(790, 548), P(700, 556), P(620, 548), P(540, 528), P(470, 505), P(410, 480)), close: true, fill: c-te, stroke: none)
  // 小脑（后下方，紫色，带密集条纹）
  let cb-fill = if hl == "cerebellum" { rgb("#8a5aa8") } else { rgb("#c9bfe0") }
  draw.circle(P(950, 545), radius: (118 * u, 72 * u), fill: cb-fill, stroke: 2pt + black)
  for i in range(7) {
    let y = 500 + i * 14
    draw.bezier(P(850, y + 6), P(950, y - 10), P(890, y - 4), P(950, y - 12), stroke: 0.8pt + rgb("#5a4a7a"))
    draw.bezier(P(950, y - 12), P(1050, y + 4), P(990, y - 8), P(1040, y), stroke: 0.8pt + rgb("#5a4a7a"))
  }
  // 脑干（棕黄色）与脊髓（黄色）
  let bs-fill = if hl == "brainstem" { rgb("#e08a2e") } else { rgb("#c99a5a") }
  draw.line(..(P(690, 545), P(770, 535), P(820, 590), P(810, 660), P(770, 690), P(700, 680), P(670, 620)), close: true, fill: bs-fill, stroke: 2pt + black)
  let sc-fill = if hl == "spinal" { rgb("#f2c94c") } else { rgb("#f0d878") }
  draw.line(..(P(780, 675), P(840, 660), P(870, 720), P(820, 745), P(760, 720)), close: true, fill: sc-fill, stroke: 2pt + black)
  // 脑轮廓与脑沟
  draw.line(..outline, close: true, fill: none, stroke: 2.4pt + black)
  // 脑沟纹理（弯曲细线）
  let gyri = (
    ((260, 300), (330, 330), (300, 320), (360, 340)),
    ((300, 230), (380, 260), (340, 250), (400, 270)),
    ((400, 180), (470, 220), (430, 200), (500, 230)),
    ((520, 150), (590, 180), (550, 165), (620, 190)),
    ((640, 140), (710, 170), (670, 155), (740, 180)),
    ((760, 160), (840, 200), (790, 180), (870, 210)),
    ((860, 240), (940, 280), (890, 255), (970, 290)),
    ((330, 420), (420, 440), (360, 430), (450, 450)),
    ((480, 330), (560, 350), (510, 340), (590, 365)),
    ((620, 310), (700, 340), (650, 325), (730, 350)),
    ((760, 300), (840, 330), (790, 315), (870, 340)),
    ((560, 460), (650, 480), (600, 470), (690, 490)),
    ((720, 470), (800, 490), (750, 480), (830, 500)),
    ((900, 380), (990, 400), (940, 390), (1010, 410)),
  )
  for g in gyri {
    draw.bezier(P(g.at(0).at(0), g.at(0).at(1)), P(g.at(1).at(0), g.at(1).at(1)),
                P(g.at(2).at(0), g.at(2).at(1)), P(g.at(3).at(0), g.at(3).at(1)), stroke: 1.2pt + black)
  }
}

// ---------- 大脑冠状切面基底（19-3/19-4 等，像素坐标约 1281x600） ----------
// 画外侧棕色皮质（带脑回沟）与内部浅色白质、胼胝体与脑室。
#let brain-coronal(u, y0: 0) = {
  let P(x, y) = (x * u, -(y + y0) * u)
  // 外轮廓（两半球对称，带颞叶下凸）
  let out = (
    P(640, 30), P(540, 40), P(450, 80), P(380, 145), P(330, 230), P(300, 320),
    P(250, 360), P(215, 420), P(230, 490), P(290, 540), P(380, 560), P(470, 550),
    P(520, 585), P(580, 605), P(640, 615), P(700, 605), P(760, 585), P(810, 550),
    P(900, 560), P(990, 540), P(1050, 490), P(1065, 420), P(1030, 360), P(980, 320),
    P(950, 230), P(900, 145), P(830, 80), P(740, 40),
  )
  draw.line(..out, close: true, fill: rgb("#efdcc0"), stroke: 2.4pt + black)
  // 皮质带（沿轮廓的棕色厚带）
  draw.line(..out, close: true, fill: none, stroke: 34pt + rgb("#c9a26a"))
  draw.line(..out, close: true, fill: none, stroke: 24pt + rgb("#d8b98c"))
  // 皮质内缘与脑回沟（白色曲折）
  for i in range(16) {
    let a = 0deg + i * 22deg
    let cx = 640
    let cy = 320
    let rx = 300
    let ry = 270
    let x0 = cx + calc.cos(a) * rx
    let yy0 = cy + calc.sin(a) * ry
    let x1 = cx + calc.cos(a + 0.28rad) * (rx - 55)
    let y1 = cy + calc.sin(a + 0.28rad) * (ry - 50)
    draw.bezier(P(x0, yy0), P((x0 + x1) / 2 + 12, (yy0 + y1) / 2 - 12), P((x0 + x1) / 2 - 12, (yy0 + y1) / 2 + 12), P(x1, y1), stroke: 1.1pt + black)
  }
  // 内缘轮廓
  draw.circle(P(640, 320), radius: (245 * u, 215 * u), fill: rgb("#f2e4cc"), stroke: 1.6pt + black)
  // 中央纵裂与胼胝体
  draw.line(P(640, 35), P(640, 120), stroke: 8pt + rgb("#f2e4cc"))
  draw.bezier(P(540, 250), P(640, 205), P(580, 225), P(700, 225), stroke: 14pt + rgb("#fbf5ea"))
  draw.bezier(P(540, 250), P(640, 205), P(580, 225), P(700, 225), stroke: 1.4pt + black)
  draw.bezier(P(640, 205), P(740, 250), P(700, 225), P(720, 240), stroke: 1.1pt + black)
  // 侧脑室（左右腔隙，白色）
  draw.line(..(P(500, 330), P(540, 290), P(590, 300), P(600, 360), P(560, 390), P(510, 370)), close: true, fill: white, stroke: 1.4pt + black)
  draw.line(..(P(780, 330), P(740, 290), P(690, 300), P(680, 360), P(720, 390), P(770, 370)), close: true, fill: white, stroke: 1.4pt + black)
  // 第三脑室（中央细缝）
  draw.line(P(640, 330), P(640, 470), stroke: 5pt + white)
  draw.line(P(640, 330), P(640, 470), stroke: 1pt + black)
}

// ---------- 脊髓横断面基底（20-4/20-5/20-6/20-7 共用，1281x617 布局） ----------
// dy 为纵向平移；body/gray 控制填充色。返回的绘制为纯形状，标注由各图自行添加。
#let spinal-base(u, dy: 0, body: rgb("#f4efe6"), gray: rgb("#9a9a9a"), nerve: rgb("#2f9fe0")) = {
  let P(x, y) = (x * u, -(y + dy) * u)
  // 外周（脊神经根与神经节）
  // 背根（左/右）与背根神经节
  draw.bezier(P(545, 180), P(450, 110), P(360, 160), P(330, 230), stroke: 4pt + nerve)
  draw.bezier(P(735, 180), P(830, 110), P(920, 160), P(950, 230), stroke: 4pt + nerve)
  draw.circle(P(325, 255), radius: 0.38, fill: nerve, stroke: 1.4pt + black)
  draw.circle(P(955, 255), radius: 0.38, fill: nerve, stroke: 1.4pt + black)
  // 背根神经节至脊神经干
  draw.bezier(P(322, 282), P(290, 330), P(270, 360), P(252, 385), stroke: 4pt + nerve)
  draw.bezier(P(958, 282), P(990, 330), P(1010, 360), P(1028, 385), stroke: 4pt + nerve)
  // 腹根（自脊髓腹外侧发出）
  draw.bezier(P(520, 528), P(420, 530), P(330, 470), P(255, 392), stroke: 4pt + nerve)
  draw.bezier(P(760, 528), P(860, 530), P(950, 470), P(1025, 392), stroke: 4pt + nerve)
  // 脊神经短干（左右小矩形）
  draw.rect(P(225, 378), P(258, 398), fill: body, stroke: 1.6pt + black)
  draw.rect(P(1022, 378), P(1055, 398), fill: body, stroke: 1.6pt + black)
  // 脊髓横断面外形
  let sec = (
    P(640, 190), P(590, 168), P(510, 172), P(430, 205), P(365, 268), P(332, 350),
    P(338, 430), P(385, 498), P(460, 538), P(545, 556), P(640, 540),
    P(735, 556), P(820, 538), P(895, 498), P(942, 430), P(948, 350),
    P(915, 268), P(850, 205), P(770, 172), P(690, 168),
  )
  draw.line(..sec, close: true, fill: body, stroke: 2.4pt + black)
  // 灰质蝴蝶形（左右两翼）
  let wing = (
    P(640, 335), P(608, 300), P(580, 230), P(545, 175), P(575, 165), P(605, 220),
    P(628, 285), P(622, 350), P(580, 385), P(530, 405), P(478, 430), P(475, 458),
    P(520, 470), P(580, 462), P(618, 435), P(640, 405),
  )
  draw.line(..wing, close: true, fill: gray, stroke: 2pt + black)
  let wing-r = wing.map(pt => (2 * 640 * u - pt.at(0), pt.at(1)))
  draw.line(..wing-r, close: true, fill: gray, stroke: 2pt + black)
  // 中央管
  draw.circle(P(640, 350), radius: 0.055, fill: white, stroke: 1pt + black)
}

// ---------- 视网膜细胞示意（22-x 系列） ----------
// 感光细胞：cx 中心，y0 外段顶端，y1 突触末端；col 为感光外段颜色
#let photorec(u, cx, y0, y1, col: rgb("#3f7fc0")) = {
  let P(x, y) = (x * u, -y * u)
  let h = y1 - y0
  // 外段（细长杆，带横向膜盘）
  draw.rect(P(cx - 8, y0), P(cx + 8, y0 + h * 0.42), fill: col, stroke: 1.1pt + rgb("#1f3f6f"), radius: 0.04)
  for i in range(7) {
    draw.line(P(cx - 8, y0 + 10 + i * h * 0.055), P(cx + 8, y0 + 10 + i * h * 0.055), stroke: 0.7pt + rgb("#16305a"))
  }
  // 内段
  draw.rect(P(cx - 6, y0 + h * 0.44), P(cx + 6, y0 + h * 0.62), fill: rgb("#9fb8d8"), stroke: 1pt + rgb("#1f3f6f"), radius: 0.05)
  // 胞体
  draw.circle(P(cx, y0 + h * 0.70), radius: 0.13, fill: rgb("#dfe9f5"), stroke: 1.2pt + rgb("#1f3f6f"))
  // 轴突与突触终末
  draw.line(P(cx, y0 + h * 0.78), P(cx, y0 + h * 0.90), stroke: 1.4pt + rgb("#1f3f6f"))
  draw.line(P(cx - 10, y1), P(cx, y0 + h * 0.90), stroke: 1.4pt + rgb("#1f3f6f"))
  draw.line(P(cx + 10, y1), P(cx, y0 + h * 0.90), stroke: 1.4pt + rgb("#1f3f6f"))
}
// 双极细胞：绿色纺锤形，y0 树突端，y1 轴突末梢
#let bipolar(u, cx, y0, y1, col: rgb("#3fa55a"), dim: false) = {
  let P(x, y) = (x * u, -y * u)
  let h = y1 - y0
  let c = if dim { col.lighten(55%) } else { col }
  draw.line(P(cx, y0), P(cx, y0 + h * 0.30), stroke: 1.6pt + c)
  draw.circle(P(cx, y0 + h * 0.42), radius: (0.16, 0.30), fill: c, stroke: 1.2pt + rgb("#1f5a2f"))
  draw.circle(P(cx, y0 + h * 0.44), radius: 0.055, fill: white, stroke: 0.8pt + rgb("#1f5a2f"))
  draw.line(P(cx, y0 + h * 0.58), P(cx, y0 + h * 0.82), stroke: 1.8pt + c)
  draw.line(P(cx - 12, y1), P(cx, y0 + h * 0.82), stroke: 1.6pt + c)
  draw.line(P(cx + 12, y1), P(cx, y0 + h * 0.82), stroke: 1.6pt + c)
}
// 神经节细胞：橙色，y0 树突端，y1 轴突端
#let ganglion(u, cx, y0, y1, col: rgb("#e08a2e"), dim: false) = {
  let P(x, y) = (x * u, -y * u)
  let h = y1 - y0
  let c = if dim { col.lighten(55%) } else { col }
  draw.line(P(cx, y0), P(cx, y0 + h * 0.22), stroke: 1.8pt + c)
  draw.line(P(cx - 14, y0 + 10), P(cx, y0 + h * 0.16), stroke: 1.4pt + c)
  draw.line(P(cx + 14, y0 + 10), P(cx, y0 + h * 0.16), stroke: 1.4pt + c)
  draw.circle(P(cx, y0 + h * 0.34), radius: (0.20, 0.34), fill: c, stroke: 1.2pt + rgb("#7a4510"))
  draw.circle(P(cx, y0 + h * 0.35), radius: 0.06, fill: white, stroke: 0.8pt + rgb("#7a4510"))
  draw.line(P(cx, y0 + h * 0.56), P(cx, y1), stroke: 2pt + c)
  draw.line(P(cx, y1), P(cx + 20, y1), stroke: 2pt + c)
}

// 小型膜电位坐标图：kind 为 "step-down"/"step-up"/"spikes-high"/"spikes-low"/"flat-low"/"step-half"
#let mini-graph(u, x0, y0, w: 150, h: 90, kind: "step-down", title: none) = {
  let P(x, y) = (x * u, -y * u)
  // 坐标轴
  draw.line(P(x0, y0 + h), P(x0, y0), P(x0 + w, y0), stroke: 1.4pt + black)
  let mid = y0 + h * 0.5
  if kind == "step-down" {
    draw.line(P(x0 + 6, y0 + h * 0.22), P(x0 + w * 0.42, y0 + h * 0.22), P(x0 + w * 0.52, y0 + h * 0.70), P(x0 + w * 0.95, y0 + h * 0.70), stroke: 1.2pt + black)
  } else if kind == "step-up" {
    draw.line(P(x0 + 6, y0 + h * 0.70), P(x0 + w * 0.42, y0 + h * 0.70), P(x0 + w * 0.52, y0 + h * 0.22), P(x0 + w * 0.95, y0 + h * 0.22), stroke: 1.2pt + black)
  } else if kind == "step-half" {
    draw.line(P(x0 + 6, y0 + h * 0.22), P(x0 + w * 0.42, y0 + h * 0.22), P(x0 + w * 0.52, y0 + h * 0.45), P(x0 + w * 0.95, y0 + h * 0.45), stroke: 1.2pt + black)
  } else if kind == "spikes-high" {
    let base = y0 + h * 0.30
    let pts = (P(x0 + 6, base),)
    for i in range(3) {
      let sx = x0 + 15 + i * 40
      pts.push(P(sx, base))
      pts.push(P(sx + 4, y0 + h * 0.08))
      pts.push(P(sx + 8, base))
      pts.push(P(sx + 16, base))
    }
    draw.line(..pts, stroke: 1.2pt + black)
  } else if kind == "spikes-low" {
    let base = y0 + h * 0.62
    let pts = (P(x0 + 6, base),)
    for sx in (20, 65, 90) {
      pts.push(P(x0 + sx, base))
      pts.push(P(x0 + sx + 4, y0 + h * 0.28))
      pts.push(P(x0 + sx + 8, base))
    }
    pts.push(P(x0 + w * 0.95, base))
    draw.line(..pts, stroke: 1.2pt + black)
  } else if kind == "flat-low" {
    draw.line(P(x0 + 6, y0 + h * 0.70), P(x0 + w * 0.95, y0 + h * 0.70), stroke: 1.2pt + black)
    draw.line(P(x0 + 6, y0 + h * 0.22), P(x0 + w * 0.95, y0 + h * 0.22), stroke: 0.6pt + luma(170))
  }
  // 轴标
  draw.content(P(x0 - 14, y0 + h * 0.5), text(size: 6.5pt, rotate(-90deg, reflow: true)[Membrane Potential (mV)]))
  T(P(x0 + w * 0.5, y0 + h + 14), [Time (msec)], size: 6.5pt)
  if title != none {
    T(P(x0 + w * 0.5, y0 - 10), title, size: 7.5pt, weight: "bold")
  }
  // Dark / Light 小圆
  DOT(P(x0 + w * 0.72, y0 + 12), 0.07, fill: black)
  T(P(x0 + w * 0.72, y0 + 28), [Light], size: 5.5pt)
  DOT(P(x0 + w * 0.40, y0 + 12), 0.07, fill: black)
  T(P(x0 + w * 0.40, y0 + 28), [Dark], size: 5.5pt)
}

// 竖排（逆时针 90°）文字标签：避免 canvas 内 import draw:* 遮蔽 Typst 的 rotate
#let vtext(u, x, y, body, size: 7pt) = {
  draw.content((x * u, -y * u), text(size: size, rotate(-90deg, reflow: true, body)))
}

// ============================================================
//  9-x 神经递质合成与储存系列（1281x605 像素模板）
//  原图统一版式：突触前末梢囊袋（左侧开口）内，底物经绿色酶
//  催化生成递质（蓝色圆点），再由小泡转运体装入小泡（右侧两个圆）。
// ============================================================

// 原图墨色与生化配色（取自原图像素采样）
#let INK = rgb("#231f20")
#let MAG = rgb("#9e005d")
#let ENZ-G = rgb("#009245")
#let ENZ-L = rgb("#8cc63f")
#let NT-B = rgb("#00adee")
#let NT-T = rgb("#00a99d")

// 突触前末梢轮廓（上膜在 x≈510 处下凹成缺口，右侧圆弧闭合到底部）
// dy 为整幅纵向偏移：9-5/9-7 为 +5，9-10 为 +10，其余为 0
#let synth-shell(u, dy: 0) = {
  let P(x, y) = (x * u, -(y + dy) * u)
  // 注意 CeTZ 的 draw.bezier 参数顺序为 (起点, 终点, 控制点1, 控制点2)
  // 上膜左段：自左端斜下至凹口；右段自凹口拱起至右上角
  draw.bezier(P(388, 72), P(520, 108), P(438, 92), P(486, 105), stroke: 2.1pt + INK)
  draw.bezier(P(520, 108), P(568, 66), P(537, 105), P(550, 86), stroke: 2.1pt + INK)
  draw.bezier(P(568, 66), P(745, 26), P(615, 40), P(674, 26), stroke: 2.1pt + INK)
  draw.bezier(P(745, 26), P(842, 38), P(792, 26), P(826, 28), stroke: 2.1pt + INK)
  // 右侧膜与底部膜：沿大圆弧下行，再向左回到底部左端
  draw.bezier(P(842, 38), P(872, 162), P(861, 68), P(866, 110), stroke: 2.1pt + INK)
  draw.bezier(P(872, 162), P(891, 382), P(886, 236), P(895, 306), stroke: 2.1pt + INK)
  draw.bezier(P(891, 382), P(800, 566), P(887, 458), P(862, 528), stroke: 2.1pt + INK)
  draw.bezier(P(800, 566), P(500, 512), P(718, 590), P(600, 562), stroke: 2.1pt + INK)
  draw.bezier(P(500, 512), P(388, 462), P(455, 489), P(414, 472), stroke: 2.1pt + INK)
}

// 绿色/黄绿色酶（竖直胶囊形，上下端略凹），cx/cy 为椭圆中心（像素）
#let enzyme-oval(u, cx, cy, w: 27, h: 52, dy: 0, fill: ENZ-G) = {
  let P(x, y) = (x * u, -(y + dy) * u)
  // 胶囊主体：四角半径取半宽即得竖直胶囊
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2),
           radius: (w / 2 * u), fill: fill, stroke: 1.5pt + INK)
  // 顶部与底部的浅凹（原图酶的轮廓特征），以白色小圆切出缺口
  draw.circle(P(cx, cy - h / 2 - 2), radius: (w * 0.23 * u), fill: white, stroke: none)
  draw.circle(P(cx, cy + h / 2 + 2), radius: (w * 0.23 * u), fill: white, stroke: none)
}

// 含递质的小泡：半径 r 像素，dots 为相对圆心的递质点偏移
#let nt-vesicle(u, cx, cy, r, dots, fill: NT-B, dy: 0) = {
  let P(x, y) = (x * u, -(y + dy) * u)
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 2.1pt + INK)
  for (dx, ddy) in dots {
    draw.circle(P(cx + dx, cy + ddy), radius: 5.5 * u, fill: fill, stroke: 1.4pt + INK)
  }
}

// 9-x 模板的右侧两个小泡与装入箭头（上方小泡 5 点、下方小泡 3 点）
#let synth-vesicles(u, dy: 0, fill: NT-B) = {
  let P(x, y) = (x * u, -(y + dy) * u)
  nt-vesicle(u, 848, 297 + dy, 36, ((2, -23), (-13, -9), (19, -9), (19, 10), (-8, 18)), fill: fill)
  nt-vesicle(u, 816, 372 + dy, 36, ((1, -15), (21, -7), (17, 12)), fill: fill)
  // 游离递质点与双线弧形箭头（指向下方小泡内）
  draw.circle(P(737, 402), radius: 5.5 * u, fill: fill, stroke: 1.4pt + INK)
  draw.bezier(P(748, 400), P(792, 366), P(763, 396), P(778, 384),
              stroke: 1.8pt + INK, mark: (end: ">", fill: INK, scale: 0.5))
  draw.bezier(P(741, 408), P(785, 375), P(757, 403), P(772, 391), stroke: 1.4pt + INK)
}

// 9-x 模板的向下催化箭头（酶底部 → 产物，带实心箭头）
#let synth-arrow(u, x, y0, y1, dy: 0, thick: 2.0pt) = {
  let P(xx, yy) = (xx * u, -(yy + dy) * u)
  draw.line(P(x, y0), P(x, y1), stroke: thick + INK, mark: (end: ">", fill: INK, scale: 0.72))
}

// 9-x 模板的弯曲底物箭头（自左上方弯入酶顶部）
#let synth-feed(u, x0, y0, x1, y1, dy: 0, bend: (8, 10)) = {
  let P(xx, yy) = (xx * u, -(yy + dy) * u)
  draw.bezier(P(x0, y0), P(x1, y1), P(x0 + bend.at(0), y0 + bend.at(1)), P(x1, y1 - 8),
              stroke: 2.0pt + INK, mark: (end: ">", fill: INK, scale: 0.75))
}

// 9-x 模板的转运体标签（4 行居中，位于右侧小泡下方）
#let synth-transporter(u, lines, dy: 0) = {
  let ys = (432, 466, 499, 533)
  for (i, ln) in lines.enumerate() {
    T((792 * u, -(ys.at(i) + dy) * u), ln, size: 9pt)
  }
}


// 结构式中单键（短线）
#let bond(u, a, b, dy: 0, w: 1.35pt) = {
  draw.line((a.at(0) * u, -(a.at(1) + dy) * u), (b.at(0) * u, -(b.at(1) + dy) * u), stroke: w + INK)
}
// 结构式中双键（两条平行短线，perp 为垂直偏移像素）
#let dbond(u, a, b, dy: 0, off: 2.8, w: 1.3pt) = {
  let dx = b.at(0) - a.at(0)
  let dyv = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dyv * dyv)
  let nx = -dyv / len * off
  let ny = dx / len * off
  bond(u, (a.at(0) + nx, a.at(1) + ny), (b.at(0) + nx, b.at(1) + ny), dy: dy, w: w)
}
// 结构式原子/基团文字（x/y 像素，size 默认 7.5pt）
#let atom(u, x, y, body, dy: 0, size: 7.5pt, anchor: "center") = {
  draw.content((x * u, -(y + dy) * u), text(size: size, fill: INK, weight: "regular", body), anchor: anchor)
}

// ============================================================
//  正中矢状面脑基底（下丘脑/垂体/多巴胺通路系列，1024x462 像素坐标）
//  原图：灰褐色大脑正中矢状切面（额叶在左、小脑在右下、脑干向下）。
//  dx 为整体横向平移像素（VTA/中脑边缘通路图相对本基底左移 61px）。
// ============================================================
#let BRAIN-GRAY = rgb("#beb7ab")
#let BRAIN-TAUPE = rgb("#8c8479")
#let BRAIN-CREAM = rgb("#e0d7ca")
#let BRAIN-DARK = rgb("#3a3632")

// 由三次贝塞尔分段（每段为 (起点, 终点, 控制点1, 控制点2)）采样生成折线点集
#let sample-segs(segs, Q, n: 5) = {
  let pts = ()
  for s in segs {
    let (p0, p3, p1, p2) = (s.at(0), s.at(1), s.at(2), s.at(3))
    for k in range(n) {
      let t = k / n
      let mt = 1 - t
      let bx = mt * mt * mt * p0.at(0) + 3 * mt * mt * t * p1.at(0) + 3 * mt * t * t * p2.at(0) + t * t * t * p3.at(0)
      let by = mt * mt * mt * p0.at(1) + 3 * mt * mt * t * p1.at(1) + 3 * mt * t * t * p2.at(1) + t * t * t * p3.at(1)
      pts.push(Q(bx, by))
    }
  }
  pts
}

// 正中矢状面脑（含大脑皮质、胼胝体、侧脑室、丘脑轮廓、脑干、小脑）
#let brain-medial(u, dx: 0) = {
  let Q(x, y) = ((x + dx) * u, -y * u)
  // ---------- 1. 大脑 + 脑干 + 小脑外轮廓（闭合贝塞尔链）----------
  let outline = (
    ((317, 238), (438, 54), (316, 160), (360, 100)),
    ((438, 54), (575, 6), (482, 32), (530, 15)),
    ((575, 6), (676, 15), (615, 4), (650, 8)),
    ((676, 15), (780, 58), (715, 22), (752, 38)),
    ((780, 58), (842, 156), (808, 88), (828, 130)),
    ((842, 156), (867, 282), (858, 185), (866, 240)),
    ((867, 282), (860, 330), (868, 300), (865, 315)),
    ((860, 330), (810, 395), (855, 355), (835, 380)),
    ((810, 395), (766, 415), (790, 405), (775, 412)),
    ((766, 415), (755, 440), (762, 425), (760, 435)),
    ((755, 440), (660, 460), (735, 455), (690, 462)),
    ((660, 460), (637, 395), (650, 460), (645, 425)),
    ((637, 395), (540, 368), (610, 385), (575, 375)),
    ((540, 368), (458, 305), (490, 355), (462, 330)),
    ((458, 305), (384, 303), (440, 310), (410, 305)),
    ((384, 303), (317, 238), (345, 292), (322, 268)),
  )
  let op = sample-segs(outline, Q, n: 5)
  draw.line(..op, close: true, fill: BRAIN-GRAY, stroke: 2.2pt + INK)

  // ---------- 2. 颞叶底面（深灰褐色）----------
  let temp = (Q(348, 292), Q(378, 302), Q(428, 298), Q(468, 304), Q(500, 328),
              Q(490, 350), Q(452, 353), Q(398, 345), Q(366, 326))
  draw.line(..temp, close: true, fill: BRAIN-TAUPE, stroke: 1.6pt + INK)

  // ---------- 3. 中脑/被盖深灰褐区（丘脑下方、脑干前方）----------
  let teg = (Q(505, 270), Q(530, 256), Q(590, 252), Q(640, 266), Q(662, 290),
             Q(650, 322), Q(620, 342), Q(575, 344), Q(530, 332), Q(506, 306))
  draw.line(..teg, close: true, fill: BRAIN-TAUPE, stroke: 1.6pt + INK)
  // 被盖内的浅色网状纹理（原图细碎高光）
  for (x0, y0, x1, y1) in ((530, 290, 560, 300), (560, 305, 600, 310), (590, 280, 630, 288), (540, 315, 580, 322)) {
    draw.bezier(Q(x0, y0), Q(x1, y1), Q((x0 + x1) / 2, y0 - 8), Q((x0 + x1) / 2, y1 + 8), stroke: 1.2pt + BRAIN-CREAM)
  }

  // ---------- 4. 小脑（右下，深灰褐 + 米色叶片）----------
  let cer = (Q(652, 268), Q(700, 250), Q(790, 258), Q(842, 292), Q(864, 336),
             Q(852, 378), Q(805, 402), Q(742, 402), Q(692, 380), Q(660, 338), Q(646, 300))
  draw.line(..cer, close: true, fill: BRAIN-TAUPE, stroke: 2.0pt + INK)
  // 小脑叶片：米色波状“生命树”带（深色描边 + 米色芯线），以及少量纵向分支
  let folia = (
    (Q(672, 292), Q(846, 282), Q(730, 272), Q(800, 274)),
    (Q(660, 318), Q(858, 304), Q(730, 294), Q(810, 292)),
    (Q(658, 344), Q(862, 330), Q(730, 318), Q(810, 316)),
    (Q(666, 370), Q(850, 354), Q(740, 342), Q(810, 340)),
    (Q(690, 390), Q(830, 378), Q(750, 372), Q(800, 366)),
  )
  for f in folia {
    draw.bezier(f.at(0), f.at(1), f.at(2), f.at(3), stroke: (paint: BRAIN-DARK, thickness: 4.6pt, cap: "round"))
    draw.bezier(f.at(0), f.at(1), f.at(2), f.at(3), stroke: (paint: BRAIN-CREAM, thickness: 2.6pt, cap: "round"))
  }
  // 小脑纵裂（短而弯曲，仅分布于叶片中央区，避免网格感）
  for (xx, y0, y1) in ((724, 306, 352), (766, 300, 364), (808, 298, 350)) {
    draw.bezier(Q(xx, y0), Q(xx - 6, y1), Q(xx - 10, (y0 + y1) / 2), Q(xx + 8, (y0 + y1) / 2),
                stroke: (paint: BRAIN-CREAM, thickness: 2.0pt, cap: "round"))
  }
  // 小脑下叶（较深色区域）
  draw.bezier(Q(680, 352), Q(850, 362), Q(740, 336), Q(820, 386), stroke: 1.6pt + INK)
  draw.bezier(Q(700, 386), Q(820, 378), Q(740, 400), Q(790, 392), stroke: 1.4pt + INK)

  // ---------- 5. 脑干（米色，自间脑下方延伸至延髓）----------
  let bs = (Q(585, 288), Q(630, 276), Q(665, 290), Q(690, 326), Q(678, 362),
            Q(664, 402), Q(668, 462), Q(640, 462), Q(628, 402), Q(612, 352), Q(590, 322))
  draw.line(..bs, close: true, fill: BRAIN-CREAM, stroke: 2.0pt + INK)
  // 脑桥与延髓的浅色分界弧线
  draw.bezier(Q(636, 330), Q(676, 336), Q(656, 326), Q(668, 334), stroke: 1.3pt + BRAIN-DARK)
  draw.bezier(Q(644, 404), Q(668, 410), Q(656, 400), Q(664, 408), stroke: 1.3pt + BRAIN-DARK)

  // ---------- 6. 胼胝体（米色弓形带，带深色描边）----------
  let cc = (
    ((452, 232), (520, 160), (448, 196), (474, 168)),
    ((520, 160), (642, 152), (560, 141), (600, 141)),
    ((642, 152), (706, 190), (680, 155), (704, 168)),
    ((706, 190), (712, 224), (712, 202), (714, 214)),
  )
  for s in cc {
    draw.bezier(Q(s.at(0).at(0), s.at(0).at(1)), Q(s.at(1).at(0), s.at(1).at(1)),
                Q(s.at(2).at(0), s.at(2).at(1)), Q(s.at(3).at(0), s.at(3).at(1)),
                stroke: (paint: INK, thickness: 18pt, cap: "round", join: "round"))
  }
  for s in cc {
    draw.bezier(Q(s.at(0).at(0), s.at(0).at(1)), Q(s.at(1).at(0), s.at(1).at(1)),
                Q(s.at(2).at(0), s.at(2).at(1)), Q(s.at(3).at(0), s.at(3).at(1)),
                stroke: (paint: BRAIN-CREAM, thickness: 13.5pt, cap: "round", join: "round"))
  }

  // ---------- 7. 侧脑室（胼胝体下方的深灰褐腔隙）----------
  let vent = (Q(492, 200), Q(520, 180), Q(585, 174), Q(632, 186), Q(646, 204),
              Q(630, 222), Q(580, 228), Q(520, 226), Q(496, 216))
  draw.line(..vent, close: true, fill: rgb("#6f6a62"), stroke: 1.6pt + INK)
  // 穹窿（脑室内米色细带）
  draw.bezier(Q(508, 214), Q(560, 196), Q(528, 204), Q(545, 196), stroke: 5pt + BRAIN-CREAM)
  draw.bezier(Q(560, 196), Q(625, 208), Q(590, 196), Q(610, 202), stroke: 5pt + BRAIN-CREAM)

  // ---------- 8. 皮质脑沟纹理（深色细曲线）----------
  let sulci = (
    ((360, 180), (400, 150), (408, 150), (430, 130)),
    ((430, 130), (470, 104), (448, 116), (458, 108)),
    ((400, 220), (450, 190), (422, 204), (438, 194)),
    ((470, 210), (520, 180), (490, 196), (506, 188)),
    ((355, 245), (400, 230), (372, 240), (386, 234)),
    ((470, 250), (520, 244), (490, 248), (506, 246)),
    ((540, 118), (600, 96), (564, 104), (580, 98)),
    ((620, 104), (680, 112), (646, 104), (664, 108)),
    ((560, 140), (620, 160), (584, 144), (606, 152)),
    ((660, 150), (720, 160), (686, 150), (706, 156)),
    ((700, 120), (750, 148), (720, 128), (738, 140)),
    ((750, 190), (810, 200), (776, 190), (796, 194)),
    ((720, 230), (790, 244), (750, 232), (770, 238)),
    ((650, 220), (700, 210), (670, 218), (686, 214)),
    ((760, 260), (830, 268), (790, 262), (812, 266)),
    ((800, 300), (850, 306), (820, 302), (838, 304)),
    ((580, 230), (620, 250), (596, 236), (610, 244)),
    ((360, 270), (392, 286), (376, 276), (384, 282)),
    ((820, 150), (842, 190), (830, 166), (838, 180)),
    ((690, 180), (730, 200), (706, 186), (720, 194)),
    ((430, 100), (458, 84), (444, 90), (450, 88)),
    ((480, 88), (515, 70), (495, 76), (505, 70)),
    ((610, 74), (660, 82), (630, 74), (646, 78)),
    ((720, 82), (762, 108), (738, 90), (750, 98)),
    ((780, 120), (822, 158), (798, 130), (812, 144)),
    ((700, 196), (745, 216), (716, 200), (732, 208)),
    ((600, 200), (646, 192), (618, 198), (634, 194)),
    ((520, 96), (560, 78), (536, 84), (548, 78)),
    ((640, 130), (688, 134), (660, 130), (676, 132)),
    ((745, 172), (790, 180), (762, 172), (778, 176)),
    ((770, 224), (822, 232), (790, 226), (808, 230)),
    ((430, 160), (466, 140), (444, 148), (456, 142)),
    ((530, 128), (558, 112), (540, 120), (550, 114)),
  )
  for s in sulci {
    draw.bezier(Q(s.at(0).at(0), s.at(0).at(1)), Q(s.at(1).at(0), s.at(1).at(1)),
                Q(s.at(2).at(0), s.at(2).at(1)), Q(s.at(3).at(0), s.at(3).at(1)),
                stroke: (paint: BRAIN-DARK, thickness: 1.6pt, cap: "round"))
  }
  // 颞叶内脑回
  draw.bezier(Q(372, 318), Q(450, 330), Q(400, 316), Q(430, 326), stroke: 1.3pt + BRAIN-DARK)
  draw.bezier(Q(392, 336), Q(462, 338), Q(420, 342), Q(442, 338), stroke: 1.3pt + BRAIN-DARK)

  // ---------- 9. 丘脑轮廓（灰色椭圆，高亮图会在其上覆色）----------
  draw.circle(Q(579, 219), radius: (33 * u, 19 * u), fill: rgb("#b3ada2"), stroke: 1.6pt + INK)
  // 下丘脑区原始轮廓（灰褐色三角形区域）
  let hypo = (Q(520, 255), Q(528, 238), Q(548, 229), Q(574, 227), Q(596, 240),
              Q(598, 258), Q(585, 274), Q(565, 282), Q(548, 288), Q(534, 280), Q(525, 268))
  draw.line(..hypo, close: true, fill: BRAIN-TAUPE, stroke: 1.5pt + INK)

  // ---------- 10. 外轮廓再描一遍（保证边缘清晰）----------
  draw.line(..op, close: true, fill: none, stroke: 2.2pt + INK)
}

// 线性插值（像素点）
#let lerp2(a, b, t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)
// 曲线白色箭头（黑色描边）：s→e 的三次贝塞尔，控制点 c1、c2（像素坐标）
#let wbezier-arrow(u, s, e, c1, c2, lw: 3.4pt) = {
  let Q(p) = (p.at(0) * u, -p.at(1) * u)
  draw.bezier(Q(s), Q(e), Q(c1), Q(c2), stroke: lw + INK,
              mark: (end: ">", fill: white, scale: 0.85))
  // 截短贝塞尔（t=0.88）并覆以白色芯线，保留箭头为白底黑边
  let t = 0.88
  let p01 = lerp2(s, c1, t)
  let p12 = lerp2(c1, c2, t)
  let p23 = lerp2(c2, e, t)
  let p012 = lerp2(p01, p12, t)
  let p123 = lerp2(p12, p23, t)
  let pt = lerp2(p012, p123, t)
  draw.bezier(Q(s), Q(pt), Q(p01), Q(p012), stroke: (lw - 1.7pt) + white)
}

// 白色箭头（黑色描边）的标注引出箭头：a→b 为像素坐标
#let callout-arrow(u, a, b, dy: 0, lw: 3.4pt) = {
  let (ax, ay) = a
  let (bx, by) = b
  draw.line((ax * u, -(ay + dy) * u), (bx * u, -(by + dy) * u), stroke: lw + INK,
            mark: (end: ">", fill: white, scale: 0.85))
  // 白色内芯（在箭头前留空，保持箭头为白底黑边）
  let vx = bx - ax
  let vy = by - ay
  let len = calc.sqrt(vx * vx + vy * vy)
  let k = (len - 11) / len
  draw.line((ax * u, -(ay + dy) * u), ((ax + vx * k) * u, -((ay + vy * k) + dy) * u), stroke: (lw - 1.8pt) + white)
}
