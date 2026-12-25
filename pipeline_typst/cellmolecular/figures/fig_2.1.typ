// 图 2.1 原子模型：电子层与轨道
#import "_kit.typ": *

#fig(1225, 859, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4993
  txt(P(612, 55), "原子建模", size: fs(66), weight: "bold")
  // 电子层示意
  txt(P(90, 260), "壳", size: fs(66), weight: "bold")
  let cx = 360; let cy = 265
  circ(P(cx, cy), 132, fill: none, stroke: (paint: black, thickness: 4pt))
  // 两个电子（黑点）
  circ(P(cx, cy - 132), 16, fill: black)
  circ(P(cx, cy + 132), 16, fill: black)
  // 原子核（红/淡蓝球）
  circ(P(cx + 20, cy - 20), 38, fill: rgb(235, 30, 30))
  circ(P(cx - 22, cy - 12), 34, fill: rgb(180, 220, 230), stroke: (paint: rgb(100, 130, 140), thickness: 1pt))
  circ(P(cx - 8, cy + 22), 38, fill: rgb(180, 220, 230), stroke: (paint: rgb(100, 130, 140), thickness: 1pt))
  // 右侧文字
  txtl(P(550, 140), (
    "显示势能水平",
    "电子数——更远",
    "从细胞核来看，越多",
    "活力。",
  ), size: fs(54), lh: 1.16, weight: "bold", anchor: "left")
  // 轨道示意
  txt(P(100, 760), "轨道", size: fs(66), weight: "bold")
  let ox = 385; let oy = 740
  // 灰色环（点阵纹理）
  let r0 = 80; let r1 = 135
  // 用许多小点填充圆环
  for k in range(1400) {
    let a = (k * 137.5) * 1deg
    let rr = r0 + calc.rem(k * 0.047, r1 - r0)
    let x = ox + rr * calc.cos(a)
    let y = oy + rr * calc.sin(a)
    circ(P(x, y), 2.4, fill: rgb(140, 140, 140))
  }
  // 原子核
  circ(P(ox + 20, oy - 20), 38, fill: rgb(235, 30, 30))
  circ(P(ox - 22, oy - 12), 34, fill: rgb(180, 220, 230), stroke: (paint: rgb(100, 130, 140), thickness: 1pt))
  circ(P(ox - 8, oy + 22), 38, fill: rgb(180, 220, 230), stroke: (paint: rgb(100, 130, 140), thickness: 1pt))
  // 右侧文字
  txtl(P(550, 590), (
    "显示平均位置",
    "周围空间的电子",
    "细胞核； 0、1 或最大值",
    "每个轨道 2 个电子。",
  ), size: fs(54), lh: 1.16, weight: "bold", anchor: "left")
})
