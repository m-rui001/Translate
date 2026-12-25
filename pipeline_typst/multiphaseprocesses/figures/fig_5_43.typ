// =====================================================================
// 图 5.42（书中编号 5.42，文件 fig_5_43）—— 参数不确定性下的 Pareto 前沿
//   及两种反应器流程方案示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_43.png（1061×1125 px）
// 内容：
//   (1) 上半部：期望选择性 E(S) 对选择性方差 Var(S) 的 Pareto 前沿曲线，
//       标注低/中/高方差的三个示例设计点 A、B、C，以及 ΔE1、ΔE2 与
//       ΔE1≈ΔE2 的对照；
//   (2) 中部：图题（Figure 5.42: ...）；
//   (3) 下半部：两种流程方案——左为 PFR + CSTR，右为 SBR 型小罐 + CSTR，
//       实线表示连续流（Continuous flow），虚线表示间歇流（Discontinuous flow）。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 18 / 1061
#set page(width: 18cm, height: 488 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, if y < 637 { -(10000 + 637 - y) * u } else { -(y - 637) * u })

// ------------------------- 调色板（PIL 取色） -------------------------
#let c-bg     = rgb("#FFFFFF")
#let c-ink    = rgb("#111111")
#let c-gray   = rgb("#BBBDC0")      // 设备灰
#let c-dark   = rgb("#3A3A3A")      // PFR 管匝条纹
#let c-blue   = rgb("#0EAEE5")      // 液体（水相）蓝色
#let c-curve  = rgb("#0EAEE5")      // 曲线蓝
#let c-red    = rgb("#ED1C24")      // A 点红圈
#let c-green  = rgb("#89C763")      // B 点绿圈
#let c-orange = rgb("#FDBD29")      // C 点橙圈
#let c-dash   = rgb("#111111")

// ------------------------- 绘图区坐标换算（线性） -------------------------
#let px0 = 75            // Var(S) = 1
#let px1 = 664           // Var(S) = 7
#let py0 = 28            // E(S) = 61
#let py1 = 376           // E(S) = 68
#let X(v) = px0 + (v - 1) / 6 * (px1 - px0)
#let Y(e) = py0 + (e - 61) / 7 * (py1 - py0)

// ------------------------- 通用绘图辅助 -------------------------
// 实线细管线
#let pipe(pts, dash: false, thick: 1.0pt) = {
  for i in range(1, pts.len()) {
    let (x0, y0) = pts.at(i - 1)
    let (x1, y1) = pts.at(i)
    draw.line(P(x0, y0), P(x1, y1),
      stroke: (paint: c-ink, thickness: thick, dash: if dash { "dashed" } else { none }))
  }
}

// 开放式 V 形箭头（dir = "down" / "right" / "up" / "left"）
#let arrowhead(x, y, dir, size: 8) = {
  let s = size
  // 像素坐标 y 向下：箭尖在 (x,y)，翼线应位于箭尖后方（反方向）
  if dir == "down" or dir == "up" {
    let wy = if dir == "down" { y - s } else { y + s }
    draw.line(P(x - s * 0.7, wy), P(x, y), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.line(P(x + s * 0.7, wy), P(x, y), stroke: (paint: c-ink, thickness: 1.1pt))
  } else {
    let wx = if dir == "right" { x - s } else { x + s }
    draw.line(P(wx, y - s * 0.7), P(x, y), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.line(P(wx, y + s * 0.7), P(x, y), stroke: (paint: c-ink, thickness: 1.1pt))
  }
}

// 空心块状大箭头（水平向右）：(x0,y0)-(x1,y1) 为包围盒
#let block-arrow-right(x0, y0, x1, y1) = {
  let yc = (y0 + y1) / 2
  let h = (y1 - y0) / 2
  let head-x = x1 - 22
  draw.line(
    P(x0, yc - h * 0.5), P(head-x, yc - h * 0.5), P(head-x, y0),
    P(x1, yc), P(head-x, y1), P(head-x, yc + h * 0.5), P(x0, yc + h * 0.5),
    close: true, fill: c-bg, stroke: (paint: c-ink, thickness: 1.1pt),
  )
}

// 空心块状大箭头（竖直向上）：(x0,y0)-(x1,y1) 包围盒，y0 为顶部
#let block-arrow-up(x0, y0, x1, y1) = {
  let xc = (x0 + x1) / 2
  let w = (x1 - x0) / 2
  let head-y = y0 + 26
  draw.line(
    P(xc - w * 0.5, y1), P(xc - w * 0.5, head-y), P(x0, head-y),
    P(xc, y0), P(x1, head-y), P(xc + w * 0.5, head-y), P(xc + w * 0.5, y1),
    close: true, fill: c-bg, stroke: (paint: c-ink, thickness: 1.1pt),
  )
}

// 椭圆弧采样点：自左端点 (cx-rx, cy) 经下方（down=true）或上方到右端点
// 返回原图像素坐标数组，用于以折线逼近光滑的罐底/罐顶封头。
#let half-ellipse(cx, cy, rx, ry, down: true, n: 20) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = (180 - i * 180 / n) * calc.pi / 180
    let y = if down { cy + ry * calc.sin(a) } else { cy - ry * calc.sin(a) }
    pts.push((cx + rx * calc.cos(a), y))
  }
  pts
}

// 立式搅拌罐（CSTR）：x0..x1 为宽度，yt 为罐顶，yb 为罐体直壁底端，
// 底部以半椭圆封头向下凸出（凸出量 ry）；fill-frac 为液体高度占罐高比例。
#let stirred-tank(x0, x1, yt, yb, ry, fill-frac: 0.55, motor: true) = {
  let cx = (x0 + x1) / 2
  let w = x1 - x0
  let rx = w / 2
  let liq-y = yt + (yb - yt) * (1 - fill-frac)
  let arc = half-ellipse(cx, yb, rx, ry, down: true)
  // 蓝色液体：直壁段矩形 + 底部椭圆封头（合并为一条闭合路径填充）
  let fill-pts = ((x0, liq-y), (x0, yb),) + arc + ((x1, yb), (x1, liq-y),)
  draw.line(..fill-pts.map(p => P(p.at(0), p.at(1))), close: true, fill: c-blue, stroke: none)
  // 罐体轮廓：顶部横线 + 两侧直壁 + 底部椭圆弧
  let out-pts = ((x0, yb),) + arc + ((x1, yb), (x1, yt), (x0, yt),)
  draw.line(..out-pts.map(p => P(p.at(0), p.at(1))), close: true, fill: none,
    stroke: (paint: c-ink, thickness: 1.3pt))
  // 搅拌轴 + 蓝色折线形桨叶
  let y-imp = yb - 14
  draw.line(P(cx, yt - 34), P(cx, y-imp), stroke: (paint: c-ink, thickness: 1.1pt))
  let hw = w * 0.26
  draw.line(
    P(cx - hw, y-imp - 8), P(cx - hw, y-imp + 6), P(cx + hw, y-imp - 4),
    P(cx + hw, y-imp + 10),
    stroke: (paint: c-ink, thickness: 1.6pt),
  )
  // 电机（灰色机壳 + 四道散热片横线）
  if motor {
    draw.rect(P(cx - 13, yt - 76), P(cx + 13, yt - 34), fill: c-gray,
      stroke: (paint: c-ink, thickness: 1.2pt), radius: 2 * u)
    for i in range(0, 4) {
      let yy = yt - 69 + i * 9
      draw.line(P(cx - 17, yy), P(cx + 17, yy), stroke: (paint: c-ink, thickness: 1.6pt))
    }
  }
}

// 胶囊形小罐（SBR / 存液罐）：圆角顶部与底部，下部充蓝色液体
#let capsule-tank(x0, x1, yt, yb, fill-frac: 0.42) = {
  let cx = (x0 + x1) / 2
  let r = (x1 - x0) / 2
  let ry = r * 1.35
  let yc-top = yt + ry
  let yc-bot = yb - ry
  let top-arc = half-ellipse(cx, yc-top, r, ry, down: false)
  let bot-arc = half-ellipse(cx, yc-bot, r, ry, down: true)
  let liq-y = yt + (yb - yt) * (1 - fill-frac)
  // 液体（下半部，含底部圆弧）
  let lpts = ((x0, liq-y), (x0, yc-bot),) + bot-arc + ((x1, yc-bot), (x1, liq-y),)
  draw.line(..lpts.map(p => P(p.at(0), p.at(1))), close: true, fill: c-blue, stroke: none)
  // 整体轮廓：顶部弧 + 右侧直壁 + 底部弧 + 左侧直壁
  let opts = top-arc + ((x1, yc-bot),) + bot-arc.rev() + ((x0, yc-top),)
  draw.line(..opts.map(p => P(p.at(0), p.at(1))), close: true, fill: none,
    stroke: (paint: c-ink, thickness: 1.2pt))
}

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(1061, 1125), fill: c-bg, stroke: none)

  // ===================================================================
  // 1) Pareto 前沿图
  // ===================================================================
  // 坐标轴框
  draw.rect(P(px0, py0), P(px1, py1), fill: none, stroke: (paint: c-ink, thickness: 1.2pt))
  // 网格：横向 E = 62..67，纵向 Var = 2..6（灰色虚线）
  for e in range(62, 68) {
    let y = Y(e)
    let x = px0
    while x < px1 {
      draw.line(P(x, y), P(x + 7, y), stroke: (paint: rgb("#8A8C8E"), thickness: 0.8pt))
      x += 14
    }
  }
  // 纵向网格（虚线）
  for v in range(2, 7) {
    let x = X(v)
    let y = py0
    while y < py1 {
      draw.line(P(x, y), P(x, y + 7), stroke: (paint: rgb("#8A8C8E"), thickness: 0.8pt))
      y += 14
    }
  }
  // 两条水平黑色虚线（E ≈ 61.05 与 E ≈ 64.35）
  let y-ref1 = 25
  let y-ref2 = 195
  for yr in (y-ref1, y-ref2) {
    let x = px0
    while x < px1 {
      draw.line(P(x, yr), P(x + 11, yr), stroke: (paint: c-ink, thickness: 1.4pt))
      x += 16
    }
  }
  // 刻度与刻度数字
  for v in range(1, 8) {
    let x = X(v)
    draw.line(P(x, py1), P(x, py1 + 7), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(x, py1 + 10), anchor: "north", text(size: 12pt, fill: c-ink, str(v)))
  }
  for e in range(61, 69) {
    let y = Y(e)
    draw.line(P(px0, y), P(px0 + 7, y), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(px0 - 8, y), anchor: "east", text(size: 12pt, fill: c-ink, str(e)))
  }
  // 轴标题
  draw.content(P(28, (py0 + py1) / 2), anchor: "center", {
    set text(size: 15pt, fill: c-ink)
    rotate(-90deg, reflow: true)[E(S)]
  })
  draw.content(P((px0 + px1) / 2, py1 + 32), anchor: "north", text(size: 15pt, fill: c-ink)[Var(S)])

  // Pareto 曲线（蓝），关键点 A、B、C 为圆点标记
  let curve-pts = (
    (104, 26), (105, 29), (106, 35), (108, 46), (110, 56), (112, 67),
    (114, 77), (117, 92), (120, 108), (123, 125), (126, 140), (130, 161),
    (136, 175), (142, 186), (148, 194), (160, 207), (172, 217), (190, 233),
    (210, 249), (230, 260), (250, 271), (270, 280), (290, 286), (310, 293),
    (330, 299), (350, 303.5), (370, 308.5), (390, 313), (410, 317),
    (430, 320.5), (450, 324), (470, 327), (490, 330.5), (500, 332),
    (530, 334.5), (550, 336.5), (570, 338), (590, 340), (600, 341),
    (630, 342), (653, 342),
  )
  for i in range(1, curve-pts.len()) {
    let (x0, y0) = curve-pts.at(i - 1)
    let (x1, y1) = curve-pts.at(i)
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: c-curve, thickness: 2.2pt), line-cap: "round")
  }
  // 三个空心彩色圆圈（A 红、B 绿、C 橙）
  draw.circle(P(105, 31), radius: 7 * u, fill: none, stroke: (paint: c-red, thickness: 1.7pt))
  draw.circle(P(148, 194), radius: 7 * u, fill: none, stroke: (paint: c-green, thickness: 1.7pt))
  draw.circle(P(653, 342), radius: 7 * u, fill: none, stroke: (paint: c-orange, thickness: 1.7pt))
  // 设计点字母标注（粗斜体）
  let tag(x, y, s) = draw.content(P(x, y), anchor: "center",
    text(style: "italic", weight: "bold", size: 14pt, fill: c-ink, s))
  tag(95, 57, [A])
  tag(132, 223, [B])
  tag(634, 372, [C])

  // ΔE 双向箭头（E1、E2）与文字
  let double-arrow-v(x, y0, y1) = {
    draw.line(P(x, y0), P(x, y1), stroke: (paint: c-ink, thickness: 1.4pt))
    draw.line(P(x - 4, y0 + 8), P(x, y0), P(x + 4, y0 + 8), stroke: (paint: c-ink, thickness: 1.4pt))
    draw.line(P(x - 4, y1 - 8), P(x, y1), P(x + 4, y1 - 8), stroke: (paint: c-ink, thickness: 1.4pt))
  }
  double-arrow-v(205, 33, 188)
  double-arrow-v(621, 198, 342)
  draw.content(P(178, 140), anchor: "center", text(size: 11pt, fill: c-ink)[ΔE#sub[1]])
  draw.content(P(592, 262), anchor: "center", text(size: 11pt, fill: c-ink)[ΔE#sub[2]])
  draw.content(P(574, 104), anchor: "center", text(size: 11pt, fill: c-ink)[ΔE#sub[1] ≈ ΔE#sub[2]])

  // ===================================================================
  // 2) 图题（三行，左对齐）
  // ===================================================================
  draw.content(P(10, 488), anchor: "west", text(size: 10pt, fill: c-ink)[
    *Figure 5.42:* Pareto front of expected selectivity versus selectivity variance for parametric
  ])
  draw.content(P(10, 526), anchor: "west", text(size: 10pt, fill: c-ink)[
    uncertainties at 99.5% expected conversion. Exemplary designs A, B, and C denote Pareto optimal
  ])
  draw.content(P(10, 564), anchor: "west", text(size: 10pt, fill: c-ink)[
    points with low, middle, and high variance (taken with permission from [91]).
  ])

  // ===================================================================
  // 3) 左流程：PFR + CSTR
  // ===================================================================
  // 进料文字与块箭头
  draw.content(P(38, 660), anchor: "center", text(size: 11.5pt, fill: c-ink)[CO,H#sub[2]])
  block-arrow-right(12, 688, 81, 714)
  block-arrow-right(12, 732, 81, 758)
  draw.content(P(38, 785), anchor: "center", text(size: 11.5pt, fill: c-ink)[进料])
  // 循环块箭头与文字
  block-arrow-up(118, 795, 144, 864)
  draw.content(P(128, 884), anchor: "center", text(size: 11.5pt, fill: c-ink)[循环])

  // PFR 立管：灰色管体 + 顶部/底部白色集箱 + 水平管匝条纹
  let pfr-x0 = 188
  let pfr-x1 = 263
  let pfr-y0 = 798
  let pfr-y1 = 1072
  // 顶部与底部白色小封头
  draw.rect(P(192, pfr-y0), P(259, pfr-y0 + 12), fill: c-bg, stroke: (paint: c-ink, thickness: 1.1pt))
  draw.rect(P(216, pfr-y1), P(262, pfr-y1 + 18), fill: c-bg, stroke: (paint: c-ink, thickness: 1.1pt))
  // 灰色管体
  draw.rect(P(pfr-x0, pfr-y0 + 8), P(pfr-x1, pfr-y1), fill: c-gray, stroke: (paint: c-ink, thickness: 1.2pt))
  // 管匝：密集的深灰色微斜细条纹（原图约 34 匝、线宽 1px 左右）
  let n-turn = 34
  for i in range(0, n-turn) {
    let t = i / (n-turn - 1)
    let y = pfr-y0 + 14 + t * (pfr-y1 - pfr-y0 - 20)
    draw.line(P(pfr-x0 + 2, y), P(pfr-x1 - 1, y + 2.2), stroke: (paint: c-dark, thickness: 0.9pt))
  }

  // PFR 进料：实线来自 Feed（箭头向下进入 PFR 顶部）
  pipe(((81, 745), (205, 745), (205, 792)))
  arrowhead(205, 795, "down", size: 9)
  // 循环线：Recycle 箭头向上汇入进料横管
  pipe(((131, 795), (131, 745)))
  // 虚线来自 CO,H2：向右延伸并分支进入 PFR 与 CSTR
  pipe(((81, 701), (406, 701), (406, 868)), dash: true)
  arrowhead(406, 871, "down", size: 9)
  pipe(((233, 701), (233, 792)), dash: true)
  arrowhead(233, 795, "down", size: 9)
  // 循环线汇合点
  pipe(((131, 745), (81, 745)))

  // CSTR 罐体
  stirred-tank(316, 422, 876, 966, 38, fill-frac: 0.50)
  // CSTR 出口：罐底引下后水平向右排出
  pipe(((370, 1004), (370, 1055), (420, 1055)))
  block-arrow-right(420, 1042, 482, 1068)
  draw.content(P(432, 1020), anchor: "center", text(size: 10.5pt, fill: c-ink)[#emph[V]#sub[CSTR] = 1.0l])

  // PFR → CSTR 的连接管：底部出口向下折向右，再沿竖管上升进入罐顶
  pipe(((224, 1082), (224, 1096), (280, 1096)))
  arrowhead(280, 1096, "right", size: 9)
  pipe(((282, 1096), (282, 850), (330, 850), (330, 873)))
  arrowhead(330, 876, "down", size: 9)

  // PFR 参数文字
  let eq-text(y, s) = draw.content(P(34, y), anchor: "west", text(size: 10.5pt, fill: c-ink, s))
  eq-text(1003, [#emph[V]#sub[PFR] = 2.2l])
  eq-text(1042, [#emph[d]#sub[PFR] = 3.0mm])
  eq-text(1081, [#emph[L]#sub[PFR] = 311m])

  // ===================================================================
  // 4) 右流程：SBR 小罐 + CSTR
  // ===================================================================
  // 进料与循环
  draw.content(P(575, 700), anchor: "center", text(size: 11.5pt, fill: c-ink)[CO,H#sub[2]])
  block-arrow-right(557, 730, 630, 756)
  block-arrow-right(557, 774, 630, 800)
  draw.content(P(575, 822), anchor: "center", text(size: 11.5pt, fill: c-ink)[进料])
  block-arrow-up(657, 838, 681, 900)
  draw.content(P(660, 920), anchor: "center", text(size: 11.5pt, fill: c-ink)[循环])

  // 图例：实线 = 连续流，虚线 = 间歇流
  draw.line(P(740, 700), P(790, 700), stroke: (paint: c-ink, thickness: 1.3pt))
  draw.content(P(798, 700), anchor: "west", text(size: 11.5pt, fill: c-ink)[连续流])
  pipe(((740, 727), (790, 727)), dash: true)
  draw.content(P(798, 727), anchor: "west", text(size: 11.5pt, fill: c-ink)[不连续流])

  // 虚线主干（来自 CO,H2）：在 x=810 分支入中间罐，在 x=970 入右侧 CSTR
  pipe(((630, 743), (970, 743), (970, 903)), dash: true)
  arrowhead(970, 906, "down", size: 9)
  pipe(((810, 743), (810, 873)), dash: true)
  arrowhead(810, 876, "down", size: 9)

  // 实线进料（来自 Feed）：至 x=735 后向下进入胶囊罐 1，并在 x=670 汇入循环
  pipe(((630, 787), (735, 787), (735, 800)))
  arrowhead(735, 803, "down", size: 9)
  pipe(((670, 838), (670, 787)))

  // 胶囊罐 1（上方，SBR 进料缓冲罐）
  capsule-tank(710, 750, 807, 882, fill-frac: 0.36)
  // 虚线：罐 1 底部 → 中间搅拌罐顶部
  pipe(((730, 882), (730, 895), (762, 895), (762, 905)), dash: true)
  arrowhead(762, 908, "down", size: 8)

  // 中间搅拌罐（SBR）
  stirred-tank(749, 816, 910, 970, 20, fill-frac: 0.42)
  // 虚线：中间罐底部 → 下方胶囊罐 3 顶部
  pipe(((782, 990), (782, 1008), (814, 1008), (814, 1020)), dash: true)
  arrowhead(814, 1023, "down", size: 8)
  // 中间罐参数（右端止于 x≈779，避免与下方虚线出口相压）
  draw.content(P(771, 1006), anchor: "east", text(size: 10.5pt, fill: c-ink)[#emph[V]#sub[SBR] = 0.55l])

  // 胶囊罐 3（下方）
  capsule-tank(800, 843, 1026, 1100, fill-frac: 0.40)
  // 实线：胶囊罐 3 底部出口（罐底中心 x=823）→ 右行至竖管（x=869）→ 上升 → 进入 CSTR 顶部左侧
  pipe(((823, 1092), (823, 1102), (869, 1102)))
  arrowhead(866, 1102, "right", size: 9)
  pipe(((869, 1102), (869, 878), (892, 878), (892, 903)))
  arrowhead(892, 906, "down", size: 9)

  // 右侧 CSTR
  stirred-tank(884, 979, 906, 995, 38, fill-frac: 0.50)
  // 出口
  pipe(((931, 1030), (931, 1073), (962, 1073)))
  block-arrow-right(962, 1060, 1028, 1086)
  // 原图右侧 CSTR 容积标注字号明显小于左侧，且右端不得出页
  draw.content(P(1000, 1042), anchor: "center", text(size: 8.2pt, fill: c-ink)[#emph[V]#sub[CSTR] = 1.0l])
})
