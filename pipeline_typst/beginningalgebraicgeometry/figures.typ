// 全书 CeTZ 重绘的关键示意图（中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

// ================= 图 3.1：环的层级 Venn 图 =================
#let fig-3-1() = canvas({
  import draw: *
  set-style(stroke: (paint: rgb("#222222"), thickness: 0.8pt))
  // 外框（环）
  rect((-3.4, -2.0), (3.4, 1.85), stroke: (paint: rgb("#222222"), thickness: 0.8pt))
  content((0, 1.48), text(size: 12pt)[环])
  // K-代数（左大圆）
  circle((-1.2, -0.15), radius: 1.36, fill: rgb("#c7ccf7").transparentize(25%))
  // 约化环（右大圆）
  circle((1.05, -0.15), radius: 1.36, fill: rgb("#b9f5c4").transparentize(25%))
  // 有限生成 K-代数（左下小圆）
  circle((-1.25, -0.45), radius: 1.02, fill: rgb("#f7c7d6").transparentize(10%))
  // 标签
  content((-1.95, 0.82), text(size: 10.5pt)[$K$-代数])
  content((1.85, 0.82), text(size: 10.5pt)[约化环])
  content((-2.15, -0.38), text(size: 9.5pt)[有限生成的])
  content((-2.12, -0.68), text(size: 9.5pt)[$K$-代数])
  // 坐标环：粉色圆与绿色圆的交，标签放在下方并用箭头指向交区域
  content((0.45, -1.72), text(size: 9.5pt)[坐标环])
  line((0.3, -1.5), (0.02, -0.72), mark: (end: "stealth", scale: 0.55),
       stroke: (paint: rgb("#222222"), thickness: 0.7pt))
})

// ================= 图 5.1：含 R 的环 Venn 图 =================
#let fig-5-1() = canvas({
  import draw: *
  set-style(stroke: (paint: rgb("#222222"), thickness: 0.8pt))
  rect((-3.4, -2.0), (3.4, 1.85), stroke: (paint: rgb("#222222"), thickness: 0.8pt))
  content((0, 1.48), text(size: 12pt)[包含 $R$ 的环])
  // 有限生成 R-代数（左圆）
  circle((-1.22, -0.15), radius: 1.36, fill: rgb("#c7ccf7").transparentize(25%))
  // R 的整扩张（右圆）
  circle((1.0, -0.15), radius: 1.36, fill: rgb("#b9f5c4").transparentize(25%))
  content((-2.18, -0.32), text(size: 9.5pt)[有限生成的])
  content((-2.15, -0.62), text(size: 9.5pt)[$R$-代数])
  content((1.78, -0.32), text(size: 9.5pt)[$R$ 的])
  content((1.82, -0.62), text(size: 9.5pt)[整扩张])
  // 交：有限生成 R-模
  content((0.05, -1.72), text(size: 9.5pt)[有限生成 $R$-模])
  line((0.05, -1.5), (-0.05, -0.72), mark: (end: "stealth", scale: 0.55),
       stroke: (paint: rgb("#222222"), thickness: 0.7pt))
})
// ================= 图 7.1：抛物线在原点与 (1,1) 处的线性化 =================
#let fig-7-1() = canvas(length: 1.05cm, {
  import draw: *
  // 坐标轴
  line((-2.35, 0), (2.35, 0), stroke: (paint: rgb("#777777"), thickness: 0.55pt))
  line((0, -1.15), (0, 4.45), stroke: (paint: rgb("#777777"), thickness: 0.55pt))
  // 抛物线 y = x^2（采样折线，足够平滑）
  let pts = ()
  for i in range(0, 81) {
    let x = -2.2 + 4.4 * i / 80
    pts.push((x, x * x))
  }
  line(..pts, stroke: (paint: rgb("#2b5fb8"), thickness: 1.45pt))
  // 原点处的切线（线性化）：y = 0
  line((-2.25, 0), (2.25, 0), stroke: (paint: rgb("#e08a1e"), thickness: 1.25pt))
  // (1,1) 处的切线（线性化）：y = 2x - 1
  line((0.08, -0.84), (2.3, 3.6), stroke: (paint: rgb("#5a9e3d"), thickness: 1.25pt))
  // 两个切点
  circle((0, 0), radius: 0.055, fill: rgb("#e08a1e"), stroke: none)
  circle((1, 1), radius: 0.055, fill: rgb("#5a9e3d"), stroke: none)
  // 图内标注（中文对照）
  content((-2.0, 3.6), text(size: 7.4pt, fill: rgb("#2b5fb8"))[$V(y - x^2)$])
  content((-2.1, -0.62), text(size: 7.4pt, fill: rgb("#b06a10"))[切线 $y = 0$])
  content((0.55, 3.95), text(size: 7.4pt, fill: rgb("#3f7a29"))[切线 $y = 2x - 1$])
  content((1.28, 1.28), text(size: 7.2pt, fill: rgb("#3f7a29"))[$(1, 1)$])
})
