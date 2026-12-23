// =====================================================================
// 图 3.59 —— 1-癸烯加氢/异构化/氢甲酰化网络的组分浓度随时间变化（a–c）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_59.png（1046×480 px）
//
// 版式：三个并排面板 (a) 105 °C, 5 bar；(b) 105 °C, 21 bar；(c) 135 °C, 5 bar；
// 底部为圆角图例框（4 组：Exp 空心标记 / Mod 实线，共 8 个组分）。
// 组分：1-decene(灰○)、2-decene(红△)、3-decene(蓝▽)、4-decene(浅灰◁)、
//       5-decene(黑▷)、decane(橙⬡)、undecanal(绿□)、iso-aldehydes(灰◇)。
// 纵轴为浓度 0.0–1.0 mol L⁻¹；横轴为时间 / min（0–300）。
// 坐标以原图像素为单位（左上原点、y 向下），经 P() 换算至画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1046×480，宽 16 cm
#let W = 16
#let u = W / 1046
#set page(width: W * 1cm, height: 480 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色、线宽与面板框架
// ---------------------------------------------------------------------
#let c-black  = rgb("#1B1B1B") // 5-decene
#let c-red    = rgb("#EE343B") // 2-decene
#let c-blue   = rgb("#0EAEE5") // 3-decene
#let c-green  = rgb("#89C763") // undecanal
#let c-orange = rgb("#FDC442") // decane
#let c-gray   = rgb("#8E8E8E") // 1-decene / iso-aldehydes
#let c-lgray  = rgb("#BEBEBE") // 4-decene
#let c-ink    = rgb("#1B1B1B")

#let lw-axis = stroke(paint: c-ink, thickness: 0.95pt)
#let lw-tick = stroke(paint: c-ink, thickness: 0.8pt)
#let lw-curve = 0.95pt
#let lw-mark = 0.85pt

// 面板框（x0, x1, y0, y1；三面板同一纵向范围）
#let pframes = ((79.5, 319.5), (432.5, 673.0), (786.0, 1026.0))
#let yT = 63.5
#let yB = 302.5

// 数据坐标 (t, c) → 画布坐标
#let D(pi, t, c) = {
  let (x0, x1) = pframes.at(pi)
  P(x0 + t / 300 * (x1 - x0), yB - c * (yB - yT))
}

// Catmull-Rom 样条加密，使曲线平滑
#let smooth-pts(pi, data, sub: 8) = {
  let raw = data.map(v => {
    let (x0, x1) = pframes.at(pi)
    (x0 + v.at(0) / 300 * (x1 - x0), yB - v.at(1) * (yB - yT))
  })
  let pts = ()
  let n = raw.len()
  for i in range(n - 1) {
    let p0 = raw.at(calc.max(i - 1, 0))
    let p1 = raw.at(i)
    let p2 = raw.at(i + 1)
    let p3 = raw.at(calc.min(i + 2, n - 1))
    for k in range(sub) {
      let s = k / sub
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * s
        + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * s * s
        + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * s * s * s)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * s
        + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * s * s
        + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * s * s * s)
      pts.push((x, y))
    }
  }
  pts.push(raw.at(n - 1))
  pts.map(q => P(q.at(0), q.at(1)))
}

// 空心标记（白底遮线 + 同色描边），像素尺寸与位置由 cx, cy 给出
#let marker-px(kind, cx, cy, col, r: 5.2) = {
  let st = stroke(paint: col, thickness: lw-mark)
  if kind == "circle" {
    draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st)
  } else if kind == "square" {
    let h = r * 0.86
    draw.rect(P(cx - h, cy - h), P(cx + h, cy + h), fill: white, stroke: st)
  } else {
    let offs = if kind == "utri" {
      ((0, -r), (r * 0.95, r * 0.8), (-r * 0.95, r * 0.8))
    } else if kind == "dtri" {
      ((0, r), (r * 0.95, -r * 0.8), (-r * 0.95, -r * 0.8))
    } else if kind == "ltri" {
      ((-r, 0), (r * 0.8, r * 0.95), (r * 0.8, -r * 0.95))
    } else if kind == "rtri" {
      ((r, 0), (-r * 0.8, r * 0.95), (-r * 0.8, -r * 0.95))
    } else if kind == "diamond" {
      ((0, -r), (r, 0), (0, r), (-r, 0))
    } else { // hex：尖顶正六边形
      ((0, -r), (r * 0.866, -r * 0.5), (r * 0.866, r * 0.5), (0, r), (-r * 0.866, r * 0.5), (-r * 0.866, -r * 0.5))
    }
    let ps = offs.map(o => P(cx + o.at(0), cy + o.at(1)))
    draw.line(..ps, ps.at(0), fill: white, stroke: st)
  }
}

// 在数据坐标处画标记
#let marker(pi, t, c, kind, col, r: 5.2) = {
  let (x0, x1) = pframes.at(pi)
  marker-px(kind, x0 + t / 300 * (x1 - x0), yB - c * (yB - yT), col, r: r)
}

// ---------------------------------------------------------------------
// 面板框架、刻度、标题
// ---------------------------------------------------------------------
#let panel-base(pi, letter, title) = {
  let (x0, x1) = pframes.at(pi)
  draw.rect(P(x0, yT), P(x1, yB), fill: none, stroke: lw-axis)
  // x 轴刻度：每 50 min 标注；y 轴刻度：每 0.1，标注 0.0–1.0
  for t in range(0, 301, step: 50) {
    let px = x0 + t / 300 * (x1 - x0)
    draw.line(P(px, yB), P(px, yB - 4.5), stroke: lw-tick)
    draw.line(P(px, yT), P(px, yT + 4.5), stroke: lw-tick)
    draw.content(P(px, 322), anchor: "center", text(fill: c-ink, size: 7.6pt, str(t)))
  }
  for k in range(0, 11) {
    let c = k / 10
    let py = yB - c * (yB - yT)
    let major = calc.rem(k, 2) == 0
    draw.line(P(x0, py), P(x0 + if major { 5 } else { 3 }, py), stroke: lw-tick)
    draw.line(P(x1, py), P(x1 - if major { 5 } else { 3 }, py), stroke: lw-tick)
    if major {
      let ylab = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").at(int(k / 2))
      draw.content(P(x0 - 8, py + 1), anchor: "east", text(fill: c-ink, size: 7.6pt, ylab))
    }
  }
  // 带圈斜体字母 + 条件标题（字母圈位于各面板标题左侧）
  let lx = (46, 407, 761).at(pi)
  draw.circle(P(lx, 37), radius: 13.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.content(P(lx, 38), anchor: "center", text(fill: c-ink, size: 11pt, style: "italic", weight: "bold", letter))
  draw.content(P(x0 + 1, 37), anchor: "west", text(fill: c-ink, size: 9.2pt, title))
  // 横轴标题
  draw.content(P((x0 + x1) / 2, 364), anchor: "center", text(fill: c-ink, size: 9.5pt)[Time / min])
}

// =====================================================================
// 数据表（t, c）：各面板按各自采样时刻逐点量取
// =====================================================================
// 面板 (a) 105 °C, 5 bar：采样 10,20,40,60,90,120,180,240,300 min
#let ta = (10, 20, 40, 60, 90, 120, 180, 240, 300)
#let a-data = (
  // 1-decene（灰○）
  ("circle", c-gray, (0, .05), ((10, .045), (20, .040), (40, .033), (60, .028), (90, .024), (120, .020), (180, .017), (240, .014), (300, .010))),
  // 2-decene（红△）
  ("utri", c-red, (0, .24), ((10, .228), (20, .213), (40, .195), (60, .178), (90, .160), (120, .143), (180, .126), (240, .112), (300, .100))),
  // 3-decene（蓝▽）
  ("dtri", c-blue, (0, .21), ((10, .205), (20, .205), (40, .200), (60, .190), (90, .178), (120, .170), (180, .161), (240, .148), (300, .130))),
  // 4-decene（浅灰◁）
  ("ltri", c-lgray, (0, .275), ((10, .272), (20, .270), (40, .266), (60, .262), (90, .256), (120, .250), (180, .240), (240, .228), (300, .216))),
  // 5-decene（黑▷）
  ("rtri", c-black, (0, .130), ((10, .130), (20, .132), (40, .133), (60, .132), (90, .131), (120, .129), (180, .125), (240, .119), (300, .111))),
  // decane（橙⬡）
  ("hex", c-orange, (0, .006), ((10, .008), (20, .010), (40, .012), (60, .014), (90, .016), (120, .018), (180, .020), (240, .022), (300, .026))),
  // undecanal（绿□）
  ("square", c-green, (0, .015), ((10, .025), (20, .045), (40, .073), (60, .098), (90, .122), (120, .157), (180, .228), (240, .266), (300, .312))),
  // iso-aldehydes（灰◇）
  ("diamond", c-gray, (0, .006), ((10, .006), (20, .006), (40, .006), (60, .006), (90, .006), (120, .006), (180, .005), (240, .005), (300, .005))),
)

// 面板 (b) 105 °C, 21 bar：采样 10,40,60,90,120,180,240,300 min
#let b-data = (
  ("circle", c-gray, (0, .010), ((10, .008), (40, .008), (60, .008), (90, .007), (120, .007), (180, .006), (240, .006), (300, .006))),
  ("utri", c-red, (0, .245), ((10, .236), (40, .207), (60, .195), (90, .182), (120, .169), (180, .155), (240, .140), (300, .128))),
  ("dtri", c-blue, (0, .205), ((10, .200), (40, .198), (60, .195), (90, .190), (120, .188), (180, .182), (240, .178), (300, .172))),
  ("ltri", c-lgray, (0, .282), ((10, .280), (40, .276), (60, .270), (90, .266), (120, .262), (180, .256), (240, .244), (300, .224))),
  ("rtri", c-black, (0, .134), ((10, .134), (40, .134), (60, .134), (90, .132), (120, .130), (180, .128), (240, .124), (300, .120))),
  ("hex", c-orange, (0, .052), ((10, .052), (40, .051), (60, .050), (90, .050), (120, .052), (180, .055), (240, .059), (300, .065))),
  ("square", c-green, (0, .040), ((10, .048), (40, .073), (60, .090), (90, .111), (120, .128), (180, .148), (240, .164), (300, .186))),
  ("diamond", c-gray, (0, .004), ((10, .004), (40, .004), (60, .004), (90, .004), (120, .004), (180, .004), (240, .004), (300, .004))),
)

// 面板 (c) 135 °C, 5 bar：采样 10,25,50,75,100,150,200,250,300 min
#let c-data = (
  ("circle", c-gray, (0, .007), ((10, .007), (25, .006), (50, .005), (75, .005), (100, .005), (150, .005), (200, .005), (250, .005), (300, .005))),
  ("utri", c-red, (0, .215), ((10, .210), (25, .200), (50, .180), (75, .160), (100, .142), (150, .112), (200, .095), (250, .082), (300, .070))),
  ("dtri", c-blue, (0, .205), ((10, .203), (25, .198), (50, .175), (75, .160), (100, .145), (150, .128), (200, .113), (250, .100), (300, .088))),
  ("ltri", c-lgray, (0, .256), ((10, .253), (25, .249), (50, .235), (75, .224), (100, .211), (150, .190), (200, .169), (250, .144), (300, .111))),
  ("rtri", c-black, (0, .136), ((10, .135), (25, .134), (50, .132), (75, .130), (100, .128), (150, .118), (200, .105), (250, .092), (300, .080))),
  ("hex", c-orange, (0, .010), ((10, .012), (25, .015), (50, .020), (75, .028), (100, .035), (150, .045), (200, .055), (250, .065), (300, .085))),
  ("square", c-green, (0, .012), ((10, .020), (25, .080), (50, .140), (75, .210), (100, .280), (150, .370), (200, .440), (250, .500), (300, .533))),
  ("diamond", c-gray, (0, .004), ((10, .004), (25, .005), (50, .006), (75, .006), (100, .006), (150, .006), (200, .005), (250, .005), (300, .005))),
)

#let all-data = (a-data, b-data, c-data)

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(1046, 480), fill: white, stroke: none)

  // --- 三个面板 ---
  panel-base(0, "a", "105 °C, 5 bar")
  panel-base(1, "b", "105 °C, 21 bar")
  panel-base(2, "c", "135 °C, 5 bar")

  for pi in range(0, 3) {
    // 曲线（Mod）：首点之前补一个 (0, 初值) 使曲线从纵轴起步
    for (kind, col, start, pts) in all-data.at(pi) {
      let line-data = (start,) + pts
      draw.line(..smooth-pts(pi, line-data), stroke: stroke(paint: col, thickness: lw-curve))
    }
    // 空心标记（Exp）
    for (kind, col, start, pts) in all-data.at(pi) {
      for (t, c) in pts {
        marker(pi, t, c, kind, col)
      }
    }
  }

  // 纵轴标题
  draw.content(P(20, 183), anchor: "center",
    text(fill: c-ink, size: 10pt, rotate(-90deg, reflow: true)[Concentration / mol L#super[-1]]))

  // --- 底部图例（圆角矩形框） ---
  draw.rect(P(73, 373.5), P(1027, 466), radius: 10 * u, fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.1pt))
  // 表头 Exp / Mod（4 列）
  let cols = (86, 316, 554, 773)
  for xh in cols {
    draw.content(P(xh, 407), anchor: "west", text(fill: c-ink, size: 9.2pt, weight: "bold")[Exp])
    draw.content(P(xh + 52, 407), anchor: "west", text(fill: c-ink, size: 9.2pt, weight: "bold")[Mod])
  }
  // 每列两行：标记 + 线 + 名称
  // 列 1：1-decene / 2-decene
  marker-px("circle", 107, 430, c-gray, r: 8.5)
  marker-px("utri", 107, 452, c-red, r: 8.5)
  draw.line(P(143, 430), P(192, 430), stroke: stroke(paint: c-gray, thickness: 1.1pt))
  draw.line(P(143, 452), P(192, 452), stroke: stroke(paint: c-red, thickness: 1.1pt))
  draw.content(P(205, 431), anchor: "west", text(fill: c-ink, size: 9pt)[1-decene])
  draw.content(P(205, 453), anchor: "west", text(fill: c-ink, size: 9pt)[2-decene])
  // 列 2：3-decene / 4-decene
  marker-px("dtri", 337, 430, c-blue, r: 8.5)
  marker-px("ltri", 337, 452, c-lgray, r: 8.5)
  draw.line(P(373, 430), P(422, 430), stroke: stroke(paint: c-blue, thickness: 1.1pt))
  draw.line(P(373, 452), P(422, 452), stroke: stroke(paint: c-lgray, thickness: 1.1pt))
  draw.content(P(435, 431), anchor: "west", text(fill: c-ink, size: 9pt)[3-decene])
  draw.content(P(435, 453), anchor: "west", text(fill: c-ink, size: 9pt)[4-decene])
  // 列 3：5-decene / decane
  marker-px("rtri", 575, 430, c-black, r: 8.5)
  marker-px("hex", 575, 452, c-orange, r: 8.5)
  draw.line(P(611, 430), P(660, 430), stroke: stroke(paint: c-black, thickness: 1.1pt))
  draw.line(P(611, 452), P(660, 452), stroke: stroke(paint: c-orange, thickness: 1.1pt))
  draw.content(P(672, 431), anchor: "west", text(fill: c-ink, size: 9pt)[5-decene])
  draw.content(P(672, 453), anchor: "west", text(fill: c-ink, size: 9pt)[decane])
  // 列 4：undecanal / iso-aldehydes
  marker-px("square", 793, 430, c-green, r: 8.5)
  marker-px("diamond", 793, 452, c-gray, r: 8.5)
  draw.line(P(830, 430), P(879, 430), stroke: stroke(paint: c-green, thickness: 1.1pt))
  draw.line(P(830, 452), P(879, 452), stroke: stroke(paint: c-gray, thickness: 1.1pt))
  draw.content(P(891, 431), anchor: "west", text(fill: c-ink, size: 9pt)[undecanal])
  draw.content(P(891, 453), anchor: "west", text(fill: c-ink, size: 9pt)[iso-aldehydes])
})
