// =====================================================================
// 图 11.14 —— 褪黑素（MLT, melatonin）的放射防护机制总览：
// 膜受体 MT1/2 → 钙/钙调蛋白 → 抑制 NOS1/RNS；抑制辐射诱导 ROS；
// 下调炎症介质（IL-6/IL-8/COX-2/NO）、抑制 NF-κB 与 TLRs 通路 →
// 改善炎症反应；经 PEPT1/2 进入线粒体，改善膜电位、抑制 MPTP →
// 减少细胞色素 C 释放/凋亡；刺激内源性抗氧化酶与 DNA 修复 →
// 维持基因组完整性、减少染色体畸变。
// 原图：fig_11.14.png（1248×818 px）
// 褪黑素结构用 typed-smiles；其余细胞/细胞器/蛋白为简化矢量示意。
// 画布单位按键长 24 px 归一（P 把像素除以 24）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1248
#let H = 818
#let wcm = 16
#let u = wcm / W
#let bond = 24
#let L0 = bond * u
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let P(x, y) = (x / bond, -y / bond)
#let T(x, y, s, size: 7pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let purple = rgb("#3a1a6a")
#let pink = rgb("#e8c8d8")
#let lpink = rgb("#f4e4ec")
#let lbg = rgb("#e8eef8")
#let ink = rgb("#1a1a1a")
#let orange = rgb("#d88a1a")
#let MLT = "COc1ccc2[nH]cc(CCNC(C)=O)c2c1"

// 基本图形
#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(32) {
    let a = i / 32 * 2 * calc.pi
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
#let rrect(x1, y1, x2, y2, fill: none, stroke: none, th: 1pt, rad: 6) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) }, radius: rad / bond)
// 多行居中文字
#let lines(cx, y0, rows, size: 7pt, lh: 20, fill: ink, weight: "regular") = {
  for i in range(rows.len()) {
    T(cx, y0 + i * lh, rows.at(i), size: size, fill: fill, weight: weight)
  }
}
// 紫边框文字框
#let pbox(x1, y1, x2, y2, rows, size: 7.2pt) = {
  rrect(x1, y1, x2, y2, fill: white, stroke: purple, th: 2pt, rad: 4)
  lines((x1 + x2) / 2, (y1 + y2) / 2 - (rows.len() - 1) * 10, rows, size: size, lh: 19)
}
// 箭头（实线/虚线）
#let arw(x1, y1, x2, y2, fill: ink, th: 1.4pt, s: 10, dash: none) = {
  L(x1, y1, x2, y2, fill: fill, th: th, dash: dash)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  L(x2, y2, x2 - ux * s - uy * s * 0.55, y2 - uy * s + ux * s * 0.55, fill: fill, th: th)
  L(x2, y2, x2 - ux * s + uy * s * 0.55, y2 - uy * s - ux * s * 0.55, fill: fill, th: th)
}
// 抑制（T 形横杠）
#let tbar(x, y, len: 22, fill: ink, th: 1.6pt) = L(x, y - len / 2, x, y + len / 2, fill: fill, th: th)
// 小号 MLT 结构（缩放后放置）
#let mlt_small(cx, cy, sc: 0.42) = {
  draw.group({
    draw.translate(P(cx, cy))
    draw.scale(sc)
    smiles-cetz(MLT, origin: (0, 0), color: false, font-size: 7pt, bond-stroke: 1.0pt)
  })
}
// 小号紫色 MLT 胶囊
#let mlt_pill(x1, y1, x2, y2, size: 7pt) = {
  rrect(x1, y1, x2, y2, fill: rgb("#7a3a9a"), rad: 5)
  T((x1 + x2) / 2, (y1 + y2) / 2, [MLT], size: size, fill: white, weight: "bold")
}

#context canvas(length: L0 * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧竖排分区标签 =================
  draw.content(P(20, 105), text(size: 6.6pt, fill: purple, weight: "bold", rotate(-90deg, reflow: true)[胞外]))
  draw.content(P(20, 186), text(size: 6.6pt, fill: purple, weight: "bold", rotate(-90deg, reflow: true)[质膜]))
  draw.content(P(18, 258), text(size: 6.6pt, fill: purple, weight: "bold", rotate(-90deg, reflow: true)[胞内]))
  draw.content(P(18, 530), text(size: 6.6pt, fill: purple, weight: "bold", rotate(-90deg, reflow: true)[细胞核]))

  // ================= 顶部：MLT 胶囊与褪黑素分子结构 =================
  mlt_pill(68, 8, 148, 42, size: 10pt)
  smiles-cetz(MLT, origin: P(132, 100), color: false, font-size: 7pt, bond-stroke: 1.1pt)

  // ================= 质膜：两排蓝灰小圆点（弧状双分子层） =================
  for (cy0, phase) in ((165, 0), (180, 0)) {
    for i in range(0, 40) {
      let t = i / 39
      let x = 35 + t * 360
      let y = cy0 - 18 * calc.sin(t * calc.pi) + (if phase == 0 { 0 } else { 0 })
      draw.circle(P(x, y), radius: 4 / bond, fill: rgb("#cfd8ec"), stroke: (paint: rgb("#a8b8d4"), thickness: 0.6pt))
    }
  }
  // 膜左端的小圆弧（磷脂头部示意图）
  for i in range(0, 8) {
    draw.circle(P(35 + i * 8, 150 - i * 2), radius: 4 / bond, fill: rgb("#cfd8ec"), stroke: (paint: rgb("#a8b8d4"), thickness: 0.6pt))
    draw.circle(P(35 + i * 8, 190 - i * 3), radius: 4 / bond, fill: rgb("#cfd8ec"), stroke: (paint: rgb("#a8b8d4"), thickness: 0.6pt))
  }
  // 核膜弧（左下与中下淡蓝粗弧）
  for (cx, cy, r, a0, a1) in ((60, 520, 120, 300, 420), (350, 560, 90, 320, 400), (330, 700, 110, 280, 360)) {
    let prev = P(cx + r * calc.cos(a0 * 1deg), cy - r * calc.sin(a0 * 1deg))
    for i in range(1, 21) {
      let a = (a0 + (a1 - a0) * i / 20) * 1deg
      let pt = P(cx + r * calc.cos(a), cy - r * calc.sin(a))
      draw.line(prev, pt, stroke: (paint: rgb("#cfe4f4"), thickness: 8pt))
      prev = pt
    }
  }
  // 膜受体 MT1/2（橙色 Y 形）
  L(102, 128, 102, 195, fill: orange, th: 7pt)
  L(102, 150, 80, 122, fill: orange, th: 6pt)
  L(102, 150, 124, 122, fill: orange, th: 6pt)
  disc(80, 120, 8, fill: orange)
  disc(124, 120, 8, fill: orange)
  T(136, 230, [MT1/2], size: 8pt, fill: orange, weight: "bold")

  // ================= 钙/钙调蛋白复合物 =================
  mlt_pill(255, 243, 300, 263, size: 6.5pt)
  mlt_small(266, 279, sc: 0.38)
  // 复合物（紫/蓝团块）
  disc(248, 320, 16, fill: rgb("#b0a0d8"))
  disc(266, 312, 14, fill: rgb("#c8a8d8"))
  disc(240, 330, 12, fill: rgb("#8a9ad0"))
  disc(262, 332, 12, fill: rgb("#a8b0e0"))
  T(290, 322, [Ca#super[2+]], size: 6.6pt, fill: rgb("#7a4a9a"))
  T(250, 375, [钙/钙调蛋白], size: 7.2pt, weight: "bold")
  T(250, 392, [复合物], size: 7.2pt, weight: "bold")
  // 抑制 NOS1 框
  pbox(370, 300, 515, 373, ("抑制 NOS1", "介导的 RNS", "生成"), size: 7.2pt)
  L(272, 337, 352, 337, fill: ink, th: 1.6pt)
  tbar(352, 337, len: 22)

  // ================= 中央：MLT 抑制 ROS 与炎症介质 =================
  // 淡蓝背景区
  rrect(450, 105, 1100, 270, fill: lbg, rad: 12)
  // 左侧蓝色小球簇
  for (cx, cy, r) in ((470, 160, 9), (486, 152, 8), (482, 175, 8), (500, 165, 7), (492, 188, 7), (505, 148, 6)) {
    disc(cx, cy, r, fill: rgb("#8ac8f0"))
  }
  // IL-6 等（向下箭头旁）
  L(600, 112, 600, 142, fill: ink, th: 1.6pt)
  L(594, 134, 600, 142, fill: ink, th: 1.6pt)
  L(606, 134, 600, 142, fill: ink, th: 1.6pt)
  lines(624, 120, ("IL-6,", "IL-8,", "COX-2,", "NO"), size: 7.4pt, lh: 24, weight: "bold")
  // 下调炎症介质框
  pbox(500, 200, 720, 255, ("下调炎症介质",), size: 8pt)
  // NF-κB 胶囊 + DNA
  rrect(760, 144, 840, 180, fill: rgb("#8a4aa8"), rad: 16)
  T(800, 162, [NF-κB], size: 8.4pt, fill: white, weight: "bold")
  // DNA 双链（紫/红）
  for (yy, col) in ((185, purple), (194, rgb("#c04a6a"))) {
    let prev = P(768, yy)
    for i in range(1, 27) {
      let t = i / 26
      let x = 768 + t * 132
      let y = yy + 4 * calc.sin(t * 4 * 2 * calc.pi)
      draw.line(prev, P(x, y), stroke: (paint: col, thickness: 1.8pt))
      prev = P(x, y)
    }
  }
  // 蓝色箭头
  L(840, 160, 915, 160, fill: rgb("#5aacd8"), th: 2.4pt)
  L(906, 152, 915, 160, fill: rgb("#5aacd8"), th: 2.4pt)
  L(906, 168, 915, 160, fill: rgb("#5aacd8"), th: 2.4pt)
  // 抑制 NF-κB 框
  pbox(740, 200, 925, 252, ("抑制 NF-κB", "表达"), size: 8pt)
  // TLR 受体图标（紫）
  L(1000, 140, 1000, 195, fill: rgb("#7a3a8a"), th: 6pt)
  L(1000, 158, 986, 148, fill: rgb("#7a3a8a"), th: 4pt)
  L(1000, 158, 1014, 148, fill: rgb("#7a3a8a"), th: 4pt)
  for (cx, cy, r) in ((972, 150, 6), (1045, 140, 6), (1060, 152, 6), (1072, 168, 6), (1054, 178, 5), (975, 172, 5)) {
    disc(cx, cy, r, fill: rgb("#8ac8f0"))
  }
  // 抑制 TLRs 框
  pbox(935, 200, 1105, 265, ("抑制 TLRs", "介导的信号", "通路"), size: 7.2pt)
  // 顶部：改善炎症反应（虚线框）
  draw.rect(P(650, 30), P(1010, 68), fill: white, stroke: (paint: purple, thickness: 1.2pt, dash: (array: (2pt, 2pt), phase: 0pt)))
  T(830, 49, [改善炎症反应], size: 7.8pt, fill: purple, weight: "bold")
  // 虚线弧：从顶部框连向两侧
  for (x0, y0, cx, cy, x1, y1) in ((650, 50, 560, 60, 470, 112), (1010, 50, 1070, 80, 1105, 120)) {
    let prev = P(x0, y0)
    for i in range(1, 17) {
      let t = i / 16
      let x = (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1
      let y = (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1
      draw.line(prev, P(x, y), stroke: (paint: purple, thickness: 1pt, dash: (array: (2pt, 2pt), phase: 0pt)))
      prev = P(x, y)
    }
  }

  // ================= 中央：MLT 结构 + 抑制 ROS =================
  mlt_small(612, 430, sc: 0.42)
  mlt_pill(600, 468, 646, 490, size: 7pt)
  // 竖直向下的炎症介质信号线（紫）
  L(610, 468, 610, 255, fill: purple, th: 1.6pt)
  L(604, 264, 610, 255, fill: purple, th: 1.6pt)
  L(616, 264, 610, 255, fill: purple, th: 1.6pt)
  // 抑制 ROS 框
  pbox(515, 560, 690, 605, ("抑制辐射诱导的", "ROS 生成"), size: 7.2pt)
  L(610, 560, 610, 495, fill: purple, th: 1.6pt)
  // MLT → NF-κB / TLR 的两条斜箭头
  arw(640, 425, 790, 255, fill: ink, th: 1.4pt, s: 9)
  arw(590, 420, 640, 300, fill: ink, th: 1.4pt, s: 9)

  // ================= 右侧：线粒体、PEPT1/2、MPTP =================
  // 线粒体外形（粉色不规则椭圆）
  disc(805, 540, 115, fill: lpink, stroke: rgb("#c8a8b8"), th: 1.2pt)
  // 线粒体嵴（内侧弯曲线）
  for i in range(5) {
    let prev = P(710 + i * 22, 470)
    for j in range(1, 16) {
      let t = j / 15
      let x = 710 + i * 22 + 30 * calc.sin(t * 2.2 * calc.pi)
      let y = 470 + t * 140
      draw.line(prev, P(x, y), stroke: (paint: rgb("#e8b8c8"), thickness: 3pt))
      prev = P(x, y)
    }
  }
  T(800, 662, [线粒体], size: 8pt, weight: "bold")
  // PEPT1/2（灰块）
  rrect(735, 445, 792, 478, fill: rgb("#b8b8b8"), rad: 6)
  T(764, 462, [PEPT1/2], size: 7.4pt, weight: "bold")
  // MLT 小胶囊（进入线粒体）
  mlt_pill(835, 495, 868, 515, size: 6pt)
  // 虚线弧：MLT → PEPT1/2 → 线粒体内 MLT
  for (pts, dash) in (
    (((655, 470), (700, 462), (730, 462)), true),
    (((795, 462), (840, 430), (860, 480)), true),
    (((860, 560), (880, 585), (910, 590)), true),
  ) {
    let prev = P(pts.at(0).at(0), pts.at(0).at(1))
    for i in range(1, 17) {
      let t = i / 16
      let x = (1 - t) * (1 - t) * pts.at(0).at(0) + 2 * (1 - t) * t * pts.at(1).at(0) + t * t * pts.at(2).at(0)
      let y = (1 - t) * (1 - t) * pts.at(0).at(1) + 2 * (1 - t) * t * pts.at(1).at(1) + t * t * pts.at(2).at(1)
      draw.line(prev, P(x, y), stroke: (paint: ink, thickness: 1.1pt, dash: (array: (2.5pt, 2.5pt), phase: 0pt)))
      prev = P(x, y)
    }
  }
  // 改善线粒体膜电位（虚线框）
  draw.rect(P(855, 525), P(1120, 580), fill: white, stroke: (paint: ink, thickness: 1.1pt, dash: (array: (3pt, 3pt), phase: 0pt)))
  lines(988, 541, ("改善线粒体膜电位", "（Δψm）"), size: 8pt, lh: 22)
  // MPTP（灰斑块）+ 竖排文字
  rrect(905, 585, 945, 645, fill: rgb("#b8b8b8"), rad: 10)
  draw.content(P(925, 615), text(size: 7.4pt, rotate(-90deg, reflow: true)[MPTP]))
  // 到细胞色素 C 释放框的箭头
  arw(945, 640, 1002, 668, fill: purple, th: 1.8pt, s: 10)
  pbox(1005, 635, 1240, 712, ("细胞色素 C 释放", "凋亡因子", "caspase 激活"), size: 8pt)

  // ================= 左下：抗氧化酶 / DNA 修复 / 基因组完整性 =================
  // SOD / GPx / CAT
  T(245, 455, [SOD], size: 8pt, weight: "bold")
  T(245, 485, [GPx], size: 8pt, weight: "bold")
  T(245, 515, [CAT], size: 8pt, weight: "bold")
  // 向上箭头（酶表达上调）
  L(225, 535, 225, 462, fill: ink, th: 1.6pt)
  L(219, 472, 225, 462, fill: ink, th: 1.6pt)
  L(231, 472, 225, 462, fill: ink, th: 1.6pt)
  // 酶复合体图标
  disc(185, 560, 22, fill: rgb("#b0a0d0"))
  disc(205, 575, 18, fill: rgb("#9a8ac0"))
  disc(230, 565, 16, fill: rgb("#c0b0d8"))
  rrect(245, 555, 295, 585, fill: rgb("#c8c8d8"), rad: 4)
  // 框：刺激内源抗氧化酶与 DNA 修复
  pbox(142, 595, 467, 668, ("刺激内源性抗氧化酶", "与 DNA 修复"), size: 8pt)
  // 箭头：框 → 上方
  arw(140, 620, 85, 535, fill: ink, th: 1.4pt, s: 9)
  // 底部 DNA 双螺旋与染色体
  for (yy, col) in ((692, purple), (704, rgb("#8a4aa8"))) {
    let prev = P(48, yy)
    for i in range(1, 23) {
      let t = i / 22
      let x = 48 + t * 128
      let y = yy + 5 * calc.sin(t * 3.5 * 2 * calc.pi)
      draw.line(prev, P(x, y), stroke: (paint: col, thickness: 2pt))
      prev = P(x, y)
    }
  }
  // 染色体（X 形）
  for (cx, col) in ((185, rgb("#c04a8a")), (222, rgb("#8a5ab0"))) {
    L(cx - 9, 675, cx + 9, 715, fill: col, th: 6pt)
    L(cx + 9, 675, cx - 9, 715, fill: col, th: 6pt)
  }
  // 底部框
  pbox(195, 742, 550, 795, ("维持基因组完整性", "减少染色体畸变"), size: 8pt)
  // 左侧长虚线（膜受体 → 染色体）与箭头
  L(95, 250, 95, 690, fill: ink, th: 1.2pt, dash: (array: (3pt, 3pt), phase: 0pt))
  L(95, 690, 140, 695, fill: ink, th: 1.4pt)
  L(130, 688, 140, 695, fill: ink, th: 1.4pt)
  L(130, 702, 140, 695, fill: ink, th: 1.4pt)
  // 小虚线箭头（核内 → 底部框）
  L(196, 700, 196, 740, fill: purple, th: 1.2pt, dash: (array: (2pt, 2pt), phase: 0pt))
})
