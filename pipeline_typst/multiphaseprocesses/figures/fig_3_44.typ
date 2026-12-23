// =====================================================================
// 图 3.44 —— 1-癸烯加氢/异构化/氢甲酰化反应网络组分浓度–时间曲线（a–c）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_44.png（1061×396 px）
//
// 三个并排面板：
//  (a) 105 °C, 5 bar：1-decene 迅速耗尽，2-decene 平台 ~0.22，undecanal 升到 ~0.67；
//  (b) 105 °C, 21 bar：2-decene 先升后缓降（峰值 ~0.52），(4+5)-decene 平台 ~0.27；
//  (c) 135 °C, 5 bar：2-decene 单调下降，decane 从 0 升到 ~0.49。
// 图例置于各面板内部右上角（圆角框），曲线均为虚线（Mod），
// 空心标记（Exp）为：○ 1-decene、△ 2-decene、▽ 3-decene、
// □ undecanal、◇ iso-aldehydes、⬡ decane、◁ (4+5)-decene。
// 坐标以原图像素为单位（左上原点、y 向下），经 P() 换算至画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1061×396，宽 16 cm
#let W = 16
#let u = W / 1061
#set page(width: W * 1cm, height: 396 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色与线宽
// ---------------------------------------------------------------------
#let c-black  = rgb("#1B1B1B")
#let c-red    = rgb("#EE343B") // 2-decene
#let c-blue   = rgb("#0EAEE5") // 3-decene
#let c-green  = rgb("#89C763") // undecanal
#let c-orange = rgb("#FDC442") // decane
#let c-gray   = rgb("#8E8E8E") // 1-decene / iso-aldehydes
#let c-lgray  = rgb("#BEBEBE") // (4+5)-decene
#let c-ink    = rgb("#1B1B1B")

#let lw-axis = stroke(paint: c-ink, thickness: 0.95pt)
#let lw-tick = stroke(paint: c-ink, thickness: 0.8pt)
#let lw-curve = 1.0pt
#let lw-mark = 0.9pt
#let dash-pat = (array: (3.2pt, 2.2pt), phase: 0pt)

// 三个面板的绘图区（x0, x1；纵向统一 yT..yB）
#let pframes = ((76.0, 327.0), (431.0, 682.0), (786.0, 1037.0))
#let yT = 77.0
#let yB = 328.0
#let xmax = 91.0 // 横轴时间范围 0–~90 min

// 数据坐标 (t, c) → 画布像素坐标
#let data-px(pi, t, c) = {
  let (x0, x1) = pframes.at(pi)
  (x0 + t / xmax * (x1 - x0), yB - c * (yB - yT))
}

// 空心标记（白底 + 同色描边）
#let marker-px(kind, cx, cy, col, r: 4.6) = {
  let st = stroke(paint: col, thickness: lw-mark)
  if kind == "circle" {
    draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st)
  } else if kind == "square" {
    let h = r * 0.86
    draw.rect(P(cx - h, cy - h), P(cx + h, cy + h), fill: white, stroke: st)
  } else {
    let offs = if kind == "utri" {
      ((0, -r), (r * 0.95, r * 0.82), (-r * 0.95, r * 0.82))
    } else if kind == "dtri" {
      ((0, r), (r * 0.95, -r * 0.82), (-r * 0.95, -r * 0.82))
    } else if kind == "ltri" {
      ((-r, 0), (r * 0.82, r * 0.95), (r * 0.82, -r * 0.95))
    } else if kind == "hex" {
      ((0, -r), (r * 0.866, -r * 0.5), (r * 0.866, r * 0.5), (0, r), (-r * 0.866, r * 0.5), (-r * 0.866, -r * 0.5))
    } else { // diamond
      ((0, -r), (r, 0), (0, r), (-r, 0))
    }
    let ps = offs.map(o => P(cx + o.at(0), cy + o.at(1)))
    draw.line(..ps, ps.at(0), fill: white, stroke: st)
  }
}

// 在数据坐标处画标记
#let marker(pi, t, c, kind, col, r: 4.6) = {
  let q = data-px(pi, t, c)
  marker-px(kind, q.at(0), q.at(1), col, r: r)
}

// 面板框架、刻度、带圈面板字母、横轴标题
#let panel-base(pi, letter, lx) = {
  let (x0, x1) = pframes.at(pi)
  draw.rect(P(x0, yT), P(x1, yB), fill: none, stroke: lw-axis)
  // 横轴刻度：每 10 min 小刻度、20 min 主刻度并标注时间
  for t in range(0, 91, step: 10) {
    let px = x0 + t / xmax * (x1 - x0)
    let major = calc.rem(t, 20) == 0
    let tl = if major { 5.2 } else { 3.2 }
    draw.line(P(px, yB), P(px, yB - tl), stroke: lw-tick)
    draw.line(P(px, yT), P(px, yT + tl), stroke: lw-tick)
    if major {
      draw.content(P(px, 346), anchor: "center", text(fill: c-ink, size: 7pt, str(t)))
    }
  }
  // 纵轴刻度：每 0.1 小刻度，0.2 主刻度并标注
  for k in range(0, 11) {
    let c = k / 10
    let py = yB - c * (yB - yT)
    let major = calc.rem(k, 2) == 0
    let tl = if major { 5.2 } else { 3.2 }
    draw.line(P(x0, py), P(x0 + tl, py), stroke: lw-tick)
    draw.line(P(x1, py), P(x1 - tl, py), stroke: lw-tick)
    if major {
      draw.content(P(x0 - 8, py + 1), anchor: "east", text(fill: c-ink, size: 7pt, ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").at(int(k / 2))))
    }
  }
  // 带圈粗斜体面板字母（衬线，圆心与原图一致：y≈30、半径 18 px）
  draw.circle(P(lx, 30), radius: 18 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.content(P(lx, 31), anchor: "center",
    text(font: "Times New Roman", fill: c-ink, size: 11pt, style: "italic", weight: "bold", letter))
  // 横轴标题
  draw.content(P((x0 + x1) / 2, 366), anchor: "center", text(fill: c-ink, size: 9.5pt)[Time / min])
}

// 图例项：标记 + 虚线 + 文字
#let leg-item(kind, col, xmark, xline0, xline1, xtxt, y, name, dashed: true) = {
  marker-px(kind, xmark, y, col, r: 4.6)
  draw.line(P(xline0, y), P(xline1, y),
    stroke: stroke(paint: col, thickness: 1.1pt, dash: dash-pat))
  draw.content(P(xtxt, y + 1), anchor: "west", text(fill: c-ink, size: 7pt, name))
}

// 图例框（圆角）
#let leg-box(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 7 * u, fill: white,
    stroke: stroke(paint: c-ink, thickness: 0.95pt))
}

// =====================================================================
// 数据
// =====================================================================
// 公共时间网格（0–90 min，前期加密）
#let tt = (0, 2, 4, 6, 8, 10, 12, 15, 20, 30, 40, 60, 90)

// 面板 (a)
#let a-data = (
  ("circle", c-gray,   "1-decene",       (0.87, 0.61, 0.46, 0.38, 0.32, 0.27, 0.21, 0.16, 0.10, 0.04, 0.020, 0.010, 0.005)),
  ("utri",   c-red,    "2-decene",       (0.00, 0.04, 0.09, 0.13, 0.15, 0.17, 0.19, 0.205, 0.215, 0.22, 0.22, 0.215, 0.205)),
  ("dtri",   c-blue,   "3-decene",       (0.020, 0.018, 0.016, 0.014, 0.012, 0.010, 0.009, 0.008, 0.006, 0.004, 0.003, 0.002, 0.002)),
  ("square", c-green,  "undecanal",      (0.00, 0.03, 0.10, 0.18, 0.28, 0.38, 0.44, 0.48, 0.52, 0.58, 0.61, 0.67, 0.67)),
  ("diamond", c-gray,  "iso-aldehydes",  (0.00, 0.002, 0.004, 0.006, 0.008, 0.010, 0.010, 0.010, 0.008, 0.005, 0.004, 0.003, 0.003)),
  ("hex",    c-orange, "decane",         (0.000, 0.008, 0.018, 0.028, 0.035, 0.035, 0.030, 0.025, 0.018, 0.012, 0.010, 0.008, 0.008)),
)

// 面板 (b)
#let b-data = (
  ("circle", c-gray, "1-decene",        (0.87, 0.61, 0.46, 0.38, 0.32, 0.27, 0.21, 0.16, 0.10, 0.04, 0.020, 0.010, 0.005)),
  ("utri",   c-red,  "2-decene",        (0.42, 0.46, 0.485, 0.50, 0.508, 0.512, 0.515, 0.518, 0.518, 0.512, 0.50, 0.47, 0.44)),
  ("dtri",   c-blue, "3-decene",        (0.170, 0.155, 0.148, 0.147, 0.150, 0.155, 0.160, 0.170, 0.180, 0.190, 0.197, 0.207, 0.215)),
  ("ltri",   c-lgray, "(4+5)-decene",   (0.280, 0.262, 0.250, 0.242, 0.238, 0.236, 0.236, 0.240, 0.248, 0.260, 0.266, 0.275, 0.290)),
)

// 面板 (c)
#let c-data = (
  ("circle", c-gray,   "1-decene",      (0.630, 0.450, 0.320, 0.250, 0.200, 0.160, 0.130, 0.100, 0.070, 0.040, 0.025, 0.012, 0.010)),
  ("utri",   c-red,    "2-decene",      (0.420, 0.360, 0.300, 0.260, 0.230, 0.210, 0.190, 0.170, 0.140, 0.105, 0.090, 0.075, 0.060)),
  ("dtri",   c-blue,   "3-decene",      (0.170, 0.152, 0.145, 0.144, 0.144, 0.145, 0.143, 0.140, 0.132, 0.120, 0.112, 0.101, 0.095)),
  ("ltri",   c-lgray,  "(4+5)-decene",  (0.290, 0.250, 0.238, 0.232, 0.228, 0.226, 0.224, 0.220, 0.218, 0.214, 0.211, 0.210, 0.210)),
  ("hex",    c-orange, "decane",        (0.020, 0.100, 0.160, 0.200, 0.240, 0.270, 0.290, 0.310, 0.330, 0.360, 0.370, 0.440, 0.490)),
)

#let all-data = (a-data, b-data, c-data)

// 绘制一个面板的曲线与标记
#let draw-panel(pi) = {
  let (x0, x1) = pframes.at(pi)
  for (kind, col, _nm, ys) in all-data.at(pi) {
    // 虚线曲线
    let cpts = tt.enumerate().map(((i, t)) => {
      let (px, py) = data-px(pi, t, ys.at(i))
      P(px, py)
    })
    draw.line(..cpts, stroke: stroke(paint: col, thickness: lw-curve, dash: dash-pat))
    // 空心标记
    for (i, t) in tt.enumerate() {
      marker(pi, t, ys.at(i), kind, col)
    }
  }
}

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(1061, 396), fill: white, stroke: none)

  // --- 三个面板 ---
  panel-base(0, "a", 31)
  panel-base(1, "b", 383)
  panel-base(2, "c", 743)
  draw-panel(0)
  draw-panel(1)
  draw-panel(2)

  // --- 面板 (a) 图例（右上角，圆角框，两列三行；行距/列位按原图量取） ---
  leg-box(82, 58, 352, 126)
  let ya = (72, 91, 110)
  leg-item("circle", c-gray, 101, 91, 121, 132, ya.at(0), [1-decene])
  leg-item("utri", c-red, 101, 91, 121, 132, ya.at(1), [2-decene])
  leg-item("dtri", c-blue, 101, 91, 121, 132, ya.at(2), [3-decene])
  leg-item("square", c-green, 218, 206, 232, 243, ya.at(0), [undecanal])
  leg-item("diamond", c-gray, 218, 206, 232, 243, ya.at(1), [iso-aldehydes])
  leg-item("hex", c-orange, 218, 206, 232, 243, ya.at(2), [decane])

  // --- 面板 (b) 图例（右上角单列四行：1-decene … (4+5)-decene） ---
  leg-box(546, 58, 702, 143)
  let yb = (72, 91, 110, 129)
  leg-item("circle", c-gray, 570, 559, 586, 596, yb.at(0), [1-decene])
  leg-item("utri", c-red, 570, 559, 586, 596, yb.at(1), [2-decene])
  leg-item("dtri", c-blue, 570, 559, 586, 596, yb.at(2), [3-decene])
  leg-item("ltri", c-lgray, 570, 559, 586, 596, yb.at(3), [(4+5)-decene])

  // --- 面板 (c) 图例（右上角，两列：左 4 行、右 1 行 decane） ---
  leg-box(822, 58, 1048, 143)
  let yc = (72, 91, 110, 129)
  leg-item("circle", c-gray, 843, 832, 860, 868, yc.at(0), [1-decene])
  leg-item("utri", c-red, 843, 832, 860, 868, yc.at(1), [2-decene])
  leg-item("dtri", c-blue, 843, 832, 860, 868, yc.at(2), [3-decene])
  leg-item("ltri", c-lgray, 843, 832, 860, 868, yc.at(3), [(4+5)-decene])
  leg-item("hex", c-orange, 957, 946, 972, 977, yc.at(0), [decane])
})
