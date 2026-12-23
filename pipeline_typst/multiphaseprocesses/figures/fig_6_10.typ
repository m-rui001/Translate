// =====================================================================
// 图 6.10 —— 基于遗传算法（基因操作）的 CAMD 与过程设计循环框架
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_10.png（1040×573 px）
//
// 左栏（绿色 CAMD）：i 代 → 基因操作（变异 / Crossover / 点位插入 /
//   点位删除）→ 第 i+1 代；右上：最佳溶剂（醋酸，typed-smiles）；中部：
//   GC 型号（官能团与关键物性）；右侧：工艺流程图（双塔吸收-解吸）、
//   成本模型；中央黄色竖条“优化年度成本共计”与两条大弧形循环箭头。
// 所有坐标按原图像素实测（左上原点、y 向下），P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1040×573，宽 20 cm
#let W = 20
#let u = W / 1040
#let H = 573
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
#let c-gray = rgb("#7d8287")
#let c-lgray = rgb("#a6a9ac")
#let c-red = rgb("#ed1c24")
#let c-egreen = rgb("#92d050")
#let c-bead-g = rgb("#8fd14f")
#let c-bead-k = rgb("#808285")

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
#let big-arrow(x0, y0, x1, y1, w: 30, h: 22) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(x0, y0), P(x1 - ux * 6, y1 - uy * 6), stroke: 3.2pt + c-ink)
  for sgn in (-1, 1) {
    draw.line(
      P(x1, y1),
      P(x1 - ux * h - sgn * uy * w / 2, y1 - uy * h + sgn * ux * w / 2),
      stroke: 3.2pt + c-ink,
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

// 黄色功能区：白底 + 粗黄边 + 顶部黄带 + 白色标题框（或标题直接压黄带）
#let ybox(x0, y0, x1, y1, title, tx0, tx1, title-pt: 10pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: L(8), fill: white, stroke: 5pt + c-yel)
  draw.rect(P(x0 + 2.5, y0 + 2.5), P(x1 - 2.5, y1 - 2.5), radius: L(6), fill: white, stroke: none)
  draw.rect(P(x0 + 2.5, y0 + 2.5), P(x1 - 2.5, y0 + 23), fill: c-yel, stroke: none)
  if tx0 != none {
    draw.rect(P(tx0, y0 + 1), P(tx1, y0 + 24), fill: white, stroke: none)
    draw.content(P((tx0 + tx1) / 2, y0 + 16.5), anchor: "center", text(size: title-pt, fill: c-ink, title))
  } else {
    draw.content(P((x0 + x1) / 2, y0 + 16.5), anchor: "center", text(size: title-pt, fill: c-ink, title))
  }
}

// 绿色信息椭圆（GC 型号）
#let egreen(cx, cy, rx, ry, label, angle: 0deg) = {
  oval(cx, cy, rx, ry, fill-c: c-egreen)
  draw.content(P(cx, cy), anchor: "center", text(size: 8.5pt, fill: c-ink, rotate(angle, reflow: true, label)))
}

// 珠串：beads = ((x, y, kind), ...)，kind: "g" 绿、"k" 灰、"r" 绿+红圈
#let beads(list) = {
  for (x, y, kind) in list {
    let fill-c = if kind == "k" { c-bead-k } else { c-bead-g }
    draw.circle(P(x, y), radius: L(3.4), fill: fill-c, stroke: none)
    if kind == "r" {
      draw.circle(P(x, y), radius: L(4.4), fill: none, stroke: 1.4pt + c-red)
    }
  }
}

// 带珠链的小箭头（细黑线 + V 头）
#let thin-arrow(x0, y0, x1, y1, head: 7) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.3pt + c-ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(x1, y1), P(x1 - ux * head - uy * head * 0.45, y1 - uy * head + ux * head * 0.45), stroke: 1.3pt + c-ink)
  draw.line(P(x1, y1), P(x1 - ux * head + uy * head * 0.45, y1 - uy * head - ux * head * 0.45), stroke: 1.3pt + c-ink)
}

// 灰色圆角小框
#let graybox(x0, y0, x1, y1, r: 8) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: L(r), fill: white, stroke: 1.8pt + c-lgray)
}

// 虚线椭圆（长虚线）
#let dashed-oval(cx, cy, rx, ry, dash: "dashed") = {
  let pts = ()
  for i in range(48) {
    let a = 360deg * i / 48
    pts.push(P(cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, stroke: (paint: c-ink, thickness: 1.6pt, dash: (5pt, 4pt)))
}

// =====================================================================
// 主画布
// =====================================================================
#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1040, H), fill: white, stroke: none)

  // ===================================================================
  // 一、两大功能区外框与页签
  // ===================================================================
  draw.rect(P(12, 13), P(511, 559), radius: L(12), fill: none, stroke: 3.2pt + c-green)
  draw.rect(P(12, 13), P(200, 75), radius: L(10), fill: c-green, stroke: none)
  draw.rect(P(12, 55), P(200, 75), fill: c-green, stroke: none)
  draw.content(P(105, 44), anchor: "center", text(size: 17pt, weight: "bold", fill: c-ink)[CAMD])

  draw.rect(P(528, 13), P(1027, 560), radius: L(12), fill: none, stroke: 3.2pt + c-blue)
  draw.rect(P(528, 13), P(716, 75), radius: L(10), fill: c-blue, stroke: none)
  draw.rect(P(528, 55), P(716, 75), fill: c-blue, stroke: none)
  draw.content(P(620, 44), anchor: "center", text(size: 16.5pt, weight: "bold", fill: c-ink)[过程设计])

  // ===================================================================
  // 二、CAMD：i 代 方框（树 + 放大镜 + 表格）
  // ===================================================================
  draw.rect(P(22, 89), P(218, 409), radius: L(9), fill: white, stroke: 5.5pt + c-yel)
  draw.content(P(80, 106), anchor: "center", text(size: 9pt, fill: c-ink)[i 代])

  // --- 分子树：根 → CH3 → CH → OCH / CH3 → 两个 CH3 ---
  let gcirc(x, y) = {
    draw.circle(P(x, y), radius: L(13.5), fill: c-green, stroke: none)
  }
  gcirc(69, 166)
  draw.content(P(69, 166), anchor: "center", text(size: 6.6pt, fill: c-ink)[CH#sub[3]])
  gcirc(69, 202)
  draw.content(P(69, 202), anchor: "center", text(size: 6.6pt, fill: c-ink)[CH])
  gcirc(42.5, 237.5)
  draw.content(P(42.5, 237.5), anchor: "center", text(size: 6.6pt, fill: c-ink)[OCH])
  gcirc(91, 236)
  draw.content(P(91, 236), anchor: "center", text(size: 6.6pt, fill: c-ink)[CH#sub[3]])
  gcirc(42.5, 279)
  draw.content(P(42.5, 279), anchor: "center", text(size: 6.6pt, fill: c-ink)[CH#sub[3]])
  gcirc(76, 279)
  draw.content(P(76, 279), anchor: "center", text(size: 6.6pt, fill: c-ink)[CH#sub[3]])
  // 连接键
  draw.line(P(69, 179), P(69, 188), stroke: 1.3pt + c-ink)
  draw.line(P(66, 214), P(46, 226), stroke: 1.3pt + c-ink)
  draw.line(P(71, 214), P(88, 225), stroke: 1.3pt + c-ink)
  draw.line(P(42.5, 251), P(42.5, 265), stroke: 1.3pt + c-ink)
  draw.line(P(42.5, 251), P(70, 268), stroke: 1.3pt + c-ink)
  // 文字标注
  draw.content(P(37, 138), anchor: "center", text(size: 8pt, fill: c-ink)[根])
  draw.content(P(90, 262), anchor: "center", text(size: 7pt, fill: c-ink)[树叶])
  draw.content(P(33, 306), anchor: "center", text(size: 7pt, fill: c-ink)[叶子])
  draw.content(P(78, 306), anchor: "center", text(size: 7pt, fill: c-ink)[叶子])

  // --- 右侧表格 ---
  // 圆角外框（仅左上部分）
  draw.line(P(95, 190), P(95, 128), P(100, 123), P(212, 123), P(212, 190), stroke: 1.5pt + c-lgray)
  draw.line(P(97, 141), P(212, 141), stroke: 1.2pt + c-lgray)
  draw.line(P(97, 158), P(212, 158), stroke: 1.2pt + c-lgray)
  draw.content(P(142, 132), anchor: "center", text(size: 8pt, fill: c-ink)[组 ID])
  draw.content(P(141, 150), anchor: "center", text(size: 8pt, fill: c-ink)[效价])
  draw.content(P(154, 167), anchor: "center", text(size: 6pt, fill: c-ink)[规模□□])
  draw.content(P(121, 185), anchor: "center", text(size: 7.2pt, fill: c-ink)[子级 1])
  draw.content(P(168, 185), anchor: "center", text(size: 7.2pt, fill: c-ink)[子级 2])
  // 小方框与“...”树
  let ellbox(cx, cy) = {
    draw.rect(P(cx - 13, cy - 8), P(cx + 13, cy + 8), radius: L(3), fill: white, stroke: 1.4pt + c-gray)
    draw.line(P(cx - 13, cy - 2), P(cx + 13, cy - 2), stroke: 1.0pt + c-gray)
    draw.content(P(cx - 5, cy + 3), anchor: "center", text(size: 7pt, fill: c-gray)[...])
    draw.content(P(cx, cy + 3), anchor: "center", text(size: 7pt, fill: c-gray)[...])
    draw.content(P(cx + 5, cy + 3), anchor: "center", text(size: 7pt, fill: c-gray)[...])
  }
  ellbox(153, 210)
  ellbox(139, 236)
  ellbox(185, 237)
  ellbox(139, 281)
  ellbox(177, 280)
  // 树连线
  draw.line(P(133, 195), P(154, 202), stroke: 1.2pt + c-gray)
  draw.line(P(150, 218), P(140, 228), stroke: 1.2pt + c-gray)
  draw.line(P(157, 218), P(184, 229), stroke: 1.2pt + c-gray)
  draw.line(P(139, 244), P(139, 273), stroke: 1.2pt + c-gray)
  draw.line(P(142, 244), P(176, 272), stroke: 1.2pt + c-gray)
  draw.line(P(185, 245), P(180, 272), stroke: 1.2pt + c-gray)

  // --- 放大镜：灰色三角、放大镜、虚线椭圆中的候选分子 ---
  draw.line(P(26, 319), P(101, 319), P(101, 345), close: true, fill: c-lgray, stroke: 1.2pt + c-ink)
  // 放大镜镜圈与手柄
  draw.line(P(84, 367), P(70, 382), stroke: 5pt + c-ink)
  draw.circle(P(91, 359), radius: L(12.5), fill: white, stroke: 2.6pt + c-ink)
  // 镜内小珠链
  beads(((87, 356, "g"), (92, 355, "g"), (89, 361, "g"), (94, 361, "g")))
  // 虚线椭圆（候选分子群）
  dashed-oval(148, 366, 66, 34)
  // 候选珠链（简化复现原图的若干 3–6 珠短链）
  beads(((118, 344, "g"), (118, 350, "g"), (118, 356, "g"), (118, 362, "g"), (118, 368, "g")))
  beads(((134, 346, "g"), (139, 352, "g"), (134, 357, "g"), (145, 356, "g"), (151, 351, "g")))
  beads(((158, 342, "g"), (164, 347, "g"), (170, 341, "g"), (176, 347, "g"), (170, 353, "g")))
  beads(((133, 366, "g"), (139, 372, "g"), (133, 378, "g"), (145, 372, "g"), (151, 372, "g"), (157, 366, "g")))
  beads(((165, 360, "g"), (171, 366, "g"), (165, 372, "g"), (177, 366, "g"), (183, 372, "g"), (183, 380, "g")))
  beads(((188, 344, "g"), (194, 350, "g"), (188, 356, "g"), (200, 350, "g"), (206, 356, "g"), (200, 362, "g")))
  beads(((111, 380, "g"), (117, 380, "g"), (123, 380, "g"), (129, 380, "g"), (135, 380, "g")))
  beads(((197, 380, "g"), (203, 380, "g"), (209, 380, "g")))

  // ===================================================================
  // 三、基因操作 方框
  // ===================================================================
  ybox(236, 199, 469, 463, [基因操作], none, none, title-pt: 8.5pt)
  // --- 第 1 行：变异 ---
  draw.content(P(252, 258), anchor: "west", text(size: 8.5pt, fill: c-ink)[变异])
  beads(((346, 246, "g"), (339, 255, "g"), (353, 255, "g"), (346, 262, "r")))
  thin-arrow(366, 258, 425, 258)
  beads(((438, 246, "g"), (432, 254, "g"), (444, 254, "g"), (438, 261, "k")))
  // --- 第 2 行：Crossover ---
  draw.content(P(246, 308), anchor: "west", text(size: 8pt, fill: c-ink)[Crossover])
  // 左：两条珠链
  beads(((332, 300, "g"), (340, 296, "g"), (348, 292, "g"), (357, 288, "g"), (365, 286, "r")))
  beads(((327, 338, "g"), (335, 334, "r"), (342, 330, "r"), (350, 326, "r"), (358, 322, "g")))
  // 交叉箭头
  thin-arrow(365, 296, 424, 314)
  thin-arrow(365, 320, 424, 298)
  // 右：交换后的两条珠链
  beads(((430, 294, "k"), (437, 297, "k"), (446, 296, "g"), (454, 296, "g"), (461, 298, "g")))
  beads(((432, 332, "k"), (440, 327, "r"), (448, 324, "g"), (456, 326, "g"), (462, 318, "g")))
  // --- 第 3 行：点位插入 ---
  draw.content(P(248, 352), anchor: "west", text(size: 8pt, fill: c-ink)[点位])
  draw.content(P(248, 374), anchor: "west", text(size: 8pt, fill: c-ink)[插入])
  beads(((346, 368, "g"), (339, 376, "g"), (353, 376, "g"), (346, 384, "r")))
  thin-arrow(362, 377, 387, 377, head: 6)
  beads(((398, 368, "g"), (392, 376, "k"), (404, 376, "g"), (398, 384, "r")))
  thin-arrow(414, 377, 422, 377, head: 5)
  beads(((438, 368, "g"), (432, 376, "r"), (444, 376, "g"), (438, 384, "k")))
  // --- 第 4 行：点位删除 ---
  draw.content(P(248, 421), anchor: "west", text(size: 8pt, fill: c-ink)[点位])
  draw.content(P(248, 443), anchor: "west", text(size: 8pt, fill: c-ink)[删除])
  beads(((346, 420, "g"), (339, 428, "g"), (353, 428, "r"), (346, 436, "g"), (356, 437, "g"), (338, 438, "g")))
  thin-arrow(364, 430, 388, 430, head: 6)
  beads(((400, 421, "g"), (393, 429, "r"), (407, 429, "g"), (400, 437, "r"), (410, 438, "g")))
  thin-arrow(416, 430, 426, 430, head: 5)
  beads(((440, 422, "g"), (433, 430, "g"), (447, 430, "r"), (440, 438, "g"), (450, 439, "k")))

  // ===================================================================
  // 四、第 i+1 代 方框（虚线椭圆中的新候选分子群）
  // ===================================================================
  draw.rect(P(20, 429), P(217, 548), radius: L(9), fill: white, stroke: 5.5pt + c-yel)
  draw.rect(P(22.5, 431.5), P(214.5, 456), fill: c-yel, stroke: none)
  draw.rect(P(52, 430), P(188, 457), fill: white, stroke: none)
  draw.content(P(120, 444), anchor: "center", text(size: 9pt, fill: c-ink)[第 i+1 代])
  dashed-oval(130, 500, 82, 36)
  // 新候选珠链（若干 3–6 珠短链，含少量灰色珠）
  beads(((60, 470, "k"), (66, 474, "g"), (72, 478, "g"), (78, 482, "g"), (84, 486, "g")))
  beads(((64, 492, "g"), (68, 498, "g"), (72, 504, "g")))
  beads(((74, 532, "g"), (78, 526, "g"), (82, 520, "g"), (86, 514, "g"), (90, 508, "g"), (84, 536, "k"), (88, 540, "k")))
  beads(((102, 480, "g"), (108, 476, "g"), (114, 480, "g"), (108, 486, "g"), (114, 490, "g")))
  beads(((108, 512, "g"), (114, 516, "g"), (106, 520, "k"), (120, 512, "g"), (126, 508, "g")))
  beads(((138, 470, "g"), (144, 476, "g"), (150, 470, "g"), (156, 476, "k"), (162, 470, "g")))
  beads(((140, 500, "g"), (146, 504, "g"), (152, 508, "g"), (158, 504, "g"), (164, 508, "g"), (150, 512, "g")))
  beads(((176, 480, "k"), (182, 476, "g"), (188, 480, "g"), (182, 486, "g")))
  beads(((186, 494, "g"), (192, 498, "g"), (198, 502, "g"), (192, 490, "g"), (198, 486, "g")))
  beads(((176, 512, "g"), (182, 518, "g"), (188, 524, "g"), (194, 518, "g"), (200, 512, "g")))
  beads(((190, 528, "g"), (196, 528, "g"), (202, 528, "g"), (208, 528, "g")))

  // ===================================================================
  // 五、中央黄色竖条与循环大箭头
  // ===================================================================
  draw.rect(P(484, 140), P(553, 521), radius: L(9), fill: c-yel, stroke: none)
  draw.content(
    P(518, 347),
    anchor: "center",
    text(size: 3.9pt, fill: c-ink)[#text(size: 6.2pt)[优化]#text(size: 3.9pt)[年度成本共计]],
  )
  // 顶部大弧形箭头（从右向左，回到 基因操作 上方）
  curve-arrow(472, 163, 352, 108, 238, 152, w: 32, h: 24)
  // 底部大弧形箭头（从左向右，指向竖条 —— 新候选人）
  curve-arrow(224, 512, 340, 562, 476, 515, w: 32, h: 24)
  draw.content(P(313, 514), anchor: "center", text(size: 8.5pt, fill: c-ink)[新候选人])
  draw.content(P(315, 113), anchor: "center", text(size: 7.5pt, fill: c-ink)[年度成本共计])
  // 基因操作 底部 → 第 i+1 代 的弧形箭头
  curve-arrow(280, 463, 250, 485, 226, 494, w: 28, h: 22)

  // ===================================================================
  // 六、最佳溶剂（醋酸，typed-smiles）
  // ===================================================================
  ybox(820, 85, 1010, 250, [最佳溶剂], 830, 900, title-pt: 8.5pt)
  // 醋酸：按原图手工绘制（甲基展开三个 H，水平 C—C 键）
  let sfont(body) = text(size: 7.5pt, fill: c-ink, body)
  let sb(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + c-ink)
  draw.content(P(893, 170), anchor: "center", sfont[C])
  draw.content(P(935, 170), anchor: "center", sfont[C])
  draw.content(P(893, 130), anchor: "center", sfont[H])
  draw.content(P(852, 170), anchor: "center", sfont[H])
  draw.content(P(893, 210), anchor: "center", sfont[H])
  draw.content(P(964, 137), anchor: "center", sfont[O])
  draw.content(P(970, 198), anchor: "center", sfont[OH])
  sb(893, 157, 893, 141)
  sb(861, 170, 884, 170)
  sb(893, 183, 893, 197)
  sb(902, 170, 926, 170)
  // C=O 双键
  sb(930, 156, 956, 142)
  sb(934, 163, 960, 149)
  // C—OH 单键
  sb(936, 179, 951, 190)
  draw.content(P(889, 238), anchor: "center", text(size: 8.5pt, fill: c-ink)[醋酸])

  // ===================================================================
  // 七、GC 型号（官能团 → 关键物性）
  // ===================================================================
  ybox(595, 187, 755, 421, [GC 型号], 612, 745, title-pt: 8pt)
  egreen(618, 235, 26, 14.5, [CH#sub[3]], angle: -12deg)
  egreen(732, 237, 24, 14.5, [CH#sub[2]], angle: 8deg)
  egreen(677, 257, 41, 16.5, [HC=CH], angle: 18deg)
  egreen(637, 282, 32, 14.5, [HC=O], angle: 0deg)
  egreen(723, 282, 27, 13.5, [OH], angle: 0deg)
  // 红色圆点
  for (rx, ry) in ((623, 248), (643, 250), (710, 270), (735, 228), (723, 250), (640, 298), (723, 302)) {
    draw.circle(P(rx, ry), radius: L(2.2), fill: c-red, stroke: none)
  }
  // 四条向下的细箭头
  for (sx, sy, ex, ey) in ((643, 316, 642, 341), (658, 316, 660, 341), (677, 314, 680, 341), (700, 311, 704, 340)) {
    draw.line(P(sx, sy), P(ex, ey), stroke: 1.3pt + c-ink)
    draw.line(P(ex, ey), P(ex - 5, ey - 4), stroke: 1.3pt + c-ink)
    draw.line(P(ex, ey), P(ex + 3, ey - 5), stroke: 1.3pt + c-ink)
  }
  // 关键物性两行
  draw.content(P(615, 366), anchor: "center", text(size: 8pt, fill: c-ink)[p#sub[crit]])
  draw.content(P(656, 366), anchor: "center", text(size: 8pt, fill: c-ink)[T#sub[crit]])
  draw.content(P(690, 366), anchor: "center", text(size: 8pt, fill: c-ink)[μ])
  draw.content(P(722, 366), anchor: "center", text(size: 8pt, fill: c-ink)[T#sub[消融]])
  draw.content(P(615, 403), anchor: "center", text(size: 8pt, fill: c-ink)[V#sub[crit]])
  draw.content(P(656, 403), anchor: "center", text(size: 8pt, fill: c-ink)[T#sub[boil]])
  draw.content(P(690, 403), anchor: "center", text(size: 8pt, fill: c-ink)[c#sub[p]])
  draw.content(P(720, 403), anchor: "center", text(size: 8pt, fill: c-ink)[γ#sub[i]])

  // ===================================================================
  // 八、成本模型
  // ===================================================================
  ybox(595, 431, 755, 520, [成本模型], 612, 745, title-pt: 8pt)
  // 火焰
  draw.line(P(614, 492), P(606, 474), P(613, 460), P(618, 468), P(624, 456), P(629, 474), P(623, 486), close: true, fill: c-ink, stroke: none)
  // 油桶
  draw.rect(P(604, 484), P(620, 512), radius: L(2), fill: white, stroke: 1.2pt + c-ink)
  draw.line(P(604, 489), P(620, 489), stroke: 0.9pt + c-ink)
  draw.line(P(604, 507), P(620, 507), stroke: 0.9pt + c-ink)
  draw.line(P(606, 489), P(618, 507), stroke: 0.9pt + c-ink)
  draw.line(P(618, 489), P(606, 507), stroke: 0.9pt + c-ink)
  // 钞票
  draw.rect(P(640, 489), P(684, 507), radius: L(2), fill: white, stroke: 1.3pt + c-ink)
  draw.rect(P(645, 493), P(679, 503), radius: L(1), fill: none, stroke: 0.8pt + c-ink)
  draw.content(P(652, 498), anchor: "center", text(size: 7pt, fill: c-ink)[\$])
  draw.circle(P(662, 498), radius: L(2.8), fill: c-ink, stroke: none)
  draw.content(P(672, 498), anchor: "center", text(size: 7pt, fill: c-ink)[\$])
  // 输电塔
  draw.line(P(718, 462), P(711, 491), stroke: 1.2pt + c-ink)
  draw.line(P(718, 462), P(725, 491), stroke: 1.2pt + c-ink)
  for k in (0, 1, 2) {
    draw.line(P(714 + k * 1.4, 469 + k * 7), P(722 - k * 1.4, 469 + k * 7), stroke: 0.9pt + c-ink)
  }
  draw.line(P(710, 467), P(726, 467), stroke: 0.9pt + c-ink)
  // 分子环
  let hexpts = ()
  for i in range(6) {
    let a = 60deg * i + 30deg
    hexpts.push(P(718 + 11 * calc.cos(a), 502 + 11 * calc.sin(a)))
  }
  draw.line(..hexpts, close: true, stroke: 1.0pt + c-ink)
  for i in range(6) {
    let a = 60deg * i + 30deg
    draw.circle(P(718 + 11 * calc.cos(a), 502 + 11 * calc.sin(a)), radius: L(2.0), fill: white, stroke: 1.0pt + c-ink)
  }
  // 四个指向钞票的细箭头
  thin-arrow(630, 474, 641, 489, head: 6)
  thin-arrow(630, 512, 641, 502, head: 6)
  thin-arrow(700, 474, 686, 489, head: 6)
  thin-arrow(700, 512, 686, 502, head: 6)

  // 粗箭头：GC 型号 → 竖条，成本模型 → 竖条，工艺流程图 → 成本模型
  big-arrow(592, 308, 558, 308, w: 24, h: 18)
  big-arrow(592, 472, 558, 472, w: 24, h: 18)
  big-arrow(793, 472, 760, 472, w: 24, h: 18)

  // ===================================================================
  // 九、工艺流程图（双塔吸附-解吸流程）
  // ===================================================================
  ybox(796, 265, 1018, 549, [工艺流程图], 813, 980, title-pt: 8.5pt)
  let pf = 1.0pt + c-ink
  // 吸附塔（左）与解吸塔（右）
  draw.rect(P(826, 358), P(852, 445), radius: L(10), fill: white, stroke: pf)
  draw.line(P(828, 363), P(850, 390), stroke: 0.9pt + c-ink)
  draw.line(P(850, 363), P(828, 390), stroke: 0.9pt + c-ink)
  draw.line(P(828, 413), P(850, 440), stroke: 0.9pt + c-ink)
  draw.line(P(850, 413), P(828, 440), stroke: 0.9pt + c-ink)
  draw.rect(P(944, 360), P(970, 443), radius: L(10), fill: white, stroke: pf)
  draw.line(P(947, 365), P(967, 392), stroke: 0.9pt + c-ink)
  draw.line(P(967, 365), P(947, 392), stroke: 0.9pt + c-ink)
  draw.line(P(947, 414), P(967, 438), stroke: 0.9pt + c-ink)
  draw.line(P(967, 414), P(947, 438), stroke: 0.9pt + c-ink)
  draw.content(P(868, 409), anchor: "center", text(size: 6pt, fill: c-ink)[吸附剂])
  draw.content(P(987, 403), anchor: "center", text(size: 6pt, fill: c-ink)[解吸器])
  // 塔顶/塔底文字
  draw.content(P(848, 303), anchor: "center", text(size: 7pt, fill: c-ink)[删除完成])
  draw.content(P(832, 323), anchor: "center", text(size: 7.5pt, fill: c-ink)[气])
  draw.content(P(875, 346), anchor: "center", text(size: 7pt, fill: c-ink)[新鲜])
  draw.content(P(872, 362), anchor: "center", text(size: 7pt, fill: c-ink)[溶剂])
  draw.content(P(963, 303), anchor: "center", text(size: 7pt, fill: c-ink)[废弃物])
  draw.content(P(963, 323), anchor: "center", text(size: 7.5pt, fill: c-ink)[燃气])
  // 管线：左塔顶 → 顶部换热器 → 右塔顶
  draw.line(P(833, 358), P(833, 332), P(886, 332), stroke: pf)
  draw.line(P(886, 332), P(880, 328), stroke: pf)
  draw.line(P(886, 332), P(880, 336), stroke: pf)
  // 顶部换热器（圆 + 折线）
  draw.circle(P(895, 330), radius: L(10), fill: white, stroke: pf)
  draw.line(P(887, 333), P(892, 325), P(897, 335), P(903, 325), stroke: 1.0pt + c-ink)
  // 顶部换热器右出口 → 右侧立管 → 底部换热器右出口（换热器回路）
  draw.line(P(905, 331), P(932, 331), P(932, 462), stroke: pf)
  // 解吸塔顶回流：底部立管 → 顶部横管 → 塔顶
  draw.line(P(921, 462), P(921, 342), P(946, 342), stroke: pf)
  draw.line(P(946, 344), P(940, 347), stroke: pf)
  draw.line(P(946, 344), P(942, 351), stroke: pf)
  // 吸附塔底右 → 底部换热器 → 右侧换热器回路
  draw.line(P(849, 443), P(849, 462), P(876, 462), stroke: pf)
  draw.line(P(876, 462), P(870, 458), stroke: pf)
  draw.line(P(876, 462), P(870, 466), stroke: pf)
  draw.circle(P(885, 462), radius: L(10), fill: white, stroke: pf)
  draw.line(P(877, 465), P(882, 457), P(887, 467), P(893, 457), stroke: 1.0pt + c-ink)
  draw.line(P(895, 462), P(932, 462), stroke: pf)
  // 吸附塔底 → 冷却器
  draw.line(P(839, 445), P(839, 505), P(848, 505), stroke: pf)
  // 右塔顶 → 废弃物/燃气
  draw.line(P(957, 360), P(957, 330), stroke: pf)
  draw.line(P(957, 328), P(954, 334), stroke: pf)
  draw.line(P(957, 328), P(960, 334), stroke: pf)
  // 新鲜溶剂 → 左塔顶
  draw.line(P(862, 372), P(846, 360), stroke: pf)
  draw.line(P(844, 360), P(851, 360), stroke: pf)
  draw.line(P(846, 362), P(846, 355), stroke: pf)
  // 冷却器（水平管壳式换热器）
  draw.rect(P(848, 496), P(899, 514), radius: L(4), fill: white, stroke: pf)
  draw.line(P(855, 496), P(855, 514), stroke: 1.0pt + c-ink)
  draw.line(P(892, 496), P(892, 514), stroke: 1.0pt + c-ink)
  for k in range(4) {
    draw.line(P(859, 499 + k * 4), P(888, 499 + k * 4), stroke: 0.9pt + c-ink)
  }
  draw.line(P(872, 546), P(872, 518), stroke: pf)
  draw.line(P(872, 516), P(868, 522), stroke: pf)
  draw.line(P(872, 516), P(876, 522), stroke: pf)
  draw.line(P(920, 505), P(902, 505), stroke: pf)
  draw.line(P(900, 505), P(906, 501), stroke: pf)
  draw.line(P(900, 505), P(906, 509), stroke: pf)
  // 底部文字（原图含 “↑Cooler↑?” 标记）
  draw.content(P(905, 490), anchor: "center", text(size: 7.5pt, fill: c-ink)[↑Cooler↑?])
  draw.content(P(918, 537), anchor: "center", text(size: 7.5pt, fill: c-ink)[进料])
  draw.content(P(975, 537), anchor: "center", text(size: 7.5pt, fill: c-ink)[惰性气体])
  // 冷却器右出口 → 进料；惰性气体 → 解吸塔底 的向上箭头
  draw.line(P(899, 505), P(917, 505), P(917, 528), stroke: pf)
  draw.line(P(964, 530), P(964, 449), stroke: pf)
  draw.line(P(964, 447), P(960, 453), stroke: pf)
  draw.line(P(964, 447), P(968, 453), stroke: pf)
})
