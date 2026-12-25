// =====================================================================
// 图 14.6 —— 三维瀑布图：压力幅值随探针频率与反射/吸收参数 |R| 的变化
// 原图：figures/fig_14.6.png（802×635 px）
//   竖直轴 Pressure (Pa)（0–1000）；右前轴 Probe Frequency (MHz)（2–10）
//   左后轴 |R|（0–0.006）；表面为谐波峰脊构成的三维网格
// 坐标沿用原图像素（左上原点，y 向下）；用参数化网格投影绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 802
#let H = 635
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 三维投影基向量（像素）：
// 原点 O（频率=2, |R|=0, 压力=0）位于 (130, 500)
// 频率轴 u_f：到 f=10 (700, 480) → 每 MHz (71.25, -2.5)
// |R| 轴 u_r：到 (105, 370) → 每单位 0.006 向量 (-25, -130)
// 压力轴 u_p：向上（0, -390）每 1000 Pa
#let O = (130, 505)
#let UF = ((700 - 130) / 8, (480 - 505) / 8) // 每 MHz
#let UR = ((105 - 130) / 1, (370 - 505) / 1) // 归一化 r∈[0,1]
#let UP = (0, -390) // 每 1000 Pa
#let proj(f, r, p) = (
  O.at(0) + UF.at(0) * (f - 2) + UR.at(0) * r,
  O.at(1) + UF.at(1) * (f - 2) + UR.at(1) * r + UP.at(1) * p / 1000
)

// 表面高度函数：谐波峰脊（f=3,4,...,9），幅值随 r 增大
#let h(f, r) = {
  let sum = 0
  for j in range(3, 10) {
    // 每个峰脊在 f=j 附近，随 r 变化
    let amp = (0.25 + 0.75 * r) * (0.45 + 0.55 * calc.exp(-calc.pow((j - 3) / 5, 2)))
    sum = sum + amp * calc.exp(-calc.pow((f - j) / 0.13, 2))
  }
  // 整体基底隆起与沿 r 的衰减
  let base = 0.12 * (0.2 + 0.8 * r) * calc.exp(-calc.pow((f - 5.5) / 3.2, 2))
  (sum + base) * 1000
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴外框
  // 竖直压力轴
  draw.line(P(O.at(0), O.at(1)), P(O.at(0), O.at(1) - 390), stroke: 1.4pt)
  // 频率轴
  draw.line(P(O.at(0), O.at(1)), P(700, 480), stroke: 1.4pt)
  // |R| 轴
  draw.line(P(O.at(0), O.at(1)), P(105, 370), stroke: 1.4pt)
  // 顶面/侧面参考线
  draw.line(P(O.at(0), O.at(1) - 390), P(700, 480 - 390), stroke: 1.2pt)
  draw.line(P(700, 480), P(700, 480 - 390), stroke: 1.2pt)
  draw.line(P(105, 370), P(105, 370 - 390), stroke: 1.2pt)
  draw.line(P(O.at(0), O.at(1) - 390), P(105, 370 - 390), stroke: 1.2pt)
  draw.line(P(105, 370 - 390), P(700, 480 - 390), stroke: 1.2pt)

  // 竖直轴刻度 0,200,...,1000
  for i in range(0, 6) {
    let v = i * 200
    let y = O.at(1) - 390 * v / 1000
    draw.line(P(O.at(0) - 8, y), P(O.at(0), y), stroke: 1pt)
    draw.content(P(O.at(0) - 14, y), text(size: 10pt, weight: "bold")[#v], anchor: "east")
  }
  draw.content(P(95, 250), text(size: 12pt, weight: "bold")[声压（Pa）], anchor: "center")

  // 频率轴刻度 2,4,6,8,10
  for i in range(0, 5) {
    let f = 2 + 2 * i
    let q = proj(f, 0, 0)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) - 4, q.at(1) + 10), stroke: 1pt)
    draw.content(P(q.at(0), q.at(1) + 30), text(size: 10pt, weight: "bold")[#f], anchor: "center")
  }
  draw.content(P(455, 585), text(size: 12pt, weight: "bold")[探头频率（MHz）], anchor: "center")
  // |R| 轴刻度 0, 0.002, 0.004, 0.006
  for (lab, r) in (("0", 0), ("0.002", 1 / 3), ("0.004", 2 / 3), ("0.006", 1)) {
    let q = proj(2, r, 0)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) - 10, q.at(1) - 2), stroke: 1pt)
    draw.content(P(q.at(0) - 15, q.at(1) - 4), text(size: 10pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(35, 470), text(size: 11pt, weight: "bold")[|R|], anchor: "center")

  // 三维网格表面：沿 r 方向画频率曲线（用虚线稀疏表示峰脊），沿 f 方向画横线
  for j in range(0, 13) {
    let r = j / 12
    let pts = ()
    for i in range(0, 161) {
      let f = 2 + 8 * i / 160
      let p = h(f, r) / 1000
      let q = proj(f, r, p)
      pts.push((q.at(0), q.at(1)))
    }
    // 峰脊用虚短线（模拟原图的点线峰）
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 0.55pt + luma(70))
  }
  for j in range(0, 41) {
    let f = 2 + 8 * j / 40
    let pts = ()
    for i in range(0, 41) {
      let r = i / 40
      let p = h(f, r) / 1000
      let q = proj(f, r, p)
      pts.push((q.at(0), q.at(1)))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 0.45pt + luma(110))
  }

  // 边框再描一遍（保持清晰）
  draw.line(P(O.at(0), O.at(1)), P(O.at(0), O.at(1) - 390), stroke: 1.4pt)
  draw.line(P(O.at(0), O.at(1)), P(700, 480), stroke: 1.4pt)
  draw.line(P(O.at(0), O.at(1)), P(105, 370), stroke: 1.4pt)
})
