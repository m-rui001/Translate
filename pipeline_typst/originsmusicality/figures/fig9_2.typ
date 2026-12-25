// 图 9-2　音乐、语言与非发声刺激的脑成像与参数估计（CeTZ 重绘）
// A：两侧大脑皮层表面渲染示意图（灰度矢量示意近似，含激活区高亮与色标 3.1–7.8）；
// B：music / speech / nonvocal 三条件参数估计柱状图（含误差棒）。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 12cm, height: 343 / 481 * 12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let W = 481
#let H = 343
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 灰度辅助：按 0–255 取值转换为 Typst 的 luma 0–100%
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

// 归一化脑轮廓（相对脑中心，x 向右、y 向下；半宽/半高由调用处缩放）
#let outline = (
  (-0.55, -0.75), (-0.15, -0.94), (0.22, -0.92), (0.60, -0.74), (0.88, -0.44),
  (1.00, -0.08), (0.94, 0.24), (0.78, 0.54), (0.50, 0.68), (0.24, 0.62),
  (0.16, 0.84), (0.05, 1.02), (-0.08, 0.98), (-0.16, 0.72), (-0.44, 0.64),
  (-0.72, 0.44), (-0.90, 0.16), (-0.96, -0.14), (-0.86, -0.48),
)
// 脑回褶皱线（归一化折线）
#let folds = (
  ((-0.72, -0.42), (-0.55, -0.55), (-0.42, -0.44), (-0.30, -0.58), (-0.15, -0.48), (-0.02, -0.62)),
  ((-0.78, -0.12), (-0.62, -0.24), (-0.50, -0.10), (-0.34, -0.22), (-0.20, -0.08), (-0.05, -0.20)),
  ((-0.80, 0.18), (-0.64, 0.06), (-0.48, 0.20), (-0.32, 0.06), (-0.18, 0.22)),
  ((-0.55, 0.42), (-0.40, 0.30), (-0.26, 0.44), (-0.12, 0.30), (0.02, 0.44)),
  ((0.02, -0.78), (0.14, -0.66), (0.06, -0.54), (0.20, -0.44), (0.10, -0.30), (0.24, -0.20)),
  ((0.34, -0.80), (0.42, -0.64), (0.32, -0.52), (0.48, -0.40), (0.38, -0.24), (0.54, -0.12)),
  ((0.62, -0.68), (0.70, -0.52), (0.60, -0.40), (0.74, -0.28), (0.64, -0.12), (0.78, 0.02)),
  ((0.36, 0.10), (0.50, 0.00), (0.44, 0.16), (0.60, 0.10), (0.54, 0.28), (0.70, 0.22)),
  ((0.18, 0.30), (0.30, 0.42), (0.20, 0.52), (0.34, 0.56)),
)

// Catmull-Rom 平滑：把折线控制点插值为平滑曲线，用于脑轮廓与脑回
#let catmull(pts, closed: false, seg: 6) = {
  let n = pts.len()
  let res = ()
  let pick(i) = if closed { calc.rem(calc.rem(i, n) + n, n) } else { calc.max(0, calc.min(n - 1, i)) }
  let m = if closed { n } else { n - 1 }
  for i in range(m) {
    let p0 = pts.at(pick(i - 1))
    let p1 = pts.at(pick(i))
    let p2 = pts.at(pick(i + 1))
    let p3 = pts.at(pick(i + 2))
    for k in range(seg) {
      let t = k / seg
      let t2 = t * t
      let t3 = t2 * t
      let f(a, b, c, d) = 0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      res.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  if not closed { res.push(pts.last()) }
  res
}

// 画一侧大脑：dx,dy 为脑中心像素坐标，rx,ry 为半宽/半高；blob 为激活区（归一化中心与半径）
#let brain(dx, dy, rx, ry, blob) = {
  let pts = catmull(outline.map(p => ((dx + p.at(0) * rx), (dy + p.at(1) * ry))), closed: true, seg: 5)
  line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: g(175), stroke: 0.9pt + g(85))
  for f in folds {
    let fp = catmull(f.map(p => ((dx + p.at(0) * rx), (dy + p.at(1) * ry))), seg: 5)
    line(..fp.map(p => P(p.at(0), p.at(1))), stroke: 0.8pt + g(115), line-cap: "round", line-join: "round")
  }
  // 小脑（右下方椭圆）与横向叶片
  let (cx, cy, crx, cry) = (dx + 0.38 * rx, dy + 0.74 * ry, 0.30 * rx, 0.175 * ry)
  circle(P(cx, cy), radius: (crx * u, cry * u), fill: g(160), stroke: 0.8pt + g(85))
  for k in (0.35, 0.7) {
    line(P(cx - 0.8 * crx, cy + (k - 0.5) * cry), P(cx + 0.8 * crx, cy + (k - 0.5) * cry), stroke: 0.6pt + g(105))
  }
  // 脑干
  line(P(dx + 0.04 * rx, dy + 0.92 * ry), P(dx + 0.02 * rx, dy + 1.02 * ry), stroke: 1.6pt + g(120))
  // 激活区高亮
  let (bx, by, br) = blob
  circle(P(dx + bx * rx, dy + by * ry), radius: (br * rx * u, br * ry * 1.25 * u), fill: white, stroke: 0.7pt + g(70))
}

// 柱状图数据：x 区间、柱顶 y 像素、误差棒顶端 y 像素、标签
#let bars-left = (
  ((70, 96), 240, 234, "音乐"),
  ((138, 165), 251, 244, "言语"),
  ((207, 233), 266, 260, "非发声"),
)
#let bars-right = (
  ((294, 320), 250, 243, "音乐"),
  ((363, 389), 264, 258, "言语"),
  ((431, 457), 274, 269, "非发声"),
)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ── A：黑色背景、左右脑渲染、色标 ──
  rect(P(45, 14), P(451, 183), fill: black, stroke: none)

  // 色标（白→灰渐变）
  let cb-top = 44
  let cb-bot = 156
  let n = 40
  for i in range(n) {
    let t = i / (n - 1)
    let yy0 = cb-top + (cb-bot - cb-top) * i / n
    let yy1 = cb-top + (cb-bot - cb-top) * (i + 1) / n
    rect(P(24, yy0), P(33, yy1), fill: g(245 - 135 * t), stroke: none)
  }
  rect(P(23, cb-top), P(34, cb-bot), fill: none, stroke: 0.7pt + black)
  content(P(18, cb-top - 2), anchor: "east", text(size: 8.5pt)[7.8])
  content(P(18, cb-bot + 2), anchor: "west", text(size: 8.5pt)[3.1])

  brain(136, 118, 77, 62, (0.06, 0.12, 0.115))
  brain(345, 120, 80, 64, (0.00, 0.30, 0.125))

  // 面板标签
  content(P(4, 4), anchor: "north-west", text(size: 10pt)[A])
  content(P(2, 190), anchor: "north-west", text(size: 10pt)[B])

  // ── B：左右两幅柱状图 ──
  let axis-y = 324
  let top-y = 216 // 250 刻度
  // 纵轴刻度：0,50,100,150,200,250（每 50 单位对应 (324-216)/5 像素）
  let tick-ys = (0, 1, 2, 3, 4, 5).map(k => axis-y - (axis-y - top-y) * k / 5)

  // 左图
  line(P(48, top-y), P(48, axis-y), stroke: 0.8pt + black)
  line(P(48, axis-y), P(262, axis-y), stroke: 0.8pt + black)
  for (k, ty) in tick-ys.enumerate() {
    line(P(43, ty), P(48, ty), stroke: 0.7pt + black)
    content(P(40, ty), anchor: "east", text(size: 8pt)[#(k * 50)])
  }
  for (span, top, etop, lab) in bars-left {
    let (a, b) = span
    rect(P(a, top), P(b, axis-y), fill: g(60), stroke: none)
    // 误差棒：上下各约 5–7 px
    let cx = (a + b) / 2
    let ebot = top + (top - etop)
    line(P(cx, etop), P(cx, ebot), stroke: 0.8pt + black)
    line(P(cx - 5, etop), P(cx + 5, etop), stroke: 0.8pt + black)
    line(P(cx - 5, ebot), P(cx + 5, ebot), stroke: 0.8pt + black)
    content(P(cx, axis-y + 5), anchor: "north", text(size: 8.5pt, lab))
  }
  content(P(12, 270), anchor: "center", angle: -90deg, text(size: 8.5pt)[估计参数])

  // 右图
  line(P(273, top-y), P(273, axis-y + 1), stroke: 0.8pt + black)
  line(P(273, axis-y + 1), P(466, axis-y + 1), stroke: 0.8pt + black)
  for ty in tick-ys {
    line(P(273, ty), P(278, ty), stroke: 0.7pt + black)
  }
  for (span, top, etop, lab) in bars-right {
    let (a, b) = span
    rect(P(a, top), P(b, axis-y + 1), fill: g(60), stroke: none)
    let cx = (a + b) / 2
    let ebot = top + (top - etop) - 1
    line(P(cx, etop), P(cx, ebot), stroke: 0.8pt + black)
    line(P(cx - 5, etop), P(cx + 5, etop), stroke: 0.8pt + black)
    line(P(cx - 5, ebot), P(cx + 5, ebot), stroke: 0.8pt + black)
    content(P(cx, axis-y + 6), anchor: "north", text(size: 8.5pt, lab))
  }
})
