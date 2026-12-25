// 图 2.13 人口转变的五个阶段（出生率、死亡率、自然增长与人口金字塔）
// 上方为阶段示意图：橙红线出生率、浅棕线死亡率、灰线总人口、灰色阴影为自然增长；
// 下方表格逐阶段列出出生率/死亡率特征及对应人口金字塔（左半深蓝=男性，右半浅蓝=女性）。
#import "@preview/cetz:0.5.3"
#set page(width: 15.000cm, height: 11.611cm, margin: 0pt)
#let trotate(ang, body) = rotate(ang, reflow: true, body)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let U = 15.0cm / 965
  let P(x, y) = (x * U, -y * U)
  let lw(px) = px * U

  rect(P(0, 0), P(965, 747), fill: white, stroke: none)

  // 开放 Catmull-Rom 样条，用于平滑曲线
  let spline(pts, n: 10) = {
    let m = pts.len()
    let out = ()
    for i in range(0, m - 1) {
      let p0 = pts.at(calc.max(0, i - 1))
      let p1 = pts.at(i)
      let p2 = pts.at(i + 1)
      let p3 = pts.at(calc.min(m - 1, i + 2))
      for k in range(0, n) {
        let t = k / n
        let t2 = t * t
        let t3 = t2 * t
        let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push((x, y))
      }
    }
    out.push(pts.at(m - 1))
    out
  }
  let draw-curve(pts, col, th) = {
    let q = spline(pts, n: 12).map(p => P(p.at(0), p.at(1)))
    line(..q, stroke: (paint: col, thickness: lw(th)))
  }

  // 颜色
  let c-birth = rgb("#c8553a")
  let c-death = rgb("#d8b7a3")
  let c-pop = rgb("#8f8f8f")
  let c-gray = rgb("#9a9a9a")
  let c-darkblue = rgb("#6b86bd")
  let c-lightblue = rgb("#a9b9df")

  // 阶段标题与分隔竖线
  let seps = (311, 468, 623, 780)
  let centers = (238, 389, 545, 701, 870)
  let stage-labels = ("阶段 1", "阶段 2", "阶段 3", "阶段 4", "阶段 5")
  for i in range(0, 5) {
    content(P(centers.at(i), 18), anchor: "center", text(size: 7.6pt, weight: "bold", stage-labels.at(i)))
  }
  for x in seps {
    line(P(x, 42), P(x, 681), stroke: (paint: rgb("#222222"), thickness: lw(1.2)))
  }

  // 坐标轴
  line(P(165, 45), P(165, 392), stroke: (paint: rgb("#222222"), thickness: lw(1.2)))
  line(P(165, 392), P(960, 392), stroke: (paint: rgb("#222222"), thickness: lw(1.2)))
  for v in (10, 20, 30, 40) {
    let y = 316 + (10 - v) * -1 * -7.67
    line(P(158, y), P(165, y), stroke: (paint: rgb("#222222"), thickness: lw(1.2)))
    content(P(152, y), anchor: "east", text(size: 6.5pt, str(v)))
  }
  content(P(38, 213), anchor: "center",
    text(size: 7.0pt, weight: "bold", trotate(-90deg)[出生率与死亡率#linebreak()（每千人每年）]))

  // 曲线数据
  let birth = ((170, 90), (300, 90), (340, 92), (380, 95), (420, 100), (450, 108), (468, 118), (500, 140), (530, 165), (560, 200), (590, 238), (620, 272), (650, 300), (680, 318), (720, 327), (760, 330), (800, 330), (840, 326))
  let birth-up = ((840, 326), (880, 312), (920, 296), (960, 282))
  let birth-down = ((840, 326), (880, 335), (920, 344), (960, 352))
  let death = ((170, 96), (300, 96), (315, 110), (340, 150), (370, 185), (400, 215), (430, 240), (460, 260), (490, 280), (520, 296), (550, 308), (580, 316), (610, 322), (650, 327), (700, 330), (760, 330), (840, 330), (880, 331), (920, 331), (960, 332))
  let pop = ((170, 336), (240, 334), (300, 331), (335, 322), (370, 300), (405, 270), (440, 238), (480, 203), (520, 168), (560, 138), (600, 112), (640, 96), (680, 83), (720, 75), (760, 70), (800, 66))
  let pop-up = ((800, 66), (850, 62), (900, 58), (960, 56))
  let pop-down = ((800, 66), (850, 72), (900, 84), (960, 94))

  // 自然增长灰色阴影（出生率与死亡率之间）
  let shaded = spline(birth, n: 12) + spline(death, n: 12).rev()
  line(..shaded.map(p => P(p.at(0), p.at(1))), close: true,
    fill: rgb(150, 150, 150, 140), stroke: none)

  // 曲线与右侧虚线外推
  draw-curve(pop, c-pop, 1.4)
  draw-curve(pop-up, c-pop, 1.0)
  draw-curve(pop-down, c-pop, 1.0)
  draw-curve(death, c-death, 5.2)
  draw-curve(birth, c-birth, 5.2)
  draw-curve(birth-up, c-birth, 4.2)
  draw-curve(birth-down, c-birth, 4.2)

  // 曲线内标注
  content(P(172, 66), anchor: "west", text(size: 6.8pt, [出生率]))
  content(P(172, 96), anchor: "west", text(size: 6.8pt, [死亡率]))
  content(P(178, 322), anchor: "west", text(size: 6.8pt, [总人口]))
  content(P(556, 240), anchor: "center", text(size: 6.8pt, [自然增长]))

  // 右侧阶段 5 的不确定性问号
  for (x, y) in ((948, 94), (948, 286), (948, 352)) {
    content(P(x, y), anchor: "center", text(size: 8pt, weight: "bold", "?"))
  }
  content(P(944, 56), anchor: "west", text(size: 7pt, weight: "bold", "?"))

  // ---------------- 下方表格 ----------------
  let row-y = (430, 490, 549, 609, 681)
  for y in row-y {
    line(P(5, y), P(960, y), stroke: (paint: rgb("#555555"), thickness: lw(1.0)))
  }
  line(P(165, 430), P(165, 690), stroke: (paint: rgb("#555555"), thickness: lw(1.0)))

  // 色块
  rect(P(24, 448), P(45, 469), fill: c-birth, stroke: none)
  rect(P(24, 507), P(45, 528), fill: c-death, stroke: none)
  rect(P(24, 566), P(45, 587), fill: c-gray, stroke: none)

  // 行标题
  content(P(54, 458), anchor: "west", text(size: 6.3pt, weight: "bold", [出生率]))
  content(P(54, 517), anchor: "west", text(size: 6.3pt, weight: "bold", [死亡率]))
  content(P(54, 576), anchor: "west", text(size: 6.3pt, weight: "bold", [自然增长]))
  content(P(24, 645), anchor: "west", text(size: 6.3pt, weight: "bold", [人口金字塔]))

  // 各阶段单元格文字
  let cell(i, y, s, size: 6.5pt) = content(P(centers.at(i), y), anchor: "center", text(size: size, s))
  cell(0, 462, [高])
  cell(1, 462, [高])
  cell(2, 462, [下降])
  cell(3, 462, [低])
  content(P(centers.at(4), 446), anchor: "north",
    text(size: 4.7pt, align(center)[尚待观察#linebreak()（可能继续下降，#linebreak()也可能再次回升）]))

  cell(0, 520, [高])
  cell(1, 520, [迅速下降])
  cell(2, 520, [下降放缓])
  cell(3, 520, [低])
  cell(4, 520, [低])

  cell(0, 579, [稳定或缓慢增长])
  cell(1, 579, [快速增长])
  cell(2, 579, [增长放缓])
  cell(3, 579, [下降后趋稳])
  cell(4, 579, [变化不大])

  // ---------------- 人口金字塔 ----------------
  let pyr(cx, base, apex, halfw, shape: "tri") = {
    let pts = if shape == "tri" {
      // 凹边三角形
      let left = ()
      let right = ()
      for k in range(0, 13) {
        let t = k / 12
        let y = base + (apex - base) * t
        let w = 2 + halfw * calc.pow(1 - t, 1.5)
        left.push((cx - w, y))
        right.push((cx + w, y))
      }
      (left, right)
    } else {
      // 钟形/圆顶
      let left = ((cx - halfw, base), (cx - halfw, base - 55), (cx - halfw + 6, base - 78),
        (cx - halfw * 0.5, base - 92), (cx, base - 96))
      let right = ((cx, base - 96), (cx + halfw * 0.5, base - 92), (cx + halfw - 6, base - 78),
        (cx + halfw, base - 55), (cx + halfw, base))
      (left, right)
    }
    // 左半（男性）与右半（女性）分别填充
    let lhalf = pts.at(0) + ((cx, base),)
    let rhalf = ((cx, base),) + pts.at(1).rev()
    line(..lhalf.map(p => P(p.at(0), p.at(1))), close: true, fill: c-darkblue, stroke: none)
    line(..rhalf.map(p => P(p.at(0), p.at(1))), close: true, fill: c-lightblue, stroke: none)
  }
  pyr(235, 688, 598, 58, shape: "tri")
  pyr(385, 688, 582, 55, shape: "tri")
  pyr(543, 688, 588, 52, shape: "tri")
  pyr(700, 688, 592, 46, shape: "bell")
  pyr(855, 688, 596, 42, shape: "bell")

  // 图例
  rect(P(456, 714), P(473, 730), fill: c-darkblue, stroke: none)
  content(P(480, 722), anchor: "west", text(size: 6.6pt, [男]))
  rect(P(586, 714), P(603, 730), fill: c-lightblue, stroke: none)
  content(P(610, 722), anchor: "west", text(size: 6.6pt, [女]))
})
