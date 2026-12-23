// =====================================================================
// 图 4.104 —— 颗粒稳定乳液/泡沫界面膨胀流变与界面形貌（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_104.png（1050×511 px）
//
// 结构：
//   (a) 双横轴、单纵轴流变曲线图：
//       下横轴 = 颗粒质量分数 w [wt%]（0.0%–3.0%），
//       上横轴 = 表面浓度 Γ [g m⁻²]（1.0–6.0，与 w 线性对应），
//       左纵轴 = 弹性/黏性模量 E′、E″ 与膨胀黏弹性 E* [mN m⁻¹]；
//       三组数据：黑方块 E*、空心菱形 E′、灰圆 E″；
//       灰底区域标注 "multilayer"，其分界线即 w = 0.5 wt%（Γ = 1.0 g m⁻²）。
//   (b) 装置与样品示意（上：液滴/水界面图；中：实验条件文本框与图例；
//       右：水相中颗粒层界面的电子显微照片的矢量示意）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1050
#let H = 511
#let u = 20 / W // 画布宽 20 cm
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板 -------------------------
#let c-ink   = rgb("#221F20") // 主线稿与文字
#let c-graybg = rgb("#C0BDBB") // 多层区底色
#let c-grid  = rgb("#A6A3A1") // 水平次网格线
#let c-vgrid = rgb("#959391") // 多层区内的竖直网格线
#let c-circle = rgb("#979593") // E″ 灰圆填充
#let c-pink  = rgb("#C86060") // 液滴轮廓的淡红细线

// ------------------------- 坐标系映射（像素） -------------------------
// 主图框：x ∈ [135, 515]，y ∈ [103, 433]
// 左纵轴 E [mN/m]：0 在 y=433，140 在 y=103 → y(E) = 433 − 2.3571 E
// 下横轴 w [wt%]：0 在 x=135，3.0 在 x=515 → x(w) = 135 + 126.667 w
// 上横轴 Γ [g/m²]：0 在 x=134.5，1.0 在 x=189 → x = 134.5 + 54.6 Γ
#let x-frame-l = 135
#let x-frame-r = 515
#let y-frame-t = 103
#let y-frame-b = 433
// 水平网格线（E = 20,40,...,120 对应的 y）
#let y-grid = (150, 197, 244.4, 291.6, 338.7, 385.9)
// 竖直网格线（w = 0.5..2.5 wt% 对应的 x）
#let x-grid = (197, 260.5, 323.5, 386.5, 449.5)
// 上横轴刻度位置（Γ = 1..6）
#let x-top-ticks = (189, 244, 298, 353, 407.5, 462)

// ------------------------- 数据标记 helper -------------------------
// 黑色实心方块（E*，边长 18 px）
#let sq(cx, cy, s: 18) = draw.rect(
  P(cx - s / 2, cy + s / 2), P(cx + s / 2, cy - s / 2),
  fill: c-ink, stroke: none,
)
// 空心菱形（E′，半对角线 10 px，白色填充 + 2 pt 粗黑边）
#let dia(cx, cy, r: 10) = draw.line(
  P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy), close: true,
  fill: white, stroke: stroke(paint: c-ink, thickness: 2pt, join: "miter"),
)
// 灰色圆（E″，半径 8.5 px）
#let cir(cx, cy, r: 8.5) = draw.circle(
  P(cx, cy), radius: r * u,
  fill: c-circle, stroke: stroke(paint: c-ink, thickness: 1.8pt),
)

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================================================================
  // (a) 流变曲线主图
  // ===================================================================
  // 多层区灰色底（Γ ≥ 1.0 即 w ≥ 0.5 wt% 的右侧区域）
  draw.rect(P(197, y-frame-t), P(x-frame-r, y-frame-b), fill: c-graybg, stroke: none)

  // 水平次网格线（贯穿整个绘图区）
  for gy in y-grid {
    draw.line(P(x-frame-l, gy), P(x-frame-r, gy), stroke: stroke(paint: c-grid, thickness: 1pt))
  }
  // 多层区内的竖直网格线（w = 0.5..2.5 wt%）
  for gx in x-grid {
    draw.line(P(gx, y-frame-t), P(gx, y-frame-b), stroke: stroke(paint: c-vgrid, thickness: 1pt))
  }

  // --- 图框（粗黑边） ---
  draw.rect(
    P(x-frame-l, y-frame-t), P(x-frame-r, y-frame-b),
    stroke: stroke(paint: c-ink, thickness: 2.2pt, join: "miter"),
  )

  // --- 上横轴刻度（Γ = 1..6，向内短线） ---
  for tx in x-top-ticks {
    draw.line(P(tx, y-frame-t), P(tx, y-frame-t + 9), stroke: stroke(paint: c-ink, thickness: 1.6pt))
  }
  // --- 左纵轴刻度：主刻度每 20（向内 9 px），次刻度每 10（向内 5 px） ---
  for k in range(0, 15) {
    let yy = y-frame-b - k * (y-frame-b - y-frame-t) / 14
    let major = calc.even(k) // k 偶数 → 主刻度
    draw.line(
      P(x-frame-l, yy), P(x-frame-l + if major { 9 } else { 5 }, yy),
      stroke: stroke(paint: c-ink, thickness: if major { 1.6pt } else { 1.1pt }),
    )
  }

  // --- 上横轴刻度标签 1.0–6.0 ---
  for (i, tx) in x-top-ticks.enumerate() {
    draw.content(P(tx + 3, 88), text(size: 11pt, fill: c-ink)[#(i + 1).0], anchor: "center")
  }
  // --- 左纵轴刻度标签 0–140 ---
  for k in range(0, 8) {
    let v = k * 20
    let yy = y-frame-b - v * (y-frame-b - y-frame-t) / 140
    draw.content(P(118, yy), text(size: 11pt, fill: c-ink)[#v], anchor: "east")
  }
  // --- 下横轴刻度标签 0.0%–3.0%（位置逐项对应原图刻度中心） ---
  let w-labels = ("0.0%", "0.5%", "1.0%", "1.5%", "2.0%", "2.5%", "3.0%")
  let w-label-x = (143, 205, 267, 328, 394, 455, 516)
  for (i, lab) in w-labels.enumerate() {
    draw.content(P(w-label-x.at(i), 447), text(size: 11pt, fill: c-ink)[#lab], anchor: "center")
  }

  // --- 轴标题 ---
  draw.content(P(338, 55), text(size: 11pt, fill: c-ink)[surface concentration Γ [g m#super[−2]]], anchor: "center")
  draw.content(P(330, 470), text(size: 11pt, fill: c-ink)[particle mass fraction #emph[w] [wt%]], anchor: "center")
  // 左侧两条旋转纵轴标题
  draw.content(
    P(25, 268), text(size: 11pt, fill: c-ink)[elastic/viscous modulus E′, E″ [mN m#super[−1]]],
    anchor: "center", angle: -90deg,
  )
  draw.content(
    P(56, 268), text(size: 11pt, fill: c-ink)[dilatational viscoelasticity E#sym.ast [mN m#super[−1]]],
    anchor: "center", angle: -90deg,
  )

  // --- 数据系列一：黑方块 E*（画在最底层） ---
  for (cx, cy) in ((142, 377), (167, 386), (197, 390), (229, 370), (262, 338), (294, 319), (451, 123)) {
    sq(cx, cy)
  }
  // --- 数据系列二：灰圆 E″ ---
  for (cx, cy) in ((133, 389), (143, 381), (167, 394), (229, 416), (262, 406), (294, 398), (451, 393)) {
    cir(cx, cy)
  }
  // --- 数据系列三：空心菱形 E′（画在最上层） ---
  for (cx, cy) in ((137, 404), (151, 408), (167, 406), (198, 403), (229, 385), (262, 353), (294, 334), (451, 137)) {
    dia(cx, cy)
  }

  // --- "multilayer" 双向箭头（y ≈ 244，x 198→512） ---
  draw.line(P(198, 244), P(512, 244), stroke: stroke(paint: c-ink, thickness: 2.2pt))
  // 左箭头（开口 V 形）
  draw.line(P(207, 235), P(198, 244), P(207, 253), stroke: stroke(paint: c-ink, thickness: 2.2pt))
  // 右箭头
  draw.line(P(503, 235), P(512, 244), P(503, 253), stroke: stroke(paint: c-ink, thickness: 2.2pt))
  draw.content(P(340, 216), text(size: 11pt, fill: c-ink)[multilayer], anchor: "center")

  // --- 面板标号 (a) ---
  draw.circle(P(29, 27), radius: 15 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.content(P(29, 27), text(size: 12pt, weight: "bold", style: "italic", fill: c-ink)[a], anchor: "center")

  // ===================================================================
  // (b) 右侧：液滴示意、实验条件框、图例与显微照片示意
  // ===================================================================
  // --- 面板标号 (b) ---
  draw.circle(P(782, 27), radius: 15 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.content(P(782, 27), text(size: 12pt, weight: "bold", style: "italic", fill: c-ink)[b], anchor: "center")

  // --- 上部：液滴/水界面示意框 ---
  draw.rect(
    P(548, 102), P(754, 235), radius: 8 * u,
    fill: white, stroke: stroke(paint: c-ink, thickness: 2.2pt),
  )
  // 水相标注
  draw.content(P(556, 119), text(size: 10pt, fill: c-ink)[H#sub[2]O], anchor: "west")
  // 液滴：外层深色椭圆（界面阴影），内层白色椭圆（1-十二烯 + 颗粒相）
  // 用多边形采样生成椭圆（便于精确控制长宽比）
  let ellipse-pts(cx, cy, rx, ry, n: 72) = range(n + 1).map(i => {
    let a = i / n * 2 * calc.pi
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..ellipse-pts(652, 169, 101, 49), close: true, fill: c-ink, stroke: none)
  draw.line(..ellipse-pts(652, 169, 93, 43), close: true, fill: none, stroke: stroke(paint: c-pink, thickness: 0.8pt))
  draw.line(..ellipse-pts(652, 169, 85, 35), close: true, fill: white, stroke: none)
  // 液滴内部两行文字
  draw.content(P(652, 154), text(size: 11pt, fill: c-ink)[1-dodecene], anchor: "center")
  draw.content(P(652, 182), text(size: 11pt, fill: c-ink)[\+ particles], anchor: "center")

  // --- 中部：实验条件文本框 ---
  draw.rect(
    P(548, 239), P(754, 496), radius: 8 * u,
    fill: white, stroke: stroke(paint: c-ink, thickness: 2.2pt),
  )
  // 条件文字（左对齐，x = 562）
  let cond(x, y, body) = draw.content(P(x, y), text(size: 10pt, fill: c-ink, body), anchor: "west")
  cond(560, 262, [1-dodecene, water,])
  cond(560, 287, [HDK H20])
  cond(560, 312, [#emph[n] = 13000 min#super[−1]])
  cond(560, 337, [freq. = 0.1 Hz])
  cond(560, 362, [ampl. = 3.8%])
  cond(560, 387, [T = 293 K])
  // 分隔线
  draw.line(P(550, 407), P(752, 407), stroke: stroke(paint: rgb("#7A7A7A"), thickness: 1.2pt))
  // 图例：方块 E*、菱形 E′、圆 E″
  sq(566, 421, s: 14)
  draw.content(P(582, 421), text(size: 10pt, fill: c-ink)[E#sym.ast viscoelasticity], anchor: "west")
  dia(566, 448, r: 8)
  draw.content(P(582, 448), text(size: 10pt, fill: c-ink)[E′ elast. modulus], anchor: "west")
  cir(566, 474, r: 7.5)
  draw.content(P(582, 474), text(size: 10pt, fill: c-ink)[E″ visc. modulus], anchor: "west")

  // --- 右部：显微照片矢量示意（圆角矩形框，x 767–1036, y 102–370） ---
  // 底色：左上中灰 → 右下近黑的对角渐变（模拟水相背景）
  let sem-fill = gradient.linear(
    rgb("#ADADAD"), rgb("#8A8A8A"), rgb("#3A3A3A"), rgb("#1A1A1A"),
    angle: -48deg,
  )
  draw.rect(P(767, 102), P(1036, 370), radius: 8 * u, fill: sem-fill, stroke: none)

  // 右下方深色相（液滴本体）：
  // 三层由浅到深的多边形模拟颗粒层内侧的模糊过渡，边界整体沿 (1010,106)→(770,332) 斜线
  draw.line(
    P(1036, 104), P(990, 120), P(935, 152), P(885, 190), P(840, 226),
    P(800, 268), P(775, 316), P(766, 348), P(767, 370), P(1036, 370), close: true,
    fill: rgb("#575757"), stroke: none,
  )
  draw.line(
    P(1036, 114), P(994, 128), P(944, 160), P(896, 198), P(852, 235),
    P(815, 276), P(790, 322), P(780, 370), P(1036, 370), close: true,
    fill: rgb("#333333"), stroke: none,
  )
  draw.line(
    P(1036, 130), P(1000, 140), P(954, 172), P(908, 210), P(866, 246),
    P(832, 286), P(812, 330), P(808, 370), P(1036, 370), close: true,
    fill: rgb("#191919"), stroke: none,
  )
  // 左下角颗粒层外缘：用若干中灰/浅灰不规则团块模拟颗粒堆积（越靠下越暗）
  let blob(cx, cy, rx, ry, fill, seed: 0) = {
    let pts = range(29).map(i => {
      let a = i / 28 * 2 * calc.pi
      let rr = 1 + 0.22 * calc.sin(a * 3 + seed) + 0.12 * calc.sin(a * 5 + seed * 2)
      P(cx + rx * rr * calc.cos(a), cy + ry * rr * calc.sin(a))
    })
    draw.line(..pts, close: true, fill: fill, stroke: none)
  }
  blob(782, 330, 20, 26, rgb("#9A9A9A"), seed: 1)
  blob(800, 350, 26, 18, rgb("#787878"), seed: 2)
  blob(836, 356, 24, 15, rgb("#565656"), seed: 3)

  // 颗粒层：沿界面斜带密集分布的不规则小颗粒（确定性伪随机，无外部依赖）
  let band = (
    (1012, 106), (982, 122), (952, 140), (924, 162), (898, 184), (872, 208),
    (848, 232), (824, 256), (802, 282), (784, 308), (772, 334), (768, 356),
  )
  for i in range(0, 420) {
    // 沿折线定位（t ∈ [0,1]），并按伪随机公式偏移到界面两侧
    let t = i / 420
    let f = t * (band.len() - 1)
    let k = calc.floor(f)
    let frac = f - k
    let p0 = band.at(k)
    let p1 = band.at(calc.min(k + 1, band.len() - 1))
    let bx = p0.at(0) + (p1.at(0) - p0.at(0)) * frac
    let by = p0.at(1) + (p1.at(1) - p0.at(1)) * frac
    // 伪随机偏移：沿界面法向 ±7 px、切向 ±12 px
    let r1 = calc.rem(i * 37 + 11, 29) / 14.5 - 1
    let r2 = calc.rem(i * 53 + 7, 23) / 11.5 - 1
    let px = bx + r1 * 13 + r2 * 6
    let py = by + r2 * 10 - r1 * 4
    let rad = 1.5 + calc.rem(i * 13, 9) / 9 * 2.4
    // 颗粒灰度在近白/亮灰/中灰/暗灰之间不规则交替，形成颗粒质感
    let shade = calc.rem(i * 29 + 3, 7)
    let col = if shade == 0 { rgb("#DCDCDC") } else if shade == 1 { rgb("#C2C2C2") } else if shade == 2 { rgb("#A6A6A6") } else if shade == 3 { rgb("#8C8C8C") } else if shade == 4 { rgb("#CFCFCF") } else if shade == 5 { rgb("#B0B0B0") } else { rgb("#787878") }
    draw.circle(P(px, py), radius: rad * u, fill: col, stroke: none)
  }

  // 显微照片圆角边框（最后绘制，压住内部内容边缘）
  draw.rect(
    P(767, 102), P(1036, 370), radius: 8 * u,
    fill: none, stroke: stroke(paint: c-ink, thickness: 2.2pt),
  )

  // 比例尺白框（右下角）与 "400 nm" 标注
  draw.rect(
    P(947, 348), P(1034, 368), radius: 4 * u,
    fill: white, stroke: stroke(paint: c-ink, thickness: 1.2pt),
  )
  draw.content(P(991, 355), text(size: 7pt, fill: c-ink)[400 nm], anchor: "center")
  // 比例尺线段（位于白框内文字下方，带两端竖线）
  draw.line(P(951, 363), P(1031, 363), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(951, 359), P(951, 366), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(1031, 359), P(1031, 366), stroke: stroke(paint: c-ink, thickness: 1.2pt))
})
