// =====================================================================
// 图 3.34  左：60° 磁区三维场图（彩色锥面）；右：六分仪上三个圆弧轨迹
// 原图：fig_3_41.png（1358×581 px，两栏排版）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1358
#let H = 600
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let q(pt) = P(pt.at(0), pt.at(1))
#let ink = rgb("#111111")
#let gray = rgb("#666666")
#let blue = rgb("#2f5fc0")
#let cyan = rgb("#39a8e0")
#let green = rgb("#1a9a5a")
#let purple = rgb("#6a2c9c")
#let red = rgb("#d02f2f")
#let orange = rgb("#e08a20")
#let yellow = rgb("#eac020")

// 竖排文字（避免与 CeTZ draw.rotate 冲突）
#let vtext(s, size: 6pt) = rotate(-90deg, reflow: true, text(size: size, s))

#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.5pt)

// 锥面配色：沿轴向由深紫 → 蓝紫 → 品红 → 红 → 橙 → 黄
#let col-at(t) = {
  if t < 0.16 { rgb("#3b2a8f") }
  else if t < 0.30 { rgb("#583ea6") }
  else if t < 0.42 { rgb("#7a3aa0") }
  else if t < 0.53 { rgb("#a83288") }
  else if t < 0.63 { rgb("#cf3362") }
  else if t < 0.74 { rgb("#dd3b24") }
  else if t < 0.86 { rgb("#e8701c") }
  else { rgb("#f0c018") }
}

// 左栏：三维盒框基线（像素坐标）
#let A = (28, 438)    // X=0.8 一端（左前角）
#let B = (510, 468)   // X=0，Y=0.7 一端（右前角）
#let C = (620, 340)   // X=0，Y=0 一端（右后角）
#let D = (145, 310)   // X=0.8 一端（左后角）

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左栏：三维场图 ----------------
  // 竖直 Z 刻度轴（4.2 … 5.1）
  draw.line(P(22, 150), P(22, 350), stroke: (paint: ink, thickness: 0.5pt))
  let zlab = ("4.2", "4.3", "4.4", "4.5", "4.6", "4.7", "4.8", "4.9", "5.0", "5.1")
  for k in range(10) {
    let y = 350 - k * (200 / 9)
    draw.line(P(22, y), P(16, y), stroke: (paint: ink, thickness: 0.4pt))
    draw.content(P(20, y), anchor: "east", text(4pt, zlab.at(k)))
  }
  // 盒框：底面与后侧棱
  draw.line(q(A), q(B), q(C), q(D), q(A), stroke: (paint: gray, thickness: 0.5pt))
  // X 轴刻度（0.8 → 0）
  let xlab = ("0.8", "0.7", "0.6", "0.5", "0.4", "0.3", "0.2", "0.1", "0")
  for k in range(9) {
    let t = k / 8
    let x = A.at(0) + t * (B.at(0) - A.at(0))
    let y = A.at(1) + t * (B.at(1) - A.at(1))
    draw.line(P(x, y), P(x - 3, y + 6), stroke: (paint: ink, thickness: 0.4pt))
    draw.content(P(x - 2, y + 16), anchor: "center", text(4.2pt, xlab.at(k)))
  }
  // Y 轴刻度（0.7 → 0）
  let ylab = ("0.7", "0.6", "0.5", "0.4", "0.3", "0.2", "0.1", "0")
  for k in range(8) {
    let t = k / 7
    let x = B.at(0) + t * (C.at(0) - B.at(0))
    let y = B.at(1) + t * (C.at(1) - B.at(1))
    draw.line(P(x, y), P(x + 6, y + 2), stroke: (paint: ink, thickness: 0.4pt))
    draw.content(P(x + 17, y + 2), anchor: "west", text(3.8pt, ylab.at(k)))
  }
  // 左后棱刻度
  for k in range(8) {
    let t = k / 7
    let x = A.at(0) + t * (D.at(0) - A.at(0))
    let y = A.at(1) + t * (D.at(1) - A.at(1))
    draw.line(P(x, y), P(x - 5, y + 2), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 轴标题
  draw.content(P(295, 507), anchor: "center", text(6pt, [$X_("Lab")$ [m]]))
  draw.content(P(682, 428), anchor: "west", text(6pt, [$Y_("Lab")$ [m]]))

  // 锥面左端椭圆封口
  let cap = ()
  for k in range(36) {
    let phi = -calc.pi / 2 + calc.pi * k / 35
    cap.push(P(178 - 33 * calc.cos(phi), 286 + 68 * calc.sin(phi)))
  }
  draw.line(..cap, fill: rgb("#3b2a8f"), stroke: (paint: rgb("#2c1f75"), thickness: 0.4pt), close: true)
  // 锥面：46 条母线 × 28 段的渐变色带
  for i in range(46) {
    let phi = -calc.pi / 2 + calc.pi * i / 45
    let c = calc.cos(phi)
    let s = calc.sin(phi)
    for j in range(28) {
      let t0 = j / 28
      let t1 = (j + 1) / 28
      let p0 = (178 + t0 * 447 - c * (33 - t0 * 29), 286 - t0 * 224 + s * (68 - t0 * 42))
      let p1 = (178 + t1 * 447 - c * (33 - t1 * 29), 286 - t1 * 224 + s * (68 - t1 * 42))
      draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)),
        stroke: (paint: col-at((t0 + t1) / 2), thickness: 0.45pt))
    }
  }

  // ---------------- 右栏：三条圆弧轨迹 ----------------
  // 坐标映射：x∈[0,0.8] → 825..1342；y∈[-0.4,0.4] → 548..8
  let X(x) = 825 + x / 0.8 * 517
  let Y(y) = 278 - y / 0.4 * 270
  // 外框
  draw.rect(P(825, 8), P(1342, 548), fill: none, stroke: (paint: ink, thickness: 0.5pt))
  // X 刻度与标签（0 … 0.8）
  let rxlab = ("0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8")
  for k in range(9) {
    let x = 825 + k / 8 * 517
    draw.line(P(x, 548), P(x, 542), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(x, 8), P(x, 14), stroke: (paint: ink, thickness: 0.4pt))
    draw.content(P(x, 562), anchor: "center", text(4.5pt, rxlab.at(k)))
  }
  // Y 刻度与标签（-0.4 … 0.4）
  let rylab = ("-0.4", "-0.3", "-0.2", "-0.1", "0", "0.1", "0.2", "0.3", "0.4")
  for k in range(9) {
    let y = 278 - (k - 4) / 4 * 270
    draw.line(P(825, y), P(831, y), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(1342, y), P(1336, y), stroke: (paint: ink, thickness: 0.4pt))
    draw.content(P(817, y), anchor: "east", text(4.5pt, rylab.at(k)))
  }
  // 轴标题
  draw.content(P(1083, 582), anchor: "center", text(6pt, [$X_("Lab")$ [m]]))
  draw.content(P(786, 278), anchor: "center", vtext([$Y_("Lab")$ [m]], size: 6pt))
  // 三条轨迹（按原图为圆形点列）
  let dot-r = 1.8 * u
  // 紫色小弧（0.02 MeV）
  for k in range(22) {
    let y = -0.045 + k * 0.09 / 21
    let x = 0.030 + 0.020 * calc.cos(y / 0.045 * calc.pi / 2)
    draw.circle(P(X(x), Y(y)), radius: dot-r, fill: purple, stroke: none)
  }
  // 绿色中弧（0.2 MeV）
  for k in range(30) {
    let y = -0.075 + k * 0.15 / 29
    let x = 0.100 + 0.028 * calc.cos(y / 0.075 * calc.pi / 2)
    draw.circle(P(X(x), Y(y)), radius: dot-r, fill: green, stroke: none)
  }
  // 青色大弧（5 MeV，圆心 (0.09, 0)、半径 0.68 m）
  for k in range(90) {
    let y = -0.375 + k * 0.735 / 89
    let x = 0.09 + calc.sqrt(0.68 * 0.68 - y * y)
    draw.circle(P(X(x), Y(y)), radius: dot-r, fill: cyan, stroke: none)
  }
})
