// =====================================================================
// 图 6.11 —— 溶剂的计算机辅助分子设计（CAMD）与过程设计集成框架
//   （上部：三种常用溶剂的结构表；下部：CAMD/过程设计流程示意图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_11.png（1040×1048 px）
//
// 化学结构（琥珀酸二甲酯 DMSU、四氢吡喃酮 THPO、二甲基甲酰胺 DMF、
// 最佳溶剂 THPO）一律用 typed-smiles 生成骨架式；其余流程框、图标、
// 曲线图、三元相图、流程图等均按原图像素坐标（左上原点、y 向下）手绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1040×1048，宽 20 cm
#let W = 20
#let u = W / 1040
#let H = 1048
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn", cjk-latin-spacing: none)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u

// 颜色（取自原图像素）
#let c-ink = rgb("#1f1d1e")
#let c-green = rgb("#92d050")
#let c-blue = rgb("#00b0f0")
#let c-yel = rgb("#fdbd29")
#let c-yel-d = rgb("#f5a800")
#let c-cyan = rgb("#00a9e0")
#let c-bar = rgb("#00a2e8")
#let c-gray = rgb("#7d8287")
#let c-lgray = rgb("#a6a9ac")
#let c-red = rgb("#ed1c24")
#let c-egreen = rgb("#92d050")

// ---------------------------------------------------------------------
// 通用构件
// ---------------------------------------------------------------------

// 椭圆（36 段折线近似）
#let oval(cx, cy, rx, ry, fill-c: none, stroke-c: none) = {
  let pts = ()
  for i in range(36) {
    let a = 360deg * i / 36
    pts.push(P(cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill-c, stroke: stroke-c)
}

// 粗黑“V”形箭头
#let big-arrow(x0, y0, x1, y1, w: 30, h: 22, color: c-ink) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(x0, y0), P(x1 - ux * 6, y1 - uy * 6), stroke: 3.2pt + color)
  for sgn in (-1, 1) {
    draw.line(
      P(x1, y1),
      P(x1 - ux * h - sgn * uy * w / 2, y1 - uy * h + sgn * ux * w / 2),
      stroke: 3.2pt + color,
    )
  }
}

// 曲线粗箭头（二次贝塞尔）
#let curve-arrow(x0, y0, cx, cy, x1, y1, w: 30, h: 22, steps: 18) = {
  let pts = ()
  for i in range(steps + 1) {
    let t = i / steps
    let bx = (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1
    let by = (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1
    pts.push(P(bx, by))
  }
  draw.line(..pts, stroke: 3.0pt + c-ink, join: "round")
  let tx = x1 - cx
  let ty = y1 - cy
  let n = calc.sqrt(tx * tx + ty * ty)
  let ux = tx / n
  let uy = ty / n
  for sgn in (-1, 1) {
    draw.line(
      P(x1, y1),
      P(x1 - ux * h - sgn * uy * w / 2, y1 - uy * h + sgn * ux * w / 2),
      stroke: 3.0pt + c-ink,
    )
  }
}

// 黄色圆角功能区：白底 + 粗黄边 + 顶部黄带 + 白色标题框
#let ybox(x0, y0, x1, y1, title, tx0, tx1, title-pt: 10pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: L(8), fill: white, stroke: 5pt + c-yel)
  draw.rect(P(x0 + 2.5, y0 + 2.5), P(x1 - 2.5, y0 + 22), fill: c-yel, stroke: none)
  draw.rect(P(tx0, y0 + 1), P(tx1, y0 + 22), fill: white, stroke: none)
  draw.content(P((tx0 + tx1) / 2, y0 + 17), anchor: "center", text(size: title-pt, fill: c-ink, title))
}

// 实心黄色圆角框（GC 型号 / 优化）
#let sbox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: L(9), fill: c-yel, stroke: 1.4pt + c-yel-d)
}

// 灰色数据库圆柱
#let cylinder(cx, y0, y1, rx) = {
  let ry = rx * 0.32
  let c-body = rgb("#7d8287")
  let c-top = rgb("#5a5d61")
  draw.rect(P(cx - rx, y0), P(cx + rx, y1 - ry), fill: c-body, stroke: none)
  oval(cx, y1 - ry, rx, ry, fill-c: c-body)
  oval(cx, y0, rx, ry, fill-c: c-top)
  for k in range(1, 3) {
    let yy = y0 + (y1 - y0) * k / 3
    let pts = ()
    for i in range(25) {
      let a = 180deg + 180deg * i / 24
      pts.push(P(cx + rx * calc.cos(a), yy - ry * calc.sin(a)))
    }
    draw.line(..pts, stroke: 2.4pt + white)
  }
  for k in range(1, 3) {
    draw.circle(P(cx + rx * 0.72, y0 + (y1 - y0) * k / 3 + 8), radius: L(2.2), fill: white, stroke: none)
  }
  draw.circle(P(cx + rx * 0.72, y1 - 12), radius: L(2.2), fill: white, stroke: none)
}

// 分子骨架（typed-smiles 小尺寸绘制）
#let mol(smiles, cx, cy, bond-px, font-pt: 9pt, rotation: 0deg, mirror: none) = {
  let s = bond-px * u
  draw.scale(s, origin: P(cx, cy))
  if mirror != none {
    smiles-cetz(smiles, origin: P(cx, cy), color: false, font-size: font-pt, bond-stroke: 1.0pt, rotation: rotation, mirror: mirror)
  } else {
    smiles-cetz(smiles, origin: P(cx, cy), color: false, font-size: font-pt, bond-stroke: 1.0pt, rotation: rotation)
  }
  draw.set-transform(none)
}

// 灰色圆角小框
#let graybox(x0, y0, x1, y1, r: 8) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: L(r), fill: white, stroke: 1.8pt + c-lgray)
}

// 红色菱形危险标识外框
#let diamond(cx, cy, h) = {
  let pts = (P(cx, cy - h), P(cx + h, cy), P(cx, cy + h), P(cx - h, cy))
  draw.line(..pts, close: true, stroke: 2.6pt + c-red, fill: white, join: "miter")
}

// =====================================================================
// 主画布
// =====================================================================
#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1040, H), fill: white, stroke: none)

  // ===================================================================
  // 第一部分：顶部溶剂结构表（y = 14 ~ 414）
  // ===================================================================
  draw.line(P(12, 14), P(778, 14), stroke: 1.8pt + c-ink)
  draw.line(P(12, 63), P(778, 63), stroke: 1.8pt + c-ink)
  draw.line(P(12, 193), P(778, 193), stroke: 0.8pt + c-ink)
  draw.line(P(12, 286), P(778, 286), stroke: 0.9pt + c-gray)
  draw.line(P(12, 414), P(778, 414), stroke: 1.4pt + c-ink)

  // 表头
  draw.content(P(16, 42), anchor: "west", text(size: 11.5pt, fill: c-ink)[名称（简称）])
  draw.content(P(530, 40), anchor: "west", text(size: 8pt, fill: c-ink, "<g id=\"italic\">结构</g>"))

  // 手工绘制化学结构（原图位图坐标）
  let afont(body) = text(size: 9pt, fill: c-ink, body)
  let sline(x0, y0, x1, y1, w: 1.1pt) = draw.line(P(x0, y0), P(x1, y1), stroke: w + c-ink)

  // 第 1 行：琥珀酸二甲酯（DMSU）
  draw.content(P(16, 92), anchor: "west", text(size: 10.5pt, fill: c-ink)[琥珀酸二甲酯（DMSU）])
  draw.content(P(538, 143), anchor: "center", afont[C])
  draw.content(P(571, 123), anchor: "center", afont[O])
  draw.content(P(606, 143), anchor: "center", afont[C])
  draw.content(P(606, 184), anchor: "center", afont[O])
  draw.content(P(641, 123), anchor: "center", afont[C])
  draw.content(P(676, 143), anchor: "center", afont[C])
  draw.content(P(710, 122), anchor: "center", afont[C])
  draw.content(P(710, 82), anchor: "center", afont[O])
  draw.content(P(745, 143), anchor: "center", afont[O])
  draw.content(P(779, 123), anchor: "center", afont[C])
  sline(545, 140, 565, 126)
  sline(578, 126, 599, 140)
  sline(603, 150, 603, 176)
  sline(609, 150, 609, 176)
  sline(612, 139, 634, 127)
  sline(648, 127, 669, 140)
  sline(683, 140, 703, 128)
  sline(706, 116, 706, 91)
  sline(713, 116, 713, 91)
  sline(717, 128, 738, 140)
  sline(752, 140, 772, 127)

  // 第 2 行：四氢吡喃酮（THPO）
  draw.content(P(16, 220), anchor: "west", text(size: 10.5pt, fill: c-ink)[四氢吡喃酮（THPO）])
  draw.content(P(535, 228), anchor: "center", afont[O])
  draw.content(P(642, 228), anchor: "center", afont[O])
  sline(546, 234, 558, 247)
  sline(546, 222, 558, 210)
  sline(558, 209, 592, 209)
  sline(594, 209, 611, 227)
  sline(611, 229, 594, 247)
  sline(592, 248, 558, 248)
  sline(622, 225, 635, 225)
  sline(622, 232, 635, 232)

  // 第 3 行：二甲基甲酰胺（DMF）
  draw.content(P(16, 327), anchor: "west", text(size: 10.5pt, fill: c-ink)[二甲基甲酰胺（DMF）])
  draw.content(P(540, 346), anchor: "center", afont[H])
  draw.content(P(575, 329), anchor: "center", afont[C])
  draw.content(P(575, 295), anchor: "center", afont[O])
  draw.content(P(610, 348), anchor: "center", afont[N])
  sline(546, 341, 561, 333)
  sline(570, 319, 570, 304)
  sline(579, 319, 579, 304)
  sline(584, 337, 600, 345)
  sline(617, 343, 643, 329)
  sline(610, 358, 610, 374)

  // ===================================================================
  // 第二部分：CAMD（左，绿色）与过程设计（右，蓝色）
  // ===================================================================
  draw.rect(P(12, 487), P(511, 1034), radius: L(12), fill: none, stroke: 3.2pt + c-green)
  draw.rect(P(12, 487), P(200, 548), radius: L(10), fill: c-green, stroke: none)
  draw.rect(P(12, 528), P(200, 548), fill: c-green, stroke: none)
  draw.content(P(105, 518), anchor: "center", text(size: 17pt, weight: "bold", fill: c-ink)[CAMD])

  draw.rect(P(528, 487), P(1027, 1034), radius: L(12), fill: none, stroke: 3.2pt + c-blue)
  draw.rect(P(528, 487), P(716, 548), radius: L(10), fill: c-blue, stroke: none)
  draw.rect(P(528, 528), P(716, 548), fill: c-blue, stroke: none)
  draw.content(P(620, 518), anchor: "center", text(size: 16.5pt, weight: "bold", fill: c-ink)[过程设计])

  // ---------- 数据库 ----------
  cylinder(75, 565, 665, 37.5)
  draw.content(P(75, 688), anchor: "center", text(size: 8.5pt, fill: c-ink)[o-个人资料])
  draw.content(P(75, 711), anchor: "center", text(size: 8.5pt, fill: c-ink)[数据库])

  // 数据库 → 形态约束 / EHS限制 的粗弧形箭头
  curve-arrow(116, 590, 180, 578, 245, 622, w: 26, h: 22)
  curve-arrow(240, 660, 200, 700, 178, 732, w: 26, h: 22)

  // ---------- EHS 限制 ----------
  ybox(26, 739, 255, 921, [EHS限制], 52, 160, title-pt: 10pt)
  let ehs-rows = (
    (779, "诱变性"), (800, "一致性"), (821, "生物富集"),
    (842, "致癌性"), (863, "毒性"), (882, "致畸性"), (902, "毒性"),
  )
  for (y, t) in ehs-rows {
    draw.content(P(32, y), anchor: "west", text(size: 8pt, fill: c-ink, t))
  }
  // 三个人形图标
  for cx in (182, 195, 209) {
    draw.circle(P(cx, 764), radius: L(5.5), fill: white, stroke: 1.1pt + c-gray)
    draw.rect(P(cx - 7, 771), P(cx + 7, 782), radius: L(4), fill: white, stroke: 1.1pt + c-gray)
  }
  // 绿色地球
  draw.circle(P(210, 798), radius: L(12), fill: white, stroke: 1.5pt + rgb("#6cb33f"))
  draw.line(P(203, 794), P(214, 791), P(219, 799), P(209, 804), P(204, 803), close: true, fill: rgb("#6cb33f"), stroke: none)
  draw.line(P(214, 804), P(219, 808), P(213, 810), close: true, fill: rgb("#6cb33f"), stroke: none)
  // 鱼
  draw.line(P(155, 822), P(170, 818), P(183, 822), P(170, 826), close: true, stroke: 1.1pt + c-gray, fill: white)
  draw.line(P(183, 822), P(189, 816), P(189, 828), close: true, stroke: 1.1pt + c-gray, fill: white)
  draw.circle(P(160, 821), radius: L(1.2), fill: c-ink, stroke: none)
  // 植物
  draw.line(P(232, 836), P(232, 815), stroke: 1.0pt + c-gray)
  draw.line(P(232, 820), P(222, 824), stroke: 1.0pt + c-gray)
  draw.line(P(232, 824), P(242, 828), stroke: 1.0pt + c-gray)
  for (lx, ly, sgn) in ((226, 817, -1), (238, 820, 1)) {
    draw.line(P(232, ly + 4), P(lx - 5, ly), P(lx + 4, ly + 7), close: true, stroke: 1.0pt + c-gray, fill: white)
  }
  // 三个红色菱形危险标识
  diamond(182.5, 870.5, 20.5)
  diamond(228.5, 870.5, 20.5)
  diamond(205.5, 893.5, 20.5)
  // 骷髅
  draw.circle(P(182.5, 867), radius: L(5), fill: white, stroke: 1.0pt + c-ink)
  draw.circle(P(180.5, 866), radius: L(1.1), fill: c-ink, stroke: none)
  draw.circle(P(184.5, 866), radius: L(1.1), fill: c-ink, stroke: none)
  draw.line(P(177, 876), P(188, 871), stroke: 0.9pt + c-ink)
  draw.line(P(177, 871), P(188, 876), stroke: 0.9pt + c-ink)
  // 人体躯干与星
  draw.rect(P(224, 862), P(233, 878), radius: L(3), fill: c-ink, stroke: none)
  draw.content(P(228.5, 868), anchor: "center", text(size: 5pt, fill: white)[★])
  // 枯树与死鱼
  draw.line(P(205, 892), P(205, 902), stroke: 1.0pt + c-ink)
  draw.line(P(205, 898), P(200, 892), stroke: 1.0pt + c-ink)
  draw.line(P(205, 898), P(210, 893), stroke: 1.0pt + c-ink)
  draw.line(P(197, 903), P(208, 904), stroke: 0.8pt + c-ink)

  // ---------- 形态约束 ----------
  ybox(263, 578, 501, 757, [形态约束], 270, 380, title-pt: 10pt)
  // 沸点-温度曲线图
  draw.content(P(276, 623), anchor: "west", text(size: 10pt, fill: c-ink)[沸点])
  // 坐标框
  draw.rect(P(280, 643), P(346, 730), fill: none, stroke: 1.2pt + c-ink)
  // 刻度线
  for k in range(1, 5) {
    let xx = 280 + k * 13.2
    draw.line(P(xx, 643), P(xx, 647), stroke: 0.9pt + c-ink)
    draw.line(P(xx, 730), P(xx, 726), stroke: 0.9pt + c-ink)
    let yy = 643 + k * 17.4
    draw.line(P(280, yy), P(284, yy), stroke: 0.9pt + c-ink)
    draw.line(P(346, yy), P(342, yy), stroke: 0.9pt + c-ink)
  }
  // 两条曲线（蓝色陡升、黄色缓升），右端灰色星号
  let bpts = ()
  let ypts = ()
  for i in range(13) {
    let t = i / 12
    bpts.push(P(284 + 60 * t, 724 - 60 * t * t))
    ypts.push(P(284 + 56 * t, 724 - 16 * t * (0.6 + 0.4 * t)))
  }
  draw.line(..bpts, stroke: 2.2pt + c-cyan)
  draw.line(..ypts, stroke: 2.2pt + c-yel)
  // 星号标记
  for (sx, sy) in ((343, 662), (341, 707)) {
    for a in range(5) {
      let ang = 72deg * a - 90deg
      draw.line(
        P(sx - 3 * calc.cos(ang), sy + 3 * calc.sin(ang)),
        P(sx + 3 * calc.cos(ang), sy - 3 * calc.sin(ang)),
        stroke: 0.9pt + c-lgray,
      )
    }
  }
  draw.content(P(313, 744), anchor: "center", text(size: 10pt, weight: "bold", style: "italic", fill: c-ink)[T])
  draw.content(P(274, 687), anchor: "center", text(size: 10pt, weight: "bold", style: "italic", fill: c-ink)[p])
  // 摩尔质量 & 碳链示意
  draw.content(P(388, 621), anchor: "west", text(size: 11pt, fill: c-ink)[摩尔质量])
  // 链：H-C-C-C-C-H 及上下 H
  let xs = (382, 404, 426, 448)
  draw.content(P(366, 663), anchor: "center", text(size: 9pt, fill: c-ink)[H])
  draw.content(P(462, 663), anchor: "center", text(size: 9pt, fill: c-ink)[H])
  for x in xs {
    draw.content(P(x, 663), anchor: "center", text(size: 9pt, fill: c-ink)[C])
    draw.line(P(x, 655), P(x, 646), stroke: 0.9pt + c-ink)
    draw.line(P(x, 671), P(x, 680), stroke: 0.9pt + c-ink)
    draw.content(P(x, 641), anchor: "center", text(size: 7pt, fill: c-ink)[H])
    draw.content(P(x, 686), anchor: "center", text(size: 7pt, fill: c-ink)[H])
  }
  for i in range(xs.len() - 1) {
    draw.line(P(xs.at(i) + 5, 663), P(xs.at(i + 1) - 5, 663), stroke: 1.0pt + c-ink)
  }
  draw.line(P(371, 663), P(377, 663), stroke: 1.0pt + c-ink)
  draw.line(P(453, 663), P(459, 663), stroke: 1.0pt + c-ink)
  // 两侧蓝色双箭头（<< >>）
  for (cx, dir) in ((360, -1), (476, 1)) {
    for k in range(2) {
      let x = cx + dir * k * 6
      draw.line(P(x, 650), P(x + dir * 7, 663), P(x, 676), stroke: 2.4pt + c-cyan)
    }
  }
  // C双键与 R1-C=C-R2
  draw.content(P(372, 718), anchor: "west", text(size: 10pt, weight: "bold", fill: c-ink)[C双键])
  draw.content(P(382, 742), anchor: "west", text(size: 10pt, fill: c-ink)[R#sub[1]-C])
  draw.line(P(422, 737), P(434, 737), stroke: 1.8pt + c-red)
  draw.line(P(422, 743), P(434, 743), stroke: 1.8pt + c-red)
  draw.content(P(436, 742), anchor: "west", text(size: 10pt, fill: c-ink)[C-R#sub[2]])

  // ---------- 混合物特性 ----------
  ybox(263, 767, 501, 1022, [混合物特性], 285, 420, title-pt: 11pt)
  draw.content(P(384, 801), anchor: "center", text(size: 10pt, fill: c-ink)[产品])
  // 三元相图（等边三角形）
  let apex = (384.0, 822.0)
  let bl = (299.0, 972.0)
  let br = (472.0, 972.0)
  // 三条边
  draw.line(P(apex.at(0), apex.at(1)), P(bl.at(0), bl.at(1)), stroke: 1.6pt + c-ink)
  draw.line(P(bl.at(0), bl.at(1)), P(br.at(0), br.at(1)), stroke: 1.6pt + c-ink)
  draw.line(P(br.at(0), br.at(1)), P(apex.at(0), apex.at(1)), stroke: 1.6pt + c-ink)
  // 内部三角网格（3 等分）
  let lerp2(a, b, t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)
  for k in (1, 2, 3) {
    let f = k / 4
    let p1 = lerp2(apex, bl, f)
    let p2 = lerp2(apex, br, f)
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: 0.7pt + c-gray)
    let q1 = lerp2(bl, apex, f)
    let q2 = lerp2(bl, br, f)
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: 0.7pt + c-gray)
    let r1 = lerp2(br, apex, f)
    let r2 = lerp2(br, bl, f)
    draw.line(P(r1.at(0), r1.at(1)), P(r2.at(0), r2.at(1)), stroke: 0.7pt + c-gray)
  }
  // 橙色穹形区域（两相区）
  let dome = ()
  for i in range(21) {
    let t = i / 20
    let x = 307 + (462 - 307) * t
    let yy = 972 - 52 * (1 - ((x - 384.5) / 77.5) * ((x - 384.5) / 77.5))
    dome.push(P(x, yy))
  }
  draw.line(..dome, close: true, fill: c-yel, stroke: 1.5pt + c-ink, join: "round")
  // 穹区内的黑色虚线
  for k in range(6) {
    let yy = 932 + k * 6.5
    let halfw = 10 + k * 6.2
    draw.line(P(384.5 - halfw, yy), P(384.5 + halfw, yy), stroke: (paint: c-ink, thickness: 1.2pt, dash: "dashed"))
  }
  // 两角向外的灰色虚线延伸
  draw.line(P(bl.at(0), bl.at(1)), P(276, 878), stroke: (paint: c-lgray, thickness: 1.1pt, dash: "dashed"))
  draw.line(P(br.at(0), br.at(1)), P(495, 878), stroke: (paint: c-lgray, thickness: 1.1pt, dash: "dashed"))
  // 轴标签
  draw.content(P(283, 1008), anchor: "center", text(size: 10.5pt, fill: c-ink)[溶剂])
  draw.content(P(449, 994), anchor: "center", text(size: 10.5pt, fill: c-ink)[非极性])
  draw.content(P(454, 1012), anchor: "center", text(size: 10.5pt, fill: c-ink)[溶剂])
  draw.content(P(314, 982), anchor: "center", text(size: 5.2pt, fill: c-ink)[极性数据集标签])

  // 左右两个黄色直方图（“只猫”）
  for (hx0, hx1, bar-h) in ((271, 331, 36), (430, 488, 8)) {
    draw.rect(P(hx0, 824), P(hx1, 889), radius: L(7), fill: c-yel, stroke: 2.2pt + c-lgray)
    draw.content(P(hx0 + 7, 836), anchor: "west", text(size: 8.5pt, fill: c-ink)[只猫])
    // 坐标轴
    draw.line(P(hx0 + 9, 843), P(hx0 + 9, 879), P(hx0 + 50, 879), stroke: 1.0pt + c-ink)
    // 蓝色柱子
    let bx0 = hx0 + 17
    draw.rect(P(bx0, 879 - bar-h), P(bx0 + 13, 879), fill: c-bar, stroke: 1.0pt + c-ink)
  }

  // 混合物特性 → 优化 的粗箭头
  big-arrow(507, 860, 555, 860, w: 26, h: 20)

  // ---------- 最佳溶剂（THPO） ----------
  ybox(837, 555, 997, 685, [最佳溶剂], 845, 955, title-pt: 10.5pt)
  // 四氢吡喃酮（按原图：左侧环 O，右侧环外 C=O）
  draw.content(P(858, 622), anchor: "center", afont[O])
  draw.content(P(979, 622), anchor: "center", afont[O])
  sline(870, 629, 881, 654)
  sline(870, 615, 881, 591)
  sline(881, 590, 918, 590)
  sline(918, 590, 937, 622)
  sline(937, 624, 918, 654)
  sline(918, 654, 881, 654)
  sline(946, 619, 964, 619)
  sline(946, 626, 964, 626)
  draw.content(P(891, 670), anchor: "center", text(size: 10.5pt, fill: c-ink)[四氢吡喃酮])

  // ---------- 代理模型 ----------
  ybox(538, 562, 785, 788, [代理模型], 545, 658, title-pt: 10pt)
  // 灰色小框 1：精馏塔简图
  graybox(543, 595, 641, 689)
  draw.rect(P(572, 604), P(586, 678), radius: L(5), fill: white, stroke: 1.2pt + c-ink)
  for k in range(10) {
    draw.line(P(573, 612 + k * 6), P(585, 612 + k * 6), stroke: 0.7pt + c-ink)
  }
  draw.content(P(556, 642), anchor: "center", text(size: 6.2pt, fill: c-ink)[进料])
  draw.line(P(565, 642), P(568, 642), stroke: 1.0pt + c-ink)
  draw.content(P(598, 632), anchor: "center", text(size: 10pt, fill: c-ink)[头部])
  draw.content(P(594, 684), anchor: "center", text(size: 10pt, fill: c-ink)[底铺])
  // 塔顶/塔底物流小箭头与 X 标记
  draw.line(P(579, 604), P(579, 600), P(608, 600), stroke: 1.0pt + c-ink)
  draw.line(P(606, 596), P(612, 604), stroke: 1.0pt + c-ink)
  draw.line(P(606, 604), P(612, 596), stroke: 1.0pt + c-ink)
  draw.line(P(590, 678), P(590, 660), P(606, 660), stroke: 1.0pt + c-ink)
  draw.line(P(604, 656), P(610, 664), stroke: 0.9pt + c-ink)
  draw.line(P(604, 664), P(610, 656), stroke: 0.9pt + c-ink)
  // 灰色小框 2：三元相图 + 两个小直方图图标
  graybox(543, 697, 641, 775)
  for (ix0, bh, bx) in ((551, 14, 562), (611, 5, 621)) {
    draw.rect(P(ix0, 707), P(ix0 + 27, 731), radius: L(4), fill: c-yel, stroke: 1.4pt + c-gray)
    draw.line(P(ix0 + 6, 711), P(ix0 + 6, 727), P(ix0 + 22, 727), stroke: 0.8pt + c-ink)
    draw.rect(P(bx, 727 - bh), P(bx + 5, 727), fill: c-bar, stroke: 0.6pt + c-ink)
  }
  // 小三元相图
  draw.line(P(592, 712), P(565, 760), stroke: 1.0pt + c-ink)
  draw.line(P(565, 760), P(619, 760), stroke: 1.0pt + c-ink)
  draw.line(P(619, 760), P(592, 712), stroke: 1.0pt + c-ink)
  for k in (1, 2) {
    let f = k / 3
    draw.line(P(592 - 27 * f, 712 + 48 * f), P(592 + 27 * f, 712 + 48 * f), stroke: 0.6pt + c-lgray)
  }
  for i in range(7) {
    let x = 571 + i * 7
    draw.line(P(x, 752), P(x + 5, 752), stroke: 1.4pt + c-yel)
  }
  // 蓝色粗箭头
  big-arrow(645, 630, 690, 630, w: 26, h: 20, color: c-bar)
  big-arrow(645, 737, 690, 737, w: 26, h: 20, color: c-bar)
  // 代理模型公式 1
  draw.content(P(742, 630), anchor: "center", text(size: 11pt, style: "italic", fill: c-ink)[TAC#sub[col] = f(x)])
  // 代理模型公式 2（矩阵）
  draw.content(
    P(736, 738),
    anchor: "center",
    text(size: 8pt, fill: c-ink, $ (mat(x^I; x^(II); log_10 (P_12))) = f(t_1, t_2) $),
  )

  // 代理模型 → 优化（向下粗箭头）
  big-arrow(662, 793, 662, 817, w: 26, h: 18)

  // ---------- GC 型号 / COSMO-RS（实心黄框） ----------
  sbox(856, 708, 1013, 791)
  draw.content(P(934.5, 731), anchor: "center", text(size: 12pt, fill: c-ink)[GC 型号])
  draw.content(P(934.5, 760), anchor: "center", text(size: 12pt, fill: c-ink)[COSMO-RS])

  // ---------- 优化（实心黄框） ----------
  sbox(559, 821, 712, 892)
  draw.content(P(635.5, 845), anchor: "center", text(size: 13pt, weight: "bold", fill: c-ink)[优化,])
  draw.content(P(635.5, 871), anchor: "center", text(size: 13pt, weight: "bold", fill: c-ink)[最低 TAC])

  // 优化 → 最佳溶剂（大弧形粗箭头）
  curve-arrow(712, 858, 800, 800, 868, 698, w: 30, h: 24)
  // GC 型号 → 工艺流程图
  big-arrow(915, 794, 862, 808, w: 24, h: 18)

  // ---------- 成本模型 ----------
  ybox(549, 926, 709, 1015, [成本模型], 580, 672, title-pt: 11pt)
  // 火焰
  draw.line(P(572, 1000), P(565, 978), P(572, 962), P(578, 972), P(583, 955), P(590, 978), P(586, 992), close: true, fill: c-ink, stroke: none)
  // 油桶
  draw.rect(P(563, 972), P(583, 1002), radius: L(2), fill: white, stroke: 1.2pt + c-ink)
  draw.line(P(563, 978), P(583, 978), stroke: 0.9pt + c-ink)
  draw.line(P(563, 996), P(583, 996), stroke: 0.9pt + c-ink)
  draw.line(P(565, 978), P(581, 996), stroke: 0.9pt + c-ink)
  draw.line(P(581, 978), P(565, 996), stroke: 0.9pt + c-ink)
  // 钞票
  draw.rect(P(612, 962), P(672, 982), radius: L(2), fill: white, stroke: 1.4pt + c-ink)
  draw.rect(P(617, 966), P(667, 978), radius: L(1), fill: none, stroke: 0.8pt + c-ink)
  draw.content(P(626, 972), anchor: "center", text(size: 7pt, fill: c-ink)[\$])
  draw.circle(P(642, 972), radius: L(3.2), fill: c-ink, stroke: none)
  draw.content(P(658, 972), anchor: "center", text(size: 7pt, fill: c-ink)[\$])
  // 输电塔
  draw.line(P(690, 942), P(683, 972), stroke: 1.2pt + c-ink)
  draw.line(P(690, 942), P(697, 972), stroke: 1.2pt + c-ink)
  for k in (0, 1, 2) {
    draw.line(P(686 + k * 1.3, 949 + k * 7), P(694 - k * 1.3, 949 + k * 7), stroke: 0.9pt + c-ink)
  }
  draw.line(P(682, 947), P(698, 947), stroke: 0.9pt + c-ink)
  // 分子环
  let hexpts = ()
  for i in range(6) {
    let a = 60deg * i + 30deg
    hexpts.push(P(688 + 12 * calc.cos(a), 992 + 12 * calc.sin(a)))
  }
  draw.line(..hexpts, close: true, stroke: 1.0pt + c-ink)
  for i in range(6) {
    let a = 60deg * i + 30deg
    draw.circle(P(688 + 12 * calc.cos(a), 992 + 12 * calc.sin(a)), radius: L(2.0), fill: white, stroke: 1.0pt + c-ink)
  }
  // 四个指向钞票的粗黑箭头（左上、左下、右上、右下各一）
  draw.line(P(592, 950), P(606, 963), stroke: 2.4pt + c-ink)
  draw.line(P(606, 963), P(606, 955), stroke: 2.4pt + c-ink)
  draw.line(P(606, 963), P(598, 963), stroke: 2.4pt + c-ink)
  draw.line(P(592, 1006), P(606, 994), stroke: 2.4pt + c-ink)
  draw.line(P(606, 994), P(598, 994), stroke: 2.4pt + c-ink)
  draw.line(P(606, 994), P(606, 1002), stroke: 2.4pt + c-ink)
  draw.line(P(684, 950), P(674, 962), stroke: 2.4pt + c-ink)
  draw.line(P(674, 962), P(674, 954), stroke: 2.4pt + c-ink)
  draw.line(P(674, 962), P(682, 962), stroke: 2.4pt + c-ink)
  draw.line(P(684, 1006), P(674, 994), stroke: 2.4pt + c-ink)
  draw.line(P(674, 994), P(682, 994), stroke: 2.4pt + c-ink)
  draw.line(P(674, 994), P(674, 1002), stroke: 2.4pt + c-ink)

  // 成本模型 → 优化（向上粗箭头）
  big-arrow(633, 924, 633, 896, w: 24, h: 18)
  // 工艺流程图 → 成本模型（向左粗箭头）
  big-arrow(745, 965, 713, 965, w: 26, h: 20)

  // ---------- 工艺流程图 ----------
  ybox(750, 810, 1009, 1014, [工艺流程图], 780, 910, title-pt: 10pt)
  let pf = 1.0pt + c-ink
  // 进料
  draw.line(P(755, 847), P(771, 847), P(771, 872), stroke: pf)
  draw.line(P(771, 874), P(767, 868), stroke: pf)
  draw.line(P(771, 874), P(775, 868), stroke: pf)
  // X 标记（进料线上）
  draw.line(P(760, 842), P(768, 850), stroke: 0.9pt + c-ink)
  draw.line(P(760, 850), P(768, 842), stroke: 0.9pt + c-ink)
  draw.content(P(792, 852), anchor: "west", text(size: 9.5pt, fill: c-ink)[进料])
  // 反应器（带搅拌）
  draw.rect(P(769, 873), P(800, 905), radius: L(8), fill: white, stroke: pf)
  draw.line(P(769, 897), P(769, 910), P(800, 910), P(800, 897), stroke: pf)
  draw.rect(P(780, 858), P(788, 870), radius: L(2), fill: white, stroke: pf)
  draw.line(P(784, 870), P(784, 893), stroke: pf)
  draw.line(P(777, 888), P(777, 895), P(791, 895), P(791, 888), stroke: pf)
  // 反应器 → 4 号单元
  draw.line(P(800, 883), P(812, 883), stroke: pf)
  draw.line(P(814, 883), P(809, 879), stroke: pf)
  draw.line(P(814, 883), P(809, 887), stroke: pf)
  // 四个编号方框
  for (bx, num) in ((813, "4"), (860, "3"), (907, "2"), (953, "1")) {
    draw.rect(P(bx, 885), P(bx + 28, 905), fill: white, stroke: pf)
    draw.content(P(bx + 14, 895), anchor: "center", text(size: 11pt, fill: c-ink, num))
  }
  // 方框间双箭头（相邻单元）
  for (xa, xb) in ((843, 858), (890, 905), (936, 951)) {
    draw.line(P(xa + 1, 890), P(xb - 1, 890), stroke: 0.9pt + c-ink)
    draw.line(P(xb - 1, 890), P(xb - 5, 887), stroke: 0.9pt + c-ink)
    draw.line(P(xb - 1, 890), P(xb - 5, 893), stroke: 0.9pt + c-ink)
    draw.line(P(xb - 1, 899), P(xa + 1, 899), stroke: 0.9pt + c-ink)
    draw.line(P(xa + 1, 899), P(xa + 5, 896), stroke: 0.9pt + c-ink)
    draw.line(P(xa + 1, 899), P(xa + 5, 902), stroke: 0.9pt + c-ink)
  }
  // 1 号单元右侧回路 → 精馏塔
  draw.line(P(981, 890), P(995, 890), P(995, 930), P(930, 930), stroke: pf)
  draw.line(P(928, 930), P(934, 926), stroke: pf)
  draw.line(P(928, 930), P(934, 934), stroke: pf)
  // 精馏塔
  draw.rect(P(912, 914), P(928, 964), radius: L(7), fill: white, stroke: pf)
  for k in range(8) {
    draw.line(P(913, 922 + k * 5), P(927, 922 + k * 5), stroke: 0.6pt + c-ink)
  }
  // 3 号单元下方物流 → 塔
  draw.line(P(850, 905), P(850, 937), P(907, 937), stroke: pf)
  draw.line(P(910, 937), P(904, 933), stroke: pf)
  draw.line(P(910, 937), P(904, 941), stroke: pf)
  // 塔顶 → 4 号单元
  draw.line(P(912, 920), P(836, 920), P(836, 905), stroke: pf)
  // 塔底 → 左侧回路 → 反应器底部
  draw.line(P(912, 960), P(758, 960), P(758, 912), stroke: pf)
  // 2 号单元下方 → 混合器
  draw.line(P(806, 960), P(806, 982), P(903, 982), stroke: pf)
  draw.line(P(905, 982), P(899, 978), stroke: pf)
  draw.line(P(905, 982), P(899, 986), stroke: pf)
  // 底部 X 标记
  for (xx, yy) in ((806, 960), (850, 958)) {
    draw.line(P(xx - 4, yy - 4), P(xx + 4, yy + 4), stroke: 0.9pt + c-ink)
    draw.line(P(xx - 4, yy + 4), P(xx + 4, yy - 4), stroke: 0.9pt + c-ink)
  }
  // 混合器（黑色方块）与 Purge / Product
  draw.rect(P(903, 974), P(934, 990), fill: c-ink, stroke: none)
  draw.line(P(860, 982), P(860, 990), stroke: pf)
  draw.line(P(860, 992), P(856, 986), stroke: pf)
  draw.line(P(860, 992), P(864, 986), stroke: pf)
  draw.content(P(882, 997), anchor: "center", text(size: 9.5pt, fill: c-ink)[Purge])
  draw.line(P(918, 990), P(918, 995), stroke: pf)
  draw.line(P(918, 997), P(914, 991), stroke: pf)
  draw.line(P(918, 997), P(922, 991), stroke: pf)
  draw.content(P(956, 997), anchor: "center", text(size: 9.5pt, fill: c-ink)[Product])
})
