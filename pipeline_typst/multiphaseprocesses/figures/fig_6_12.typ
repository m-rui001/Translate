// =====================================================================
// 图 6.12 —— 基于筛选与候选设计的 CAMD 与过程设计集成框架
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_12.png（1040×573 px）
//
// 左栏（绿色 CAMD）：增强筛查（形态约束/溶解性/混溶性间隙/催化剂隔板/
//   绿色建筑/帕累托排名）→ 候选人（分子结构 + 直方图）→ 候选设计
//   （官能团 + GC 直方图 + o-带溶剂）；左下：G 时刻的腕带（三组摄动曲线）。
// 右栏（蓝色 过程设计）：最佳溶剂（乙基二甲基琥珀酸酯，typed-smiles）、
//   优化（最低 TAC）、模型（流程图 / 伪能叛变 / COSMO-SAC / GC 型号）。
// 化学结构均由 typed-smiles 生成骨架式，其余按原图像素坐标手绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1040×573，宽 20 cm
#let W = 20
#let u = W / 1040
#let H = 573
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn", cjk-latin-spacing: none)

// 原图像素坐标 → 画布坐标
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u

// 颜色
#let c-ink = rgb("#1f1d1e")
#let c-green = rgb("#92d050")
#let c-blue = rgb("#00b0f0")
#let c-yel = rgb("#fdbd29")
#let c-yel-d = rgb("#f5a800")
#let c-cyan = rgb("#00a9e0")
#let c-gray = rgb("#7d8287")
#let c-light = rgb("#c6c8ca")
#let c-lgray = rgb("#a6a9ac")
#let c-red = rgb("#ed1c24")
#let c-egreen = rgb("#92d050")
#let c-hcur = rgb("#2f7fc1")

// ---------------------------------------------------------------------
// 通用构件
// ---------------------------------------------------------------------

// 椭圆
#let oval(cx, cy, rx, ry, fill-c: none, stroke-c: none) = {
  let pts = ()
  for i in range(32) {
    let a = 360deg * i / 32
    pts.push(P(cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill-c, stroke: stroke-c)
}

// 粗黑 V 形箭头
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

// 曲线粗箭头
#let curve-arrow(x0, y0, cx, cy, x1, y1, w: 30, h: 22) = {
  let pts = ()
  for i in range(17) {
    let t = i / 16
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
#let ybox(x0, y0, x1, y1, title, tx0, tx1, ty: none, title-pt: 10pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: L(8), fill: white, stroke: 5pt + c-yel)
  draw.rect(P(x0 + 2.5, y0 + 2.5), P(x1 - 2.5, y1 - 2.5), radius: L(6), fill: white, stroke: none)
  draw.rect(P(x0 + 2.5, y0 + 2.5), P(x1 - 2.5, y0 + 23), fill: c-yel, stroke: none)
  if tx0 != none {
    draw.rect(P(tx0, y0 + 1), P(tx1, y0 + 24), fill: white, stroke: none)
    draw.content(P((tx0 + tx1) / 2, if ty == none { y0 + 17 } else { ty }), anchor: "center", text(size: title-pt, fill: c-ink, title))
  }
}

// 灰色圆角条
#let bar(x0, y0, x1, y1, label: none, fill: c-light, sz: 10pt, tx: none) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: L(8), fill: fill, stroke: none)
  if label != none {
    draw.content(P(if tx == none { (x0 + x1) / 2 } else { tx }, (y0 + y1) / 2), anchor: if tx == none { "center" } else { "west" }, text(size: sz, fill: c-ink, label))
  }
}

// 分子骨架
#let mol(smiles, cx, cy, bond-px, font-pt: 8pt) = {
  draw.scale(bond-px * u, origin: P(cx, cy))
  smiles-cetz(smiles, origin: P(cx, cy), color: false, font-size: font-pt, bond-stroke: 0.9pt)
  draw.set-transform(none)
}

// 直方图（灰框 + 灰网格 + 青色曲线 + 浅蓝填充）
#let hist(x0, y0, x1, y1, peaks: ((0.42, 0.95, 0.10), (0.72, 0.30, 0.07))) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + c-gray)
  // 网格与刻度
  for k in range(1, 6) {
    let yy = y0 + (y1 - y0) * k / 6
    draw.line(P(x0 + 3, yy), P(x1 - 3, yy), stroke: 0.7pt + rgb("#b8bbbe"))
  }
  for k in range(1, 7) {
    let xx = x0 + (x1 - x0) * k / 7
    draw.line(P(xx, y0 + 3), P(xx, y1 - 3), stroke: 0.6pt + c-light)
  }
  for k in range(1, 6) {
    let yy = y0 + (y1 - y0) * k / 6
    let xx = x0 + (x1 - x0) * k / 7
    draw.line(P(x0, yy), P(x0 + 3, yy), stroke: 0.9pt + c-gray)
    draw.line(P(xx, y1), P(xx, y1 - 3), stroke: 0.9pt + c-gray)
  }
  // 曲线
  let w = x1 - x0
  let h = y1 - y0
  let pts = ()
  for i in range(0, 101) {
    let t = i / 100
    let v = 0.02
    for (mx, amp, sig) in peaks {
      let d = (t - mx) / sig
      v += amp * calc.exp(-0.5 * d * d)
    }
    pts.push(P(x0 + 3 + (w - 6) * t, y1 - 2 - (h - 6) * calc.min(v, 0.98)))
  }
  let fpts = (P(x0 + 3, y1 - 2),)
  for p in pts { fpts.push(p) }
  fpts.push(P(x1 - 3, y1 - 2))
  draw.line(..fpts, close: true, fill: rgb("#c9cbcd"), stroke: none)
  draw.line(..pts, stroke: 1.2pt + c-cyan, join: "round")
}

// 微小流程图（模型框内）
#let mini-pfd(x0, y0, x1, y1) = {
  let s = 0.8pt + c-ink
  // 进料
  draw.line(P(x0 + 4, y0 + 12), P(x0 + 22, y0 + 12), stroke: s)
  draw.line(P(x0 + 22, y0 + 12), P(x0 + 18, y0 + 9), stroke: s)
  draw.line(P(x0 + 22, y0 + 12), P(x0 + 18, y0 + 15), stroke: s)
  // 反应器
  draw.rect(P(x0 + 24, y0 + 4), P(x0 + 38, y0 + 22), radius: L(3), fill: white, stroke: s)
  draw.line(P(x0 + 24, y0 + 17), P(x0 + 24, y0 + 26), P(x0 + 38, y0 + 26), P(x0 + 38, y0 + 17), stroke: s)
  draw.line(P(x0 + 31, y0 + 2), P(x0 + 31, y0 + 18), stroke: s)
  // 反应器 → 三单元
  draw.line(P(x0 + 38, y0 + 12), P(x0 + 46, y0 + 12), stroke: s)
  for k in range(4) {
    draw.rect(P(x0 + 46 + k * 12, y0 + 6), P(x0 + 56 + k * 12, y0 + 18), fill: white, stroke: s)
  }
  // 精馏塔
  draw.rect(P(x0 + 62, y0 + 26), P(x0 + 74, y0 + 56), radius: L(3), fill: white, stroke: s)
  for k in range(7) {
    draw.line(P(x0 + 63, y0 + 32 + k * 3.2), P(x0 + 73, y0 + 32 + k * 3.2), stroke: 0.5pt + c-ink)
  }
  // 塔顶回路与塔底产品
  draw.line(P(x0 + 68, y0 + 26), P(x0 + 68, y0 + 22), P(x0 + 96, y0 + 22), P(x0 + 96, y0 + 12), P(x0 + 102, y0 + 12), stroke: s)
  draw.line(P(x0 + 102, y0 + 12), P(x0 + 106, y0 + 9), stroke: s)
  draw.line(P(x0 + 102, y0 + 12), P(x0 + 106, y0 + 15), stroke: s)
  draw.line(P(x0 + 68, y0 + 56), P(x0 + 68, y0 + 60), P(x0 + 84, y0 + 60), stroke: s)
  draw.line(P(x0 + 86, y0 + 60), P(x0 + 81, y0 + 57), stroke: s)
  draw.line(P(x0 + 86, y0 + 60), P(x0 + 81, y0 + 63), stroke: s)
  draw.rect(P(x0 + 4, y0 + 40), P(x0 + 30, y0 + 56), fill: white, stroke: s)
  draw.line(P(x0 + 30, y0 + 48), P(x0 + 62, y0 + 48), stroke: s)
  draw.line(P(x0 + 62, y0 + 48), P(x0 + 57, y0 + 45), stroke: s)
  draw.line(P(x0 + 62, y0 + 48), P(x0 + 57, y0 + 51), stroke: s)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1040, H), fill: white, stroke: none)

  // ===================================================================
  // 一、外框与页签
  // ===================================================================
  draw.rect(P(12, 13), P(730, 559), radius: L(12), fill: none, stroke: 3.2pt + c-green)
  draw.rect(P(12, 13), P(200, 75), radius: L(10), fill: c-green, stroke: none)
  draw.rect(P(12, 55), P(200, 75), fill: c-green, stroke: none)
  draw.content(P(105, 44), anchor: "center", text(size: 17pt, weight: "bold", fill: c-ink)[CAMD])

  draw.rect(P(747, 13), P(1027, 560), radius: L(12), fill: none, stroke: 3.2pt + c-blue)
  draw.rect(P(747, 13), P(935, 75), radius: L(10), fill: c-blue, stroke: none)
  draw.rect(P(747, 55), P(935, 75), fill: c-blue, stroke: none)
  draw.content(P(840, 44), anchor: "center", text(size: 16.5pt, weight: "bold", fill: c-ink)[过程设计])

  // ===================================================================
  // 二、增强筛查 方框
  // ===================================================================
  draw.rect(P(22, 82), P(448, 308), radius: L(10), fill: white, stroke: 5pt + c-yel)
  draw.rect(P(24.5, 84.5), P(445.5, 305.5), radius: L(8), fill: white, stroke: none)
  // 顶部书签状黄色小凸块
  draw.rect(P(205, 82), P(243, 105), radius: L(4), fill: c-yel, stroke: none)
  draw.content(P(38, 99), anchor: "west", text(size: 9pt, weight: "bold", fill: c-ink)[增强筛查])

  // 左侧三组图标
  draw.rect(P(28, 110), P(88, 152), radius: L(7), fill: rgb("#e9eaeb"), stroke: 1.4pt + c-gray)
  // 分子图标（小六边形簇）
  draw.line(P(40, 122), P(48, 118), P(56, 122), P(56, 130), P(48, 134), P(40, 130), close: true, stroke: 0.9pt + c-ink)
  draw.line(P(56, 122), P(63, 118), P(70, 122), P(70, 130), P(63, 134), stroke: 0.9pt + c-ink)
  draw.line(P(48, 134), P(48, 142), P(56, 145), stroke: 0.9pt + c-ink)
  // 小反应瓶（黄）
  draw.rect(P(78, 112), P(96, 134), radius: L(4), fill: white, stroke: 1.3pt + c-ink)
  draw.rect(P(80, 122), P(94, 132), radius: L(2), fill: c-yel, stroke: none)

  // 中排图标（两直方图小图）
  draw.rect(P(28, 155), P(90, 225), radius: L(7), fill: rgb("#e9eaeb"), stroke: 1.4pt + c-gray)
  draw.rect(P(35, 172), P(52, 205), radius: L(2), fill: white, stroke: 1.0pt + c-ink)
  draw.rect(P(37, 186), P(44, 203), fill: c-cyan, stroke: none)
  draw.rect(P(45, 190), P(50, 203), fill: c-yel, stroke: none)
  draw.line(P(62, 205), P(80, 205), P(71, 165), close: true, fill: white, stroke: 1.0pt + c-ink)
  for k in range(5) {
    draw.line(P(64 + k * 3.2, 205 - k * 7.6), P(78 - k * 2.4, 205 - k * 7.6 + 1), stroke: 0.6pt + c-ink)
  }
  // 下排图标（蓝色下降曲线图）
  draw.rect(P(28, 235), P(88, 295), radius: L(7), fill: rgb("#e9eaeb"), stroke: 1.4pt + c-gray)
  draw.rect(P(36, 242), P(80, 288), fill: white, stroke: 1.0pt + c-ink)
  let cv = ((38, 246), (46, 246), (49, 252), (53, 262), (58, 270), (64, 276), (72, 280), (78, 282))
  let cvp = ()
  for (x, y) in cv { cvp.push(P(x, y)) }
  draw.line(..cvp, stroke: 1.4pt + rgb("#2f7fc1"))

  // 六条灰色功能条（左右交错）与 </> 箭头
  bar(112, 142, 310, 170, label: [形态约束], sz: 12pt, tx: 140)
  bar(160, 170, 348, 198, label: [溶解性:], sz: 12pt, tx: 170)
  bar(160, 198, 348, 226, label: [混溶性间隙], sz: 12pt, tx: 170)
  bar(108, 226, 310, 252, label: [催化剂隔板], sz: 10.5pt, tx: 140)
  bar(108, 252, 310, 277, label: [绿色建筑], sz: 10.5pt, tx: 140)
  bar(112, 277, 312, 303, label: [帕累托排名], sz: 12pt, tx: 140)
  for (yy, dir) in ((156, -1), (184, 1), (212, 1), (239, -1), (264, -1), (290, -1)) {
    let x = if dir == -1 { 96 } else { 360 }
    draw.line(P(x + dir * 8, yy - 10), P(x, yy), P(x + dir * 8, yy + 10), stroke: 2.6pt + c-ink)
  }

  // 右侧上：树/热图小图标
  draw.line(P(350, 150), P(366, 150), P(366, 120), P(384, 120), stroke: 1.0pt + c-ink)
  draw.line(P(366, 150), P(384, 150), stroke: 1.0pt + c-ink)
  draw.line(P(366, 150), P(355, 196), stroke: 1.0pt + c-ink)
  draw.line(P(366, 150), P(384, 196), stroke: 1.0pt + c-ink)
  draw.content(P(348, 151), anchor: "east", text(size: 7pt, fill: c-ink)[T])
  draw.content(P(348, 197), anchor: "east", text(size: 7pt, fill: c-ink)[X])
  // 小方框散点图
  draw.rect(P(356, 138), P(380, 162), fill: white, stroke: 0.9pt + c-ink)
  let cols = (rgb("#ed1c24"), rgb("#fdbd29"), rgb("#00a9e0"), rgb("#92d050"))
  for i in range(4) {
    draw.circle(P(361 + i * 5, 146 + calc.rem(i, 2) * 7), radius: L(1.4), fill: cols.at(i), stroke: none)
  }
  // 右侧三角相图（带橙色穹区）
  draw.line(P(370, 163), P(356, 199), P(390, 199), close: true, fill: white, stroke: 1.0pt + c-ink)
  let dome = ()
  for i in range(12) {
    let t = i / 11
    let x = 363 + 20 * t
    let yy = 199 - 11 * (1 - ((x - 373) / 10) * ((x - 373) / 10))
    dome.push(P(x, yy))
  }
  draw.line(..dome, close: true, fill: c-yel, stroke: 0.8pt + c-ink)

  // 右侧下：灰框图标群（人、鱼、植物、危险菱形）
  draw.rect(P(348, 208), P(418, 292), radius: L(7), fill: rgb("#e9eaeb"), stroke: 1.4pt + c-gray)
  for cx in (360, 374, 388) {
    draw.circle(P(cx, 218), radius: L(4.5), fill: white, stroke: 1.0pt + c-gray)
    draw.rect(P(cx - 6, 223), P(cx + 6, 233), radius: L(3), fill: white, stroke: 1.0pt + c-gray)
  }
  // 鱼
  draw.line(P(356, 262), P(370, 258), P(382, 262), P(370, 266), close: true, fill: white, stroke: 1.0pt + c-gray)
  draw.line(P(382, 262), P(388, 256), P(388, 268), close: true, fill: white, stroke: 1.0pt + c-gray)
  // 植物
  draw.line(P(395, 268), P(395, 246), stroke: 1.0pt + c-gray)
  draw.line(P(395, 252), P(386, 256), stroke: 1.0pt + c-gray)
  draw.line(P(395, 256), P(404, 260), stroke: 1.0pt + c-gray)
  draw.line(P(386, 250), P(378, 254), P(386, 262), close: true, fill: white, stroke: 0.9pt + c-gray)
  draw.line(P(404, 254), P(412, 260), P(402, 264), close: true, fill: white, stroke: 0.9pt + c-gray)
  // 绿色地球
  draw.circle(P(382, 256), radius: L(9), fill: rgb("#6cb33f"), stroke: none)
  draw.line(P(377, 252), P(384, 250), P(388, 256), P(381, 259), P(377, 258), close: true, fill: white, stroke: none)
  draw.line(P(384, 259), P(388, 262), P(383, 263), close: true, fill: white, stroke: none)
  // 三个红菱形
  for (dx, dy) in ((398, 240), (410, 252), (398, 264)) {
    let pts = (P(dx, dy - 10), P(dx + 10, dy), P(dx, dy + 10), P(dx - 10, dy))
    draw.line(..pts, close: true, stroke: 2.0pt + c-red, fill: white)
  }
  draw.circle(P(398, 238), radius: L(3), fill: white, stroke: 0.8pt + c-ink)
  draw.circle(P(410, 252), radius: L(2.2), fill: c-ink, stroke: none)
  draw.line(P(394, 266), P(394, 259), stroke: 0.8pt + c-ink)

  // 数据库圆柱（增强筛查右上）
  let cyl-cx = 398.0
  let cyl-y0 = 105.0
  let cyl-y1 = 178.0
  let cyl-rx = 16.0
  let cyl-ry = 5.5
  draw.rect(P(cyl-cx - cyl-rx, cyl-y0), P(cyl-cx + cyl-rx, cyl-y1 - cyl-ry), fill: c-gray, stroke: none)
  oval(cyl-cx, cyl-y1 - cyl-ry, cyl-rx, cyl-ry, fill-c: c-gray)
  oval(cyl-cx, cyl-y0, cyl-rx, cyl-ry, fill-c: rgb("#5a5d61"))
  for k in range(1, 4) {
    let yy = cyl-y0 + (cyl-y1 - cyl-y0) * k / 4
    let pts = ()
    for i in range(17) {
      let a = 180deg + 180deg * i / 16
      pts.push(P(cyl-cx + cyl-rx * calc.cos(a), yy - cyl-ry * calc.sin(a)))
    }
    draw.line(..pts, stroke: 1.8pt + white)
  }
  // 顶部弧形粗箭头（数据库 → 筛查）
  curve-arrow(384, 100, 322, 78, 268, 112, w: 26, h: 22)

  // ===================================================================
  // 三、候选人 方框
  // ===================================================================
  ybox(490, 130, 699, 299, [候选人], 535, 608, title-pt: 10pt)
  // 三个候选分子骨架（按原图手绘）
  let afont(body) = text(size: 7.5pt, fill: c-ink, body)
  let sl(x0, y0, x1, y1, w: 1.0pt) = draw.line(P(x0, y0), P(x1, y1), stroke: w + c-ink)
  // 1. 碳酸亚乙烯酯：五元环，左侧 C=C，右侧 C=O
  draw.content(P(516, 164), anchor: "center", afont[O])
  draw.content(P(516, 187), anchor: "center", afont[O])
  draw.content(P(546, 175), anchor: "center", afont[O])
  sl(505, 170, 505, 181)
  sl(510, 170, 510, 181)
  sl(505, 168, 511, 165)
  sl(511, 187, 505, 183)
  sl(521, 166, 530, 174)
  sl(521, 185, 530, 176)
  sl(531, 172, 542, 172)
  sl(531, 178, 542, 178)
  // 2. 甲基 N,N-二甲基氨基甲酸酯
  draw.content(P(508, 194), anchor: "center", afont[O])
  draw.content(P(534, 195), anchor: "center", afont[N])
  sl(497, 199, 502, 196)
  sl(512, 197, 517, 197)
  sl(520, 203, 520, 217)
  sl(525, 203, 525, 217)
  sl(528, 199, 531, 198)
  sl(533, 188, 533, 184)
  sl(538, 198, 544, 202)
  // 3. 二乙基亚砜
  draw.content(P(520, 232), anchor: "center", afont[S])
  draw.content(P(520, 254), anchor: "center", afont[O])
  sl(497, 236, 507, 229)
  sl(507, 229, 515, 231)
  sl(525, 231, 533, 229)
  sl(533, 229, 543, 236)
  sl(517, 240, 517, 249)
  sl(523, 240, 523, 249)
  draw.content(P(520, 270), anchor: "center", text(size: 8pt, fill: c-ink)[···])
  draw.content(P(614, 178), anchor: "center", text(size: 9pt, fill: c-ink)[17个O型材])
  hist(565, 190, 685, 272, peaks: ((0.38, 0.92, 0.09), (0.72, 0.30, 0.07)))

  // ===================================================================
  // 四、候选设计 方框
  // ===================================================================
  ybox(456, 316, 697, 544, [候选设计], 480, 565, title-pt: 10pt)
  // 四个绿色官能团椭圆
  for (cx, cy, rx, ry, lab) in ((486, 370, 19, 12, [CH#sub[3]]), (531, 363, 17, 12, [CH#sub[2]]), (483, 398, 25, 12, [HC=O]), (532, 406, 17, 12, [OH])) {
    oval(cx, cy, rx, ry, fill-c: c-egreen)
    draw.content(P(cx, cy), anchor: "center", text(size: 7.2pt, fill: c-ink, lab))
  }
  draw.circle(P(492, 382), radius: L(1.8), fill: c-red, stroke: none)
  draw.circle(P(537, 375), radius: L(1.8), fill: c-red, stroke: none)
  draw.circle(P(491, 410), radius: L(1.8), fill: c-red, stroke: none)
  draw.circle(P(538, 418), radius: L(1.8), fill: c-red, stroke: none)
  // 小箭头：CH3 → HC=O
  draw.line(P(495, 384), P(488, 390), stroke: 1.4pt + c-ink)
  draw.line(P(488, 390), P(495, 389), stroke: 1.4pt + c-ink)
  draw.line(P(488, 390), P(490, 384), stroke: 1.4pt + c-ink)
  // CH2 −> 直方图
  draw.line(P(550, 392), P(572, 392), stroke: 2.0pt + c-ink)
  draw.line(P(574, 392), P(566, 387), stroke: 2.0pt + c-ink)
  draw.line(P(574, 392), P(566, 397), stroke: 2.0pt + c-ink)
  // 直方图
  hist(573, 350, 685, 440, peaks: ((0.46, 0.95, 0.07), (0.72, 0.30, 0.06)))
  // 两条灰条
  bar(474, 448, 686, 474, label: [用于o-轮廓的GC], fill: c-light, sz: 9pt)
  // 向下粗箭头
  big-arrow(585, 478, 585, 504, w: 22, h: 14)
  bar(476, 506, 690, 532, label: [o-带中的溶剂], fill: c-light, sz: 9pt)

  // ===================================================================
  // 五、G 时刻的腕带（三段摄动曲线）
  // ===================================================================
  ybox(20, 316, 367, 545, [G 时刻的腕带], none, none, title-pt: 12pt)
  draw.content(P(100, 343), anchor: "west", text(size: 10.5pt, fill: c-ink)[G 时刻的腕带])
  // 三个子图（浅灰底 + 框）
  let strip(y0, y1) = {
    draw.rect(P(62, y0), P(318, y1), fill: rgb("#e9eaeb"), stroke: 1.2pt + c-gray)
  }
  strip(352, 404)
  strip(409, 463)
  strip(469, 522)
  // 横向虚线（网格）
  for (ys, n) in (((352, 404), 3), ((409, 463), 4), ((469, 522), 5)) {
    for k in range(n) {
      let yy = ys.at(0) + (ys.at(1) - ys.at(0)) * (k + 0.5) / n
      draw.line(P(64, yy), P(316, yy), stroke: (paint: c-lgray, thickness: 0.7pt, dash: "dashed"))
    }
  }
  // 第 1 段：红色三条线（M_ac）
  for (yy, off) in ((362, 0), (372, 1), (384, 2)) {
    draw.line(P(66, yy), P(316, yy), stroke: 1.2pt + rgb("#ed1c24"))
    for k in range(12) {
      let x = 74 + k * 21
      let dy = if calc.rem(k + off, 3) == 0 { 4 } else { -1 }
      draw.circle(P(x, yy + dy), radius: L(2.0), fill: rgb("#ed1c24"), stroke: none)
    }
  }
  // 第 2 段：黄/绿/青三条线（M2 / M1）
  for (yy, col, nm) in ((418, rgb("#fdbd29"), "M#sub[2]"), (438, rgb("#8fd14f"), "M#sub[1]"), (452, rgb("#00a9e0"), "")) {
    draw.line(P(66, yy), P(316, yy), stroke: 1.2pt + col)
    for k in range(12) {
      let x = 76 + k * 21
      let dy = if calc.rem(k, 4) == 1 { 3 } else { -1 }
      draw.circle(P(x, yy + dy), radius: L(2.0), fill: col, stroke: none)
    }
  }
  // 第 3 段：蓝/青三条线（M3）
  for (yy, col) in ((480, rgb("#2f7fc1")), (492, rgb("#29a9e2")), (505, rgb("#2f7fc1"))) {
    draw.line(P(66, yy), P(316, yy), stroke: 1.2pt + col)
    for k in range(12) {
      let x = 76 + k * 21
      let dy = if calc.rem(k, 3) == 2 { 3 } else { -1 }
      draw.circle(P(x, yy + dy), radius: L(2.0), fill: col, stroke: none)
    }
  }
  // 左侧刻度值
  draw.content(P(54, 360), anchor: "east", text(size: 7pt, fill: c-ink)[0.1])
  draw.content(P(54, 373), anchor: "east", text(size: 7pt, fill: c-ink)[0])
  draw.content(P(54, 391), anchor: "east", text(size: 7pt, fill: c-ink)[-0.1])
  draw.content(P(58, 420), anchor: "east", text(size: 7pt, fill: c-ink)[1E-2])
  draw.content(P(54, 438), anchor: "east", text(size: 7pt, fill: c-ink)[0])
  draw.content(P(58, 460), anchor: "east", text(size: 7pt, fill: c-ink)[-1E-2])
  for (lab, yy) in (("8E-3", 474), ("6E-3", 484), ("4E-3", 495), ("2E-3", 507), ("0", 520)) {
    draw.content(P(58, yy), anchor: "east", text(size: 6.6pt, fill: c-ink, lab))
  }
  // 右侧图例标签
  draw.content(P(324, 378), anchor: "west", text(size: 8.5pt, fill: c-red)[M#sub[ac]])
  draw.content(P(324, 424), anchor: "west", text(size: 8.5pt, fill: c-yel-d)[M#sub[2]])
  draw.content(P(324, 446), anchor: "west", text(size: 8.5pt, fill: rgb("#6cb33f"))[M#sub[1]])
  draw.content(P(324, 500), anchor: "west", text(size: 8.5pt, fill: rgb("#2f7fc1"))[M#sub[3]])
  // 两组弯曲双向箭头（左边缘）
  draw.line(P(95, 400), P(84, 412), P(88, 428), stroke: 1.8pt + c-ink)
  draw.line(P(84, 412), P(90, 409), stroke: 1.8pt + c-ink)
  draw.line(P(84, 412), P(80, 416), stroke: 1.8pt + c-ink)
  draw.line(P(88, 432), P(80, 444), P(86, 460), stroke: 1.8pt + c-ink)
  draw.line(P(80, 444), P(86, 442), stroke: 1.8pt + c-ink)
  draw.line(P(80, 444), P(75, 447), stroke: 1.8pt + c-ink)
  // 底部推荐黄条
  draw.rect(P(22, 524), P(300, 543), fill: c-yel, stroke: none)
  draw.content(P(155, 533), anchor: "center", text(size: 10.5pt, fill: c-ink)[来自筛选的候选人])

  // ===================================================================
  // 六、模块间粗箭头
  // ===================================================================
  big-arrow(448, 200, 486, 200, w: 26, h: 20)
  big-arrow(444, 298, 372, 332, w: 26, h: 20)
  big-arrow(458, 452, 372, 438, w: 26, h: 20)
  big-arrow(372, 462, 450, 462, w: 26, h: 20)

  // ===================================================================
  // 七、右栏：最佳溶剂 / 优化 / 模型
  // ===================================================================
  // 最佳溶剂
  // 最佳溶剂：白底 + 黄色粗边 + 浅黄标题带（原图无亮黄横带）
  draw.rect(P(787, 94), P(981, 221), radius: L(8), fill: white, stroke: 5pt + c-yel)
  draw.rect(P(789.5, 96.5), P(978.5, 218.5), radius: L(6), fill: white, stroke: none)
  draw.rect(P(789.5, 96.5), P(978.5, 122), radius: L(6), fill: rgb("#fee9b7"), stroke: none)
  draw.rect(P(789.5, 115), P(978.5, 122), fill: rgb("#fee9b7"), stroke: none)
  draw.content(P(841, 111), anchor: "center", text(size: 9pt, fill: c-ink)[最佳溶剂])
  // 乙基二甲基琥珀酸酯（按原图手绘：左酯 C=O 向下，右酯 C=O 向上）
  draw.content(P(846, 151), anchor: "center", afont[O])
  draw.content(P(871, 189), anchor: "center", afont[O])
  draw.content(P(928, 132), anchor: "center", afont[O])
  draw.content(P(955, 165), anchor: "center", afont[O])
  sl(805, 152, 825, 163, w: 1.2pt)
  sl(825, 163, 840, 155, w: 1.2pt)
  sl(852, 154, 866, 161, w: 1.2pt)
  sl(867, 165, 867, 180, w: 1.2pt)
  sl(872, 165, 872, 180, w: 1.2pt)
  sl(875, 161, 890, 152, w: 1.2pt)
  sl(892, 148, 892, 129, w: 1.2pt)
  sl(895, 155, 910, 167, w: 1.2pt)
  sl(914, 167, 928, 159, w: 1.2pt)
  sl(925, 155, 925, 137, w: 1.2pt)
  sl(930, 155, 930, 137, w: 1.2pt)
  sl(933, 161, 947, 164, w: 1.2pt)
  sl(960, 163, 971, 157, w: 1.2pt)
  draw.content(P(882, 204), anchor: "center", text(size: 10pt, fill: c-ink)[乙基二甲基琥珀酸酯])

  // 优化（实心黄框）
  draw.rect(P(808, 266), P(960, 338), radius: L(9), fill: c-yel, stroke: 1.4pt + c-yel-d)
  draw.content(P(884, 291), anchor: "center", text(size: 12.5pt, weight: "bold", fill: c-ink)[优化,])
  draw.content(P(884, 317), anchor: "center", text(size: 12.5pt, weight: "bold", fill: c-ink)[最低 TAC])

  // 模型
  ybox(759, 382, 1008, 549, [模型], 840, 893, title-pt: 10pt)
  for (yy, txt) in ((432, "流程图"), (460, "偽能叛變"), (488, "COSMO-SAC"), (516, "GC 型号"), (532, "...")) {
    draw.content(P(770, yy), anchor: "west", text(size: 8.5pt, fill: c-ink, txt))
  }
  mini-pfd(878, 408, 1000, 492)
  draw.content(P(928, 499), anchor: "center", text(size: 6.5pt, style: "italic", fill: c-ink)[TAC#sub[col] = f(x)])
  // 列向量公式（手工排布，避免矩阵括号过大挤出面板）
  draw.content(P(930, 512), anchor: "center", text(size: 5.5pt, fill: c-ink, $x^I$))
  draw.content(P(930, 523), anchor: "center", text(size: 5.5pt, fill: c-ink, $x^(II)$))
  draw.content(P(930, 534), anchor: "center", text(size: 5.5pt, fill: c-ink, $log_10 (P_12)$))
  draw.line(P(913, 506), P(908, 516), P(908, 530), P(913, 540), stroke: 0.7pt + c-ink)
  draw.line(P(951, 506), P(956, 516), P(956, 530), P(951, 540), stroke: 0.7pt + c-ink)
  draw.content(P(963, 523), anchor: "west", text(size: 5.5pt, fill: c-ink, $= f(t_1, t_2)$))

  // 竖直粗箭头：模型 → 优化 → 最佳溶剂
  big-arrow(880, 380, 880, 342, w: 28, h: 20)
  big-arrow(880, 264, 880, 228, w: 28, h: 20)
  // 候选设计 → 优化
  big-arrow(700, 405, 805, 405, w: 28, h: 20)
})
