// 用 CeTZ 重绘原书中的关键示意图（中文标注，版式对照原图）
// 对应原图：图 1.1、图 1.6、图 6.5、图 6.6
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let accent = rgb("#1f4e79")

// ---------- 图 1.1：强度—延性/韧性权衡的“香蕉曲线”示意 ----------
// 原图：纵轴强度，横轴延性/韧性；陶瓷、马氏体钢、钛合金、高强钢、
// 铝合金、超低碳钢、聚合物依次沿一条下降的带状区域分布，右上红色椭圆为“终极结构材料”。
#let fig11-banana() = canvas(length: 1cm, {
  import draw: *
  // 坐标轴
  line((0, 0), (8.3, 0), stroke: 1.0pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0, 0), (0, 5.2), stroke: 1.0pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((4.1, -0.42), [延性、韧性])
  content((-0.62, 2.55), [强度])
  // 香蕉形带状区域（两段粗贝塞尔曲线）
  set-style(stroke: (paint: rgb("#d9a7c7"), thickness: 22pt), fill: none)
  bezier((1.0, 4.6), (1.8, 1.9), (4.0, 0.8), (6.8, 0.55))
  set-style(stroke: (paint: rgb("#e7c6dc"), thickness: 12pt))
  bezier((2.1, 3.8), (2.8, 2.6), (4.3, 2.0), (5.2, 1.85))
  // 陶瓷（高强、低延性，左上蓝色竖带）
  set-style(stroke: (paint: rgb("#6f86c9"), thickness: 4pt))
  line((0.62, 3.4), (0.62, 4.95))
  content((0.82, 4.78), anchor: "west", text(size: 8pt, {[高强度陶瓷]}))
  // 各材料类别标注
  set-style(fill: ink)
  content((1.05, 3.55), anchor: "west", text(size: 8pt, {[马氏体钢]}))
  content((2.15, 2.55), text(size: 8pt, {[钛合金]}))
  content((3.75, 2.05), text(size: 8pt, {[高强钢]}))
  content((3.9, 1.05), text(size: 8pt, {[铝合金]}))
  content((5.7, 0.78), text(size: 8pt, {[超低碳钢]}))
  content((7.1, 0.42), text(size: 8pt, {[聚合物]}))
  // 终极结构材料目标区
  circle((6.45, 4.05), radius: 0.95, fill: rgb("#e21b2d"), stroke: none)
  content((6.45, 4.05), text(size: 9pt, fill: white, {[终极\ 结构材料]}))
  // 从香蕉曲线指向目标区的箭头
  set-style(stroke: (paint: rgb("#ec6f84"), thickness: 5pt), fill: none)
  line((4.75, 2.55), (5.75, 3.55), mark: (end: (symbol: ">", fill: rgb("#ec6f84"))))
})

// ---------- 图 1.6：晶粒细化使塑性失稳点移动的示意 ----------
// 原图：不同屈服强度的真应力—真应变曲线；包络线上黑点为加工硬化率等于
// 临界值 (dσ/dε)_c 的塑性失稳点，晶粒细化提高屈服强度后失稳点向右移动。
#let fig16-instability() = canvas(length: 1cm, {
  import draw: *
  // 坐标轴
  line((0, 0), (6.6, 0), stroke: 1.0pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0, 0), (0, 4.6), stroke: 1.0pt + ink, mark: (end: (symbol: ">", fill: ink)))
  content((3.3, -0.42), [真应变，$epsilon$])
  content((-0.68, 2.35), [真应力 $sigma$])
  content((0.95, 3.91), $(dif sigma)/(dif epsilon)$)
  // 4 条应力—应变曲线（屈服强度依次升高，延伸率依次降低）
  let curves = (
    (0.55, 0.85, 1.45, 1.72),
    (0.95, 1.40, 2.05, 2.42),
    (1.35, 2.00, 2.55, 3.02),
    (1.85, 2.65, 3.05, 3.58),
  )
  let starts = (0.28, 0.60, 0.98, 1.42)
  for (i, c) in curves.enumerate() {
    let y0 = starts.at(i)
    bezier((0.15, y0), (c.at(0), y0 + 0.55), (c.at(1), c.at(2)), (c.at(3), c.at(3) + 0.05),
      stroke: (paint: ink, thickness: 0.9pt))
  }
  // 包络线上的塑性失稳点与水平虚线
  let dots = ((0.85, 3.55), (1.48, 2.95), (2.08, 2.38), (2.65, 1.82))
  for (pt) in dots {
    line((0, pt.at(1)), pt, stroke: (paint: luma(100), thickness: 0.5pt, dash: (array: (2pt, 2pt))))
    circle(pt, radius: 0.085, fill: ink, stroke: none)
  }
  // 失稳点包络线（下降曲线）
  bezier((0.85, 3.55), (1.55, 3.15), (2.25, 2.55), (3.05, 1.45), stroke: (paint: ink, thickness: 1.15pt))
  content((3.30, 4.12), text(size: 8pt, {[晶粒细化：屈服强度提高]}))
  line((2.9, 3.4), (2.25, 2.5), stroke: (paint: accent, thickness: 0.7pt), mark: (end: (symbol: ">", fill: accent)))
})

// ---------- 图 6.5：塑变子的形核与运动示意 ----------
// (a) 弹性变形 → 塑变子形核（原子协同激发，红色）→ 塑变子运动（形变前沿）；
// (b) 单晶中塑变子从形核处向生长；(c) 多晶中的形变带。
#let fig65-plaston() = canvas(length: 1cm, {
  import draw: *
  // (a) 三个阶段
  let xs = (0.0, 3.25, 6.5)
  let titles = ([弹性变形], [塑变子形核], [塑变子运动])
  for i in range(3) {
    let x0 = xs.at(i)
    content((x0 + 1.15, 3.65), text(size: 8pt, {titles.at(i)}))
    // 晶格点阵（5 列 × 5 行）
    for r in range(5) {
      for c in range(5) {
        let px = x0 + 0.25 + c * 0.42
        let py = 0.45 + r * 0.52
        let col = if i == 2 and c >= 3 { rgb("#e05a5a") } else { rgb("#57b36b") }
        circle((px, py), radius: 0.065, fill: col, stroke: none)
        if i == 2 and c == 2 and r == 2 {
          // 形变前沿
        }
      }
    }
    // 上下加载箭头
    line((x0 + 1.05, 3.25), (x0 + 1.05, 2.98), stroke: (paint: ink, thickness: 0.7pt), mark: (end: (symbol: ">", fill: ink)))
    line((x0 + 1.05, 0.10), (x0 + 1.05, 0.32), stroke: (paint: ink, thickness: 0.7pt), mark: (end: (symbol: ">", fill: ink)))
    if i == 1 {
      // 形核区
      circle((x0 + 1.10, 1.52), radius: 0.36, fill: rgb("#f3c6c6"), stroke: none)
      for (dx, dy) in ((0.0, 0.0), (0.16, 0.1), (-0.14, 0.12), (0.05, -0.16), (-0.12, -0.12)) {
        circle((x0 + 1.10 + dx, 1.52 + dy), radius: 0.05, fill: rgb("#d83c3c"), stroke: none)
      }
      content((x0 + 0.95, 0.62), text(size: 7pt, {[原子协同\ 激发]}))
    }
    if i == 2 {
      // 形变前沿与运动方向
      line((x0 + 1.62, 0.30), (x0 + 1.62, 2.75), stroke: (paint: accent, thickness: 1.1pt, dash: (array: (3pt, 2pt))))
      content((x0 + 1.68, 2.95), text(size: 7pt, {[形变前沿]}))
      line((x0 + 2.15, 2.55), (x0 + 2.85, 1.95), stroke: (paint: rgb("#2f78c4"), thickness: 4pt), mark: (end: (symbol: ">", fill: rgb("#2f78c4"))))
    }
  }
  // 小图注 (a)
  content((0.25, -0.25), text(size: 8pt, {[(a)]}))
  // (b) 单晶
  rect((0.25, -2.45), (1.25, -0.75), fill: luma(227), stroke: 0.6pt + luma(120))
  line((0.75, -1.60), (1.25, -1.60), stroke: (paint: luma(90), thickness: 0.5pt, dash: (array: (2pt, 2pt))))
  content((0.38, -1.72), text(size: 7pt, {[形核]}))
  content((1.02, -1.42), text(size: 7pt, {[生长]}))
  circle((0.75, -1.90), radius: 0.09, fill: rgb("#d83c3c"), stroke: none)
  line((0.75, -2.80), (0.75, -2.58), stroke: (paint: ink, thickness: 0.7pt), mark: (end: (symbol: ">", fill: ink)))
  line((0.75, -0.62), (0.75, -0.40), stroke: (paint: ink, thickness: 0.7pt), mark: (end: (symbol: ">", fill: ink)))
  content((0.72, -3.02), text(size: 8pt, {[单晶]}))
  content((0.25, -0.55), text(size: 8pt, {[(b)]}))
  // (c) 多晶
  let cx = 2.55; let cy = -1.75
  let pts = ((0.0, 0.65), (0.62, 0.32), (0.62, -0.32), (0.0, -0.65), (-0.62, -0.32), (-0.62, 0.32))
  for (dx, dy) in pts {
    let p1 = (cx + dx, cy + dy)
    let idx = pts.position(p => p == (dx, dy))
    let p2 = (cx + pts.at(calc.rem(idx + 1, 6)).at(0), cy + pts.at(calc.rem(idx + 1, 6)).at(1))
    line(p1, p2, stroke: 0.7pt + luma(90))
  }
  circle((cx, cy), radius: 0.62, fill: luma(232), stroke: 0.7pt + luma(90))
  line((cx - 0.55, cy + 0.18), (cx + 0.05, cy + 0.02), stroke: (paint: rgb("#d83c3c"), thickness: 2.2pt))
  content((cx + 0.05, cy + 0.52), text(size: 7pt, {[形变带]}))
  line((cx - 0.05, cy + 0.06), (cx + 0.15, cy + 0.02), stroke: (paint: ink, thickness: 0.6pt), mark: (end: (symbol: ">", fill: ink)))
  line((cx, cy - 1.05), (cx, cy - 0.84), stroke: (paint: ink, thickness: 0.7pt), mark: (end: (symbol: ">", fill: ink)))
  line((cx, cy + 0.84), (cx, cy + 1.05), stroke: (paint: ink, thickness: 0.7pt), mark: (end: (symbol: ">", fill: ink)))
  content((cx - 0.35, cy - 1.35), text(size: 8pt, {[多晶]}))
  content((1.85, -0.55), text(size: 8pt, {[(c)]}))
})

// ---------- 图 6.6：不同类型的塑变子示意 ----------
// (a) 简单位错；(b) 孪晶；(c) 同步剪切位错；(d) 带状位错。
#let fig66-plastons() = canvas(length: 1cm, {
  import draw: *
  let panel(x0, y0, title, sub) = {
    rect((x0, y0), (x0 + 3.0, y0 + 1.55), fill: rgb("#9fe0a8"), stroke: none)
    content((x0 + 0.05, y0 + 1.72), anchor: "west", text(size: 8pt, {title}))
    if sub != none { content((x0 + 2.45, y0 + 1.72), text(size: 7pt, {sub})) }
  }
  // (a) 简单位错
  panel(0, 2.6, [(a) 简单位错], none)
  line((0.15, 3.38), (2.85, 3.38), stroke: 0.8pt + ink)
  // 位错符号 ⊥
  line((1.45, 3.38), (1.45, 3.72), stroke: 1.2pt + ink)
  line((1.45, 3.38), (1.45, 3.06), stroke: 1.2pt + ink)
  line((1.45, 3.06), (1.70, 3.06), stroke: 1.2pt + ink)
  line((1.95, 3.38), (2.65, 3.38), stroke: (paint: rgb("#c02020"), thickness: 1.1pt), mark: (end: (symbol: ">", fill: rgb("#c02020"))))
  content((2.05, 3.58), $bold(b)$)
  // (b) 孪晶
  panel(3.35, 2.6, [(b) 孪晶], none)
  // 上下两排原子，中间为孪晶界
  for r in range(2) {
    for c in range(5) {
      let y = 3.75 - r * 0.75
      let x = 3.65 + c * 0.38 + r * 0.22
      circle((x, y), radius: 0.075, fill: ink, stroke: none)
      if c < 4 {
        let x2 = 3.65 + (c + 1) * 0.38 + r * 0.22
        line((x, y), (x2, y), stroke: 0.5pt + luma(80))
      }
    }
  }
  line((3.55, 3.38), (6.05, 3.38), stroke: (paint: luma(40), thickness: 0.8pt, dash: (array: (3pt, 2pt))))
  // 剪切方向箭头
  line((5.85, 4.02), (6.12, 4.02), stroke: (paint: rgb("#c02020"), thickness: 0.8pt), mark: (end: (symbol: ">", fill: rgb("#c02020"))))
  content((5.72, 4.32), text(size: 7pt, {[孪晶]}))
  // (c) 同步剪切位错
  panel(0, 0.45, [(c) 同步剪切位错], none)
  line((0.15, 1.22), (2.85, 1.22), stroke: 0.8pt + ink)
  line((0.15, 1.72), (2.85, 1.72), stroke: 0.8pt + ink)
  for yy in (1.72, 1.22) {
    line((1.35, yy), (1.35, yy + 0.26), stroke: 1.1pt + ink)
    line((1.35, yy), (1.35, yy - 0.18), stroke: 1.1pt + ink)
  }
  line((2.05, 1.22), (2.75, 1.22), stroke: (paint: rgb("#c02020"), thickness: 1.0pt), mark: (end: (symbol: ">", fill: rgb("#c02020"))))
  content((1.10, 1.02), $bold(b)_1$)
  content((1.10, 0.68), $bold(b)_2$)
  // (d) 带状位错
  panel(3.35, 0.45, [(d) 带状位错], none)
  rect((4.35, 0.65), (5.35, 1.65), fill: rgb("#a8d8ea"), stroke: none)
  content((4.85, 1.15), text(size: 8pt, {[shuffling]}))
  for yy in (1.62, 1.12) {
    line((5.65, yy), (5.65, yy + 0.25), stroke: 1.1pt + ink)
    line((5.65, yy), (5.65, yy - 0.20), stroke: 1.1pt + ink)
  }
  line((5.80, 0.95), (5.80, 1.72), stroke: (paint: ink, thickness: 1.0pt))
  content((6.02, 1.25), $bold(b)$)
})
