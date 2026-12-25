// =====================================================================
// 图 11.5 —— 放射防护（RADIOPROTECTION）的作用靶点与分子机制：
// 左侧：IR exposure → 直接/间接作用 → 自由基形成 → DNA 损伤/断裂；
// 中央：ATM/ATR–CHK1/CHK2–p53 信号通路 → 细胞周期阻滞、DNA 修复、凋亡；
// 四周虚线框：Target: Free radical stress / Oxidative stress /
//   Cellular response / Cell cycle / DNA repair pathway / Cell death。
// 原图：fig_11.5.png（1248×900 px）
// 纯 CeTZ：细胞/细胞核、膜弧、DNA 双螺旋、信号蛋白框、虚线曲线箭头、
// 右侧紫色括条与全部文字逐项重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 900
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.21pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.21pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let blue = rgb("#1a4a9a")
#let orange = rgb("#e08a1a")
#let dborder = rgb("#2a4a8a")
#let lblue = rgb("#cfe8f8")
#let ink = rgb("#1a1a1a")

// 自由多边形
#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
// 线段
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
// 圆（多边形逼近，可填充/描边）
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(48) {
    let a = i / 48 * 2 * calc.pi
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 圆角矩形框
#let rrect(x1, y1, x2, y2, fill: none, stroke: none, th: 1pt, rad: 4) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) }, radius: rad * u)
// 虚线框
#let dbox(x1, y1, x2, y2) = draw.rect(P(x1, y1), P(x2, y2), fill: none, stroke: (paint: dborder, thickness: 1.1pt, dash: (array: (2.5pt, 2.5pt), phase: 0pt)))
// 箭头（实线）
#let arw(x1, y1, x2, y2, fill: ink, th: 1.2pt, s: 8, dash: none) = {
  L(x1, y1, x2, y2, fill: fill, th: th, dash: dash)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  L(x2, y2, x2 - ux * s - uy * s * 0.55, y2 - uy * s + ux * s * 0.55, fill: fill, th: th)
  L(x2, y2, x2 - ux * s + uy * s * 0.55, y2 - uy * s - ux * s * 0.55, fill: fill, th: th)
}
// 曲线箭头（二次贝塞尔采样）
#let carw(x0, y0, cx, cy, x1, y1, fill: ink, th: 1.1pt, dash: none, s: 9) = {
  let prev = P(x0, y0)
  for i in range(1, 25) {
    let t = i / 24
    let x = (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1
    let y = (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1
    draw.line(prev, P(x, y), stroke: (paint: fill, thickness: th, dash: dash))
    prev = P(x, y)
  }
  // 末端箭头
  let dx = x1 - cx
  let dy = y1 - cy
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  L(x1, y1, x1 - ux * s - uy * s * 0.55, y1 - uy * s + ux * s * 0.55, fill: fill, th: th)
  L(x1, y1, x1 - ux * s + uy * s * 0.55, y1 - uy * s - ux * s * 0.55, fill: fill, th: th)
}
// 蛋白名称小框
#let pbox(x1, y1, x2, y2, name, fill: rgb("#b8d8f0"), stroke: dborder, size: 6.3pt) = {
  rrect(x1, y1, x2, y2, fill: fill, stroke: stroke, th: 1pt, rad: 8)
  T((x1 + x2) / 2, (y1 + y2) / 2, name, size: size)
}
// 磷酸化 P 黄圈
#let pcircle(x, y) = {
  disc(x, y, 9.5, fill: rgb("#f2d24a"), stroke: rgb("#c08a1a"), th: 1pt)
  T(x, y, [P], size: 5.4pt)
}
// DNA 双螺旋（横向）
#let helix(x1, x2, y, amp: 7, fill: rgb("#8a8a8a")) = {
  let prev1 = P(x1, y)
  let prev2 = P(x1, y)
  for i in range(1, 61) {
    let t = i / 60
    let x = x1 + (x2 - x1) * t
    let yy = amp * calc.sin(t * 2.2 * 2 * calc.pi)
    draw.line(prev1, P(x, y + yy), stroke: (paint: fill, thickness: 1.6pt))
    draw.line(prev2, P(x, y - yy), stroke: (paint: fill, thickness: 1.6pt))
    prev1 = P(x, y + yy)
    prev2 = P(x, y - yy)
    if calc.rem(i, 4) == 0 and calc.abs(yy) > 2 {
      draw.line(P(x, y + yy), P(x, y - yy), stroke: (paint: fill, thickness: 0.8pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =====================================================
  // 右侧：RADIOPROTECTION 紫色竖条与大括弧
  // =====================================================
  draw.rect(P(1208, 8), P(1248, 888), fill: rgb("#7a3a8a"), stroke: none)
  draw.content(P(1232, 448), text(size: 7.15pt, fill: white, weight: "bold", rotate(-90deg, reflow: true)[放射防护]))
  // 大括弧（向左的折线），x 1175..1200
  let br = ((1198, 14), (1178, 18), (1178, 430), (1158, 450), (1178, 470), (1178, 884), (1198, 888))
  for i in range(br.len() - 1) {
    L(br.at(i).at(0), br.at(i).at(1), br.at(i + 1).at(0), br.at(i + 1).at(1), fill: rgb("#7a3a8a"), th: 2pt)
  }

  // =====================================================
  // 顶部两个虚线框
  // =====================================================
  dbox(255, 14, 640, 118)
  T(445, 30, [靶点：自由基应激], size: 6.66pt, fill: orange, weight: "bold")
  T(268, 54, [清除自由基], size: 6.21pt, anchor: "west")
  T(268, 76, [上调抗氧化基因表达], size: 6.21pt, anchor: "west")
  T(268, 98, [免疫调节活性], size: 6.21pt, anchor: "west")

  dbox(775, 16, 1145, 120)
  T(960, 31, [靶点：氧化应激], size: 6.66pt, fill: orange, weight: "bold")
  T(788, 55, [抑制脂质过氧化], size: 6.21pt, anchor: "west")
  T(788, 77, [抑制内质网应激], size: 6.21pt, anchor: "west")
  T(788, 99, [阻止蛋白质错误折叠], size: 6.21pt, anchor: "west")

  // =====================================================
  // 左侧：质膜、IR exposure、直接/间接作用
  // =====================================================
  // 质膜双弧（两条同心弧，圆心约 (175,330)）
  for rr in (168, 178) {
    let prev = P(20, 330 - rr * 0.42)
    for i in range(1, 31) {
      let a = (118 + i * 2.0) * 1deg
      let x = 172 + rr * calc.cos(a)
      let y = 335 - rr * calc.sin(a)
      draw.line(prev, P(x, y), stroke: (paint: rgb("#b8b8b8"), thickness: 1.2pt))
      prev = P(x, y)
    }
  }
  // 竖直/斜向标签
  draw.content(P(72, 168), text(size: 6.21pt, rotate(-55deg, reflow: true)[细胞膜]))
  draw.content(P(28, 335), text(size: 6.21pt, fill: orange, rotate(-70deg, reflow: true)[IR 暴露]))
  // 橙色弧形箭头（沿膜）
  carw(25, 360, 5, 250, 90, 235, fill: orange, th: 1.2pt, s: 8)
  // 两个倾斜虚线框 Indirect / Direct
  draw.content(P(120, 258), text(size: 5.2pt, rotate(-32deg, reflow: true)[#box(stroke: (paint: ink, thickness: 0.8pt, dash: (array: (2pt, 2pt), phase: 0pt)), inset: 3pt)[间接]]))
  draw.content(P(188, 300), text(size: 5.2pt, rotate(-32deg, reflow: true)[#box(stroke: (paint: ink, thickness: 0.8pt, dash: (array: (2pt, 2pt), phase: 0pt)), inset: 3pt)[直接]]))
  // 橙色弯箭头：Indirect → 自由基形成
  carw(198, 285, 215, 245, 222, 215, fill: orange, th: 1.2pt, s: 8)
  // Direct → DNA damage
  carw(240, 316, 285, 330, 322, 362, fill: orange, th: 1.2pt, s: 8)

  // Free radical formation 竖排（读向自下而上）
  draw.content(P(228, 190), text(size: 5.33pt, fill: blue, weight: "bold", rotate(-90deg, reflow: true)[自由基形成]))
  // 水分子图标（红 O + 两个灰 H）
  disc(285, 112, 14, fill: rgb("#d84a4a"))
  T(285, 112, [O], size: 5.2pt, fill: white, weight: "bold")
  disc(258, 130, 9, fill: rgb("#c8c8c8"))
  T(258, 130, [H], size: 4.95pt)
  disc(312, 128, 9, fill: rgb("#c8c8c8"))
  T(312, 128, [H], size: 4.95pt)
  L(271, 139, 280, 122, fill: rgb("#8a8a8a"), th: 2pt)
  L(299, 139, 291, 122, fill: rgb("#8a8a8a"), th: 2pt)
  // 向下箭头到自由基簇
  arw(280, 148, 278, 185, fill: ink, th: 1.4pt, s: 8)
  // 自由基簇（几个灰色带齿小圆）
  for (cx, cy) in ((262, 205), (285, 218), (270, 238)) {
    disc(cx, cy, 8, fill: rgb("#8a8a8a"))
    disc(cx, cy, 4, fill: rgb("#d8d8d8"))
  }
  // 小自由基（虚线）→ DNA damage 盒
  disc(350, 318, 10, fill: rgb("#8a8a8a"))
  disc(350, 318, 5, fill: rgb("#e0e0e0"))
  arw(350, 330, 330, 360, fill: ink, th: 1.0pt, s: 6, dash: (array: (2pt, 2pt), phase: 0pt))
  // 弯箭头 自由基簇 → 小自由基
  carw(300, 230, 345, 240, 350, 302, fill: ink, th: 1.1pt, s: 8)

  // 浅蓝：自由基形成背景块
  // （放在文字与图标之下略有色块：x 252..300，y 70..255）
  // 先画会覆盖，故此处省略背景块，保留白色

  // DNA damage 盒
  rrect(215, 342, 432, 462, fill: lblue, stroke: none)
  // DNA 双螺旋（灰）
  helix(222, 425, 392, amp: 8, fill: rgb("#8a8a8a"))
  // 损伤处绿色光晕
  disc(302, 388, 24, fill: rgb("#b8e8a0"))
  disc(302, 388, 12, fill: rgb("#6ac84a"))
  // 绿色放射线
  for i in range(8) {
    let a = i * 45deg
    L(302 + 16 * calc.cos(a), 388 + 16 * calc.sin(a), 302 + 26 * calc.cos(a), 388 + 26 * calc.sin(a), fill: rgb("#4a9a3a"), th: 1.4pt)
  }
  T(306, 441, [DNA 损伤], size: 5.33pt, fill: blue, weight: "bold")

  // =====================================================
  // 中央大括号（DNA damage 右侧 → 细胞）
  // =====================================================
  let cb = ((440, 142), (455, 150), (455, 300), (468, 315), (455, 330), (455, 440), (440, 450))
  for i in range(cb.len() - 1) {
    L(cb.at(i).at(0), cb.at(i).at(1), cb.at(i + 1).at(0), cb.at(i + 1).at(1), fill: rgb("#5a3a8a"), th: 1.6pt)
  }

  // =====================================================
  // 中央：细胞、细胞核、DNA 断裂与 ATM/ATR–CHK–p53 通路
  // =====================================================
  // 细胞外形（浅蓝大圆角块，x 505..790，y 120..470）
  rrect(505, 120, 790, 470, fill: rgb("#d6ecf8"), stroke: rgb("#a8d0e8"), th: 1pt, rad: 30)
  // 细胞核（淡蓝椭圆，中心 648,280，rx 115，ry 150）
  disc(648, 278, 132, fill: rgb("#eaf4fc"), stroke: rgb("#c2e0f0"), th: 1pt)
  // 核内顶部弯曲染色质（灰蓝弧带）
  let prev = P(560, 190)
  for i in range(1, 26) {
    let t = i / 25
    let x = 560 + t * 190
    let y = 188 - 32 * calc.sin(t * calc.pi)
    draw.line(prev, P(x, y), stroke: (paint: rgb("#b8c8d8"), thickness: 10pt))
    prev = P(x, y)
  }
  // 右上方内质网/膜结构（浅蓝湾曲线与绿色小体）
  for k in range(3) {
    let prev2 = P(705 + k * 8, 108)
    for i in range(1, 20) {
      let t = i / 19
      let x = 705 + k * 8 + t * 70
      let y = 105 + k * 10 + 22 * calc.sin(t * 2 * calc.pi)
      draw.line(prev2, P(x, y), stroke: (paint: rgb("#9ad0e8"), thickness: 5pt))
      prev2 = P(x, y)
    }
  }
  for (cx, cy) in ((702, 96), (716, 112), (706, 128), (724, 130), (732, 100)) {
    disc(cx, cy, 6, fill: rgb("#4aa0b8"))
    disc(cx, cy, 2, fill: rgb("#2a7088"))
  }
  // 核内 DNA 双链（水平）与断裂
  L(528, 232, 612, 232, fill: rgb("#8a8a8a"), th: 1.3pt)
  L(528, 242, 612, 242, fill: rgb("#8a8a8a"), th: 1.3pt)
  L(688, 232, 776, 232, fill: rgb("#8a8a8a"), th: 1.3pt)
  L(688, 242, 776, 242, fill: rgb("#8a8a8a"), th: 1.3pt)
  for x in range(536, 606, step: 8) {
    L(x, 232, x, 242, fill: rgb("#8a8a8a"), th: 0.8pt)
    L(x + 4, 232, x + 4, 242, fill: rgb("#8a8a8a"), th: 0.8pt)
  }
  for x in range(694, 772, step: 8) {
    L(x, 232, x, 242, fill: rgb("#8a8a8a"), th: 0.8pt)
    L(x + 4, 232, x + 4, 242, fill: rgb("#8a8a8a"), th: 0.8pt)
  }
  // 断裂处绿色碎片与光晕
  disc(650, 238, 26, fill: rgb("#d8f0c8"))
  for (dx, dy) in ((-14, -8), (6, -10), (-6, 4), (12, 0), (-16, 8), (2, 10), (16, 12), (-2, -18)) {
    L(650 + dx, 238 + dy, 656 + dx, 244 + dy, fill: rgb("#3a9a3a"), th: 2.4pt)
  }
  T(650, 202, [DNA 断裂], size: 5.33pt, fill: blue, weight: "bold")

  // ATM / ATR
  pbox(560, 300, 608, 326, "ATM")
  pbox(638, 300, 684, 326, "ATR")
  arw(590, 252, 590, 298, fill: ink, th: 1.2pt, s: 7)
  arw(660, 252, 660, 298, fill: ink, th: 1.2pt, s: 7)
  // CHK2 / CHK1
  pbox(546, 432, 622, 458, "CHK2")
  pbox(610, 362, 656, 386, "CHK1")
  // 左侧 +P 线（自 DNA 至 CHK2）
  L(548, 246, 548, 420, fill: ink, th: 1.2pt)
  arw(548, 420, 548, 432, fill: ink, th: 1.2pt, s: 6)
  T(540, 378, [+P], size: 6.3pt, anchor: "east")
  // ATM → CHK2
  arw(566, 326, 560, 432, fill: ink, th: 1.2pt, s: 6)
  // ATR → CHK1（+P）
  arw(652, 326, 638, 360, fill: ink, th: 1.2pt, s: 6)
  T(640, 340, [+P], size: 6.3pt)
  pcircle(622, 345)
  // CHK2 → p53（+P）
  arw(622, 445, 688, 445, fill: ink, th: 1.2pt, s: 7)
  T(648, 428, [+P], size: 6.3pt)
  // CHK1 → p53（+P）
  arw(646, 386, 684, 432, fill: ink, th: 1.2pt, s: 7)
  T(672, 404, [+P], size: 6.3pt)
  // ATR → p53 直接（+P）
  arw(674, 326, 720, 428, fill: ink, th: 1.2pt, s: 7)
  T(728, 340, [+P], size: 6.3pt)
  // p53 框（浅绿）
  pbox(692, 430, 754, 462, "p53", fill: rgb("#d8f0c8"), stroke: rgb("#4a8a4a"), size: 5.2pt)
  pcircle(688, 422)
  pcircle(752, 422)
  pcircle(688, 445)

  // =====================================================
  // 右中：Target: Cellular response 虚线框
  // =====================================================
  dbox(775, 272, 1140, 420)
  T(960, 290, [靶点：细胞应答], size: 6.66pt, fill: orange, weight: "bold")
  T(792, 316, [抑制细胞死亡], size: 6.21pt, anchor: "west")
  T(792, 340, [提高细胞因子水平], size: 6.21pt, anchor: "west")
  T(792, 364, [调节 p53 的作用], size: 6.21pt, anchor: "west")
  T(792, 388, [免疫调节活性], size: 6.21pt, anchor: "west")

  // =====================================================
  // p53 → 三个下游目标（虚线曲线）
  // =====================================================
  // 左：DNA repair
  carw(715, 462, 620, 560, 545, 662, fill: ink, th: 1.1pt, dash: (array: (3pt, 3pt), phase: 0pt), s: 9)
  // 中：Cell cycle
  carw(690, 466, 688, 560, 688, 648, fill: ink, th: 1.1pt, dash: (array: (3pt, 3pt), phase: 0pt), s: 9)
  // 右：Apoptosis
  carw(760, 462, 890, 560, 958, 660, fill: ink, th: 1.1pt, dash: (array: (3pt, 3pt), phase: 0pt), s: 9)

  // =====================================================
  // 中下：细胞周期环（G1/S/G2/M）
  // =====================================================
  // 分段色环（在圆心 (712,566) 半径约 52 的环带）
  let segs = ((20, 110, rgb("#6ab8b0")), ((-60, 20, rgb("#d87068")), (130, 250, rgb("#e88a8a")), (250, 285, rgb("#d87088"))))
  for (a0, a1, col) in ((20, 110, rgb("#6ab8b0")), (110, 160, rgb("#e88a8a")), (160, 250, rgb("#b8d8e8")), (250, 330, rgb("#e87078")), (330, 380, rgb("#d87088"))) {
    let prev = P(712 + 44 * calc.cos(a0 * 1deg), 566 - 44 * calc.sin(a0 * 1deg))
    for i in range(1, 25) {
      let a = (a0 + (a1 - a0) * i / 24) * 1deg
      let pt = P(712 + 44 * calc.cos(a), 566 - 44 * calc.sin(a))
      draw.line(prev, pt, stroke: (paint: col, thickness: 12pt))
      prev = pt
    }
  }
  // 箭头（环上端指向右）
  T(712, 514, [G1], size: 6.75pt)
  T(758, 566, [S], size: 6.75pt)
  T(660, 566, [M], size: 6.75pt)
  T(712, 622, [G2], size: 6.75pt)
  // S 期内红色小横线（检查点示意）
  L(742, 540, 762, 540, fill: rgb("#c03030"), th: 2pt)
  T(712, 649, [细胞周期阻滞], size: 5.33pt, fill: blue, weight: "bold")

  // Target: Cell cycle 虚线框
  dbox(620, 668, 872, 752)
  T(746, 684, [靶点：细胞周期], size: 6.66pt, fill: orange, weight: "bold")
  T(636, 710, [激活 p53 基因], size: 6.21pt, anchor: "west")
  T(636, 734, [诱导细胞周期阻滞], size: 6.21pt, anchor: "west")

  // =====================================================
  // 左下：DNA repair 图标与虚线框
  // =====================================================
  rrect(443, 678, 623, 770, fill: lblue, stroke: none)
  // 核小体（蓝色团块）
  disc(532, 712, 34, fill: rgb("#8ab8e0"))
  disc(510, 722, 22, fill: rgb("#a8cce8"))
  disc(556, 724, 24, fill: rgb("#a8cce8"))
  // 缠绕 DNA（红/蓝双线）
  for (yy, col) in ((724, rgb("#c04a4a")), (732, rgb("#3a5ab0"))) {
    let prev = P(450, yy)
    for i in range(1, 41) {
      let t = i / 40
      let x = 450 + t * 168
      let y = yy + 10 * calc.sin(t * 3.2 * 2 * calc.pi)
      draw.line(prev, P(x, y), stroke: (paint: col, thickness: 2pt))
      prev = P(x, y)
    }
  }
  T(530, 783, [DNA 修复], size: 5.33pt, fill: blue, weight: "bold")
  dbox(298, 793, 688, 878)
  T(493, 810, [靶点：DNA 修复通路], size: 6.66pt, fill: orange, weight: "bold")
  T(313, 836, [促进 DNA 修复], size: 6.21pt, anchor: "west")
  T(313, 860, [激活修复 DNA 损伤的酶], size: 6.21pt, anchor: "west")

  // =====================================================
  // 右下：Apoptosis 图标与虚线框
  // =====================================================
  rrect(888, 678, 1035, 770, fill: lblue, stroke: none)
  // 凋亡小体（紫灰不规则团与泡状突起）
  for (cx, cy, r) in ((940, 718, 16), (960, 736, 14), (972, 710, 12), (990, 726, 15), (1000, 744, 10), (925, 740, 11), (952, 700, 9), (985, 704, 9)) {
    disc(cx, cy, r, fill: rgb("#8a8ab0"))
  }
  for (cx, cy, r) in ((944, 716, 6), (962, 736, 5), (992, 724, 6), (930, 738, 4)) {
    disc(cx, cy, r, fill: rgb("#b8b8d0"))
  }
  T(962, 783, [凋亡], size: 5.33pt, fill: blue, weight: "bold")
  dbox(725, 793, 1168, 880)
  T(946, 810, [靶点：细胞死亡], size: 6.66pt, fill: orange, weight: "bold")
  T(740, 836, [抑制细胞凋亡], size: 6.21pt, anchor: "west")
  T(740, 860, [抑制促凋亡基因表达], size: 6.21pt, anchor: "west")
  T(740, 884, [激活促存活基因], size: 6.21pt, anchor: "west")
})
