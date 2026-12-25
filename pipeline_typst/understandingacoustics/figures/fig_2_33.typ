// =====================================================================
// 图 2.33 —— U 形管压强计（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_33.png（401×483 px）
//
// 左右两竖直管在底部由半圆弯管连通；右管液面高于左管。水平参考线 y=200；
// 两液面差（左管液面与参考线标记之间）标为 X。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 401
#let H = 483
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.6pt)

// 半圆弧点列：圆心 (cx, cy)，半径 r，屏幕角 a0→a1（度，y 向下）
#let arc-pts(cx, cy, r, a0, a1, n: 60) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 几何常量 ----------
  let cx = 203
  let cy = 392
  let R = 91   // 外壁半径
  let Ri = 65  // 内壁半径
  let y-left = 288  // 左液面
  let y-right = 140 // 右液面

  // ---------- 液体区域内的斜线填充（45°，测试点是否在液体内） ----------
  let inside(x, y) = {
    let dx = x - cx
    let dy = y - cy
    let d2 = dx * dx + dy * dy
    if y >= cy {
      // 底部半圆环区域
      d2 <= R * R and d2 >= Ri * Ri
    } else {
      // 左右竖直管柱
      (x >= 111 and x <= 137 and y >= y-left and y <= cy) or (x >= 268 and x <= 294 and y >= y-right and y <= cy)
    }
  }
  // 沿斜线 y = -x + b 扫描，收集连续内部线段
  let b = 200.0
  while b < 760 {
    let segs = ()
    let start = none
    for xi in range(60, 350) {
      let x = xi * 1.0
      let y = b - x
      let ins = inside(x, y)
      if ins and start == none {
        start = x
      } else if not ins and start != none {
        segs.push((start, x - 1))
        start = none
      }
    }
    if start != none {
      segs.push((start, 349))
    }
    for (xa, xb) in segs {
      draw.line(P(xa, b - xa), P(xb, b - xb), stroke: stroke(paint: ink, thickness: 1.1pt))
    }
    b += 13
  }

  // ---------- 管壁 ----------
  // 外壁：左竖壁 → 底部外半圆 → 右竖壁
  let outer = ((111, 0),) + arc-pts(cx, cy, R, 180, 0) + ((294, 0),)
  draw.line(..outer.map(p => P(p.at(0), p.at(1))), stroke: st)
  // 内壁：左竖壁 → 底部内半圆 → 右竖壁
  let inner = ((137, 0),) + arc-pts(cx, cy, Ri, 180, 0) + ((268, 0),)
  draw.line(..inner.map(p => P(p.at(0), p.at(1))), stroke: st)

  // ---------- 液面线（管内的激光面横线） ----------
  draw.line(P(111, y-left), P(137, y-left), stroke: st)
  draw.line(P(268, y-right), P(294, y-right), stroke: st)

  // ---------- 水平参考线 ----------
  draw.line(P(0, 200), P(W, 200), stroke: st)

  // ---------- 位移 X 的标注 ----------
  draw.line(P(28, 210), P(90, 210), stroke: st)
  draw.line(P(28, 288), P(90, 288), stroke: st)
  draw.line(P(57, 212), P(57, 286), stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.7))
  draw.content(P(30, 252), text(size: 11pt, fill: ink, $X$), anchor: "center")
})
