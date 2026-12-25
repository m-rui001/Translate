#import "@preview/cetz:0.5.0": canvas, draw
#import draw: *
#import "template.typ": *
#let ink = rgb("#242424")
#let blue = rgb("#2f5597")
#let red = rgb("#a83a2c")
#let green = rgb("#2e7d32")
#let orange = rgb("#b26a00")
#let gray = luma(150)
#let light = luma(232)
#let palegray = luma(238)
#let t(x, y, body, size: 8.8pt, fill: ink, anchor: "center", weight: "regular") = content(
  (x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body),
)
#let arr(a, b, col: ink, thick: 0.9pt, sym: ">") = line(
  a, b, stroke: (paint: col, thickness: thick), mark: (end: (symbol: sym, fill: col)),
)

// ============================================================
// 图 1.1 钢筋混凝土受力特征
// ============================================================
#let fig_1_1() = canvas({
  // 梁体
  rect((0, 1.2), (9.0, 2.4), stroke: 0.9pt + ink, fill: none)
  // 受压区阴影（上缘）
  rect((0, 2.05), (9.0, 2.4), stroke: none, fill: luma(120))
  // 底部受拉钢筋
  line((0.15, 1.42), (8.85, 1.42), stroke: 2.0pt + red)
  // 支座
  let sup(x) = {
    line((x - 0.27, 0.95), (x, 1.2), (x + 0.27, 0.95), stroke: 0.8pt + ink)
    line((x - 0.34, 0.95), (x + 0.34, 0.95), stroke: 0.8pt + ink)
    // 地面斜线
    for i in range(5) {
      let xx = x - 0.28 + i * 0.14
      line((xx, 0.95), (xx - 0.08, 0.83), stroke: 0.5pt + ink)
    }
  }
  sup(1.0)
  sup(8.0)
  // 集中荷载 P
  arr((4.5, 3.95), (4.5, 2.42), thick: 1.1pt)
  t(4.5, 4.25, [$P$], size: 10pt)
  // 左侧荷载/内力标注 3、4
  arr((0.15, 2.9), (0.95, 2.9), thick: 0.6pt)
  arr((0.95, 2.7), (0.95, 3.1), thick: 0.6pt)
  t(-0.25, 2.9, [3], size: 9pt)
  arr((0.95, 1.62), (0.15, 1.62), thick: 0.6pt)
  t(-0.25, 1.62, [4], size: 9pt)
  // 右侧截面
  rect((10.2, 1.35), (11.1, 2.55), stroke: 0.9pt + ink, fill: none)
  rect((10.2, 2.05), (11.1, 2.55), stroke: none, fill: luma(120))
  t(10.65, 2.28, [1], size: 8.6pt, fill: white)
  t(10.65, 1.75, [2], size: 8.6pt)
  for i in range(4) {
    circle((10.35 + i * 0.2, 1.5), radius: 0.045, fill: red, stroke: none)
  }
})

// ============================================================
// 图 1.2 预应力混凝土结构类型
// ============================================================
#let fig_1_2() = canvas({
  // ---------- (a) 先张法 ----------
  let beam(x, y, w: 3.2, h: 0.32, deflect: 0) = {
    line((x, y), (x + w * 0.5, y + deflect), (x + w, y), stroke: 0.8pt + ink)
    // 顶面与底面（可弯曲）
    line((x, y + h), (x + w * 0.5, y + h + deflect), (x + w, y + h), stroke: 0.8pt + ink)
    line((x, y), (x, y + h), stroke: 0.8pt + ink)
    line((x + w, y), (x + w, y + h), stroke: 0.8pt + ink)
    // 内部骨料点
    for i in range(7) {
      circle((x + 0.25 + i * 0.42, y + 0.12 + (if i > 1 and i < 5 { deflect } else { 0 })), radius: 0.025, fill: luma(60), stroke: none)
    }
    // 预应力筋
    line((x - 0.12, y + 0.22), (x + w * 0.5, y + 0.22 + deflect), (x + w + 0.12, y + 0.22), stroke: 1.5pt + blue)
    none
  }
  // 台座
  let pedestal(x) = {
    rect((x, 1.65), (x + 0.22, 2.55), stroke: 0.7pt + luma(120), fill: palegray)
    rect((x, 1.65), (x + 0.22, 1.8), stroke: 0.7pt + luma(120), fill: luma(190))
    none
  }
  pedestal(-0.05)
  pedestal(3.55)
  line((-0.05, 1.65), (3.77, 1.65), stroke: 0.8pt + luma(120))
  // 第 1 步：张拉钢筋
  beam(0.05, 2.0, deflect: 0)
  t(1.95, 2.98, [张拉钢筋], size: 8.2pt)
  arr((2.05, 2.85), (2.9, 2.3), thick: 0.55pt)
  t(0.68, 2.55, [张拉台座], size: 8.2pt)
  arr((0.5, 2.42), (0.2, 2.1), thick: 0.55pt)
  // 第 2 步：浇筑混凝土
  beam(0.05, 1.15, deflect: 0)
  t(1.65, 0.95, [混凝土梁], size: 8.2pt)
  arr((1.65, 1.08), (1.15, 1.24), thick: 0.55pt)
  // 临时锚具标注
  t(3.35, 1.68, [临时锚具], size: 8.2pt)
  arr((3.4, 1.55), (3.4, 1.42), thick: 0.55pt)
  rect((3.45, 1.3), (3.68, 1.48), stroke: 0.6pt + ink, fill: luma(210))
  // 第 3 步：释放张拉力（起拱）
  let x = 0.05; let y = 0.28; let w = 3.2; let h = 0.32; let df = 0.16
  line((x, y), (x + w * 0.5, y + df), (x + w, y), stroke: 0.8pt + ink)
  line((x, y + h), (x + w * 0.5, y + h + df), (x + w, y + h), stroke: 0.8pt + ink)
  line((x, y), (x, y + h), stroke: 0.8pt + ink)
  line((x + w, y), (x + w, y + h), stroke: 0.8pt + ink)
  line((x - 0.12, y + 0.22), (x + w * 0.5, y + 0.22 + df), (x + w + 0.12, y + 0.22), stroke: 1.5pt + blue)
  t(1.65, 0.02, [释放张拉力], size: 8.2pt)
  t(1.65, -0.35, [(a) 先张法], size: 9.2pt)

  // ---------- (b) 后张法 ----------
  let bx = 4.85; let bw = 3.15; let bh = 0.34
  // 第 1 步：浇筑混凝土并预留孔道
  rect((bx, 2.0), (bx + bw, 2.0 + bh), stroke: 0.8pt + ink, fill: none)
  for i in range(8) {
    circle((bx + 0.22 + i * 0.37, 2.13 + calc.rem(i, 2) * 0.09), radius: 0.022, fill: luma(70), stroke: none)
  }
  // 预留孔道
  line((bx - 0.08, 2.17), (bx + bw + 0.08, 2.17), stroke: (paint: blue, thickness: 0.7pt, dash: "dashed"))
  t(bx + 1.0, 2.78, [预留孔道], size: 8.2pt)
  arr((bx + 1.0, 2.65), (bx + 0.7, 2.22), thick: 0.55pt)
  // 锚具
  rect((bx - 0.12, 2.1), (bx + 0.05, 2.28), stroke: 0.6pt + ink, fill: luma(210))
  rect((bx + bw - 0.05, 2.1), (bx + bw + 0.12, 2.28), stroke: 0.6pt + ink, fill: luma(210))
  t(bx + bw - 0.25, 2.6, [锚具], size: 8.2pt)
  // 第 2 步：张拉预应力筋
  rect((bx, 1.08), (bx + bw, 1.08 + bh), stroke: 0.8pt + ink, fill: none)
  for i in range(8) {
    circle((bx + 0.22 + i * 0.37, 1.21 + calc.rem(i, 2) * 0.09), radius: 0.022, fill: luma(70), stroke: none)
  }
  line((bx - 0.12, 1.25), (bx + bw + 0.12, 1.25), stroke: 1.4pt + blue)
  rect((bx - 0.12, 1.18), (bx + 0.05, 1.36), stroke: 0.6pt + ink, fill: luma(210))
  rect((bx + bw - 0.05, 1.18), (bx + bw + 0.12, 1.36), stroke: 0.6pt + ink, fill: luma(210))
  // 张拉千斤顶箭头
  arr((bx + bw + 0.6, 1.27), (bx + bw + 0.2, 1.27), thick: 0.8pt)
  t(bx + 1.65, 0.85, [张拉预应力筋], size: 8.2pt)
  arr((bx + 1.65, 0.98), (bx + bw * 0.72, 1.22), thick: 0.55pt)
  // 第 3 步：压力水浆注入
  rect((bx, 0.22), (bx + bw, 0.22 + bh), stroke: 0.8pt + ink, fill: none)
  for i in range(8) {
    circle((bx + 0.22 + i * 0.37, 0.35 + calc.rem(i, 2) * 0.09), radius: 0.022, fill: luma(70), stroke: none)
  }
  line((bx - 0.12, 0.39), (bx + bw + 0.12, 0.39), stroke: 1.4pt + blue)
  rect((bx - 0.12, 0.32), (bx + 0.05, 0.5), stroke: 0.6pt + ink, fill: luma(210))
  rect((bx + bw - 0.05, 0.32), (bx + bw + 0.12, 0.5), stroke: 0.6pt + ink, fill: luma(210))
  t(bx + 1.65, -0.02, [压力水浆注入], size: 8.2pt)
  t(bx + 1.65, -0.35, [(b) 后张法], size: 9.2pt)
})

// ============================================================
// 图 1.4 电化学腐蚀机理示意图
// ============================================================
#let fig_1_4() = canvas({
  // 混凝土外框上下边界
  line((0, 0.15), (13.2, 0.15), stroke: 0.9pt + ink)
  line((0, 4.15), (13.2, 4.15), stroke: 0.9pt + ink)
  // 混凝土上下区域
  rect((0, 2.35), (13.2, 4.15), stroke: none, fill: palegray)
  rect((0, 0.15), (13.2, 1.9), stroke: none, fill: palegray)
  // 钢绞线（中间灰色带）
  rect((0, 1.9), (13.2, 2.35), stroke: none, fill: luma(205))
  line((0, 1.9), (13.2, 1.9), stroke: 0.6pt + luma(120))
  line((0, 2.35), (13.2, 2.35), stroke: 0.6pt + luma(120))
  // 顶部侵入箭头
  for i in range(7) {
    let x = 0.9 + i * 1.85
    arr((x, 4.75), (x, 4.2), thick: 0.8pt)
  }
  t(6.6, 4.95, [$"CO"_2$、$"O"_2$、$"Cl"^-$], size: 8.6pt)
  t(11.3, 4.5, [混凝土], size: 8.4pt)
  // 混凝土内向下虚线
  line((2.8, 4.0), (2.8, 3.1), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"), mark: (end: (symbol: ">", fill: ink)))
  t(3.0, 3.62, [$"CO"_2$、$"Cl"^-$], size: 8.2pt, anchor: "west")
  line((9.3, 4.0), (9.3, 3.1), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"), mark: (end: (symbol: ">", fill: ink)))
  t(9.45, 3.62, [$"O"_2$], size: 8.2pt, anchor: "west")
  // 阳极凹坑
  // 用白色半圆表示凹坑
  arc((4.4, 1.95), start: 180deg, stop: 360deg, radius: 0.28, stroke: (paint: ink, thickness: 0.8pt))
  t(4.0, 2.62, [阳极], size: 8.4pt)
  t(4.55, 3.02, [$"Fe" = "Fe"^(2+) + 2 e^-$], size: 8.2pt)
  t(2.1, 2.95, [腐蚀产物], size: 8.2pt)
  line((2.75, 2.85), (4.3, 2.5), thick: 0.55pt)
  // 阴极
  t(9.3, 2.62, [阴极], size: 8.4pt)
  t(9.55, 3.02, [$0.5 "O"_2 + "H"_2"O" + 2 e^- = 2 "OH"^-$], size: 8.2pt)
  // 电子由阳极流向阴极
  arr((5.6, 2.13), (7.3, 2.13), thick: 0.8pt)
  t(6.5, 2.42, [$2 e^-$], size: 8.6pt)
  // 钝化膜标注
  t(11.6, 1.5, [钝化膜], size: 8.2pt)
  line((10.3, 1.45), (9.2, 1.88), thick: 0.55pt)
  t(12.1, 0.45, [混凝土], size: 8.4pt)
  // 下方反应
  t(4.2, 1.25, [$"Fe"^(2+) + 2 "OH"^- = "Fe"("OH")_2$], size: 8.2pt)
  t(6.8, 0.65, [$2 "OH"^-$], size: 8.4pt)
  // 弯曲箭头表示 OH- 迁移
  line((7.4, 0.75), (5.9, 1.05), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((5.9, 1.05), (5.2, 1.05), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
})

// ============================================================
// 图 1.5 应力腐蚀机理示意图
// ============================================================
#let fig_1_5() = canvas({
  // 钝化膜（方框）与中央裂纹缺口
  line((0.4, 2.9), (5.4, 2.9), (5.4, 2.0), (5.75, 1.45), (5.55, 0.55), (6.35, 0.55), (6.15, 1.45), (6.5, 2.0), (6.5, 2.9), (11.5, 2.9), stroke: 0.9pt + ink)
  line((0.4, 0.55), (5.55, 0.55), stroke: 0.9pt + ink)
  line((6.35, 0.55), (11.5, 0.55), stroke: 0.9pt + ink)
  line((0.4, 0.55), (0.4, 2.9), stroke: 0.9pt + ink)
  line((11.5, 0.55), (11.5, 2.9), stroke: 0.9pt + ink)
  t(2.3, 3.25, [钝化膜], size: 8.4pt)
  line((2.35, 3.12), (2.35, 2.92), thick: 0.55pt)
  // 阳极与阴极
  t(4.2, 1.95, [阳极], size: 8.4pt)
  t(8.4, 2.3, [阴极], size: 8.4pt)
  t(4.9, 0.15, [$"M" -> "M"^+ + e^-$], size: 8.2pt)
  t(8.9, 2.62, [$"H"^+ + e^- -> "H"$], size: 8.2pt)
  // 裂纹处箭头 / 电子
  line((6.7, 1.35), (7.7, 1.55), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  t(7.65, 1.15, [$e^-$], size: 8.2pt)
  // 两侧拉应力
  arr((0.15, 1.65), (-0.55, 1.65), thick: 0.9pt)
  t(-0.7, 1.65, [$sigma$], size: 9pt)
  arr((11.75, 1.65), (12.45, 1.65), thick: 0.9pt)
  t(12.65, 1.65, [$sigma$], size: 9pt)
  // 两侧折断符号
  line((0.4, 1.45), (0.25, 1.68), (0.4, 1.85), stroke: 0.8pt + ink)
  line((11.5, 1.45), (11.65, 1.68), (11.5, 1.85), stroke: 0.8pt + ink)
})

// ============================================================
// 图 2.6 截面轮廓与钢丝编号
// ============================================================
#let fig_2_6() = canvas({
  // 外包圆
  circle((2.0, 2.0), radius: 1.75, stroke: 0.5pt + luma(160), fill: none)
  // 中心丝
  circle((2.0, 2.0), radius: 0.85, stroke: 0.9pt + ink, fill: palegray)
  t(2.0, 2.0, [7], size: 9pt)
  // 外围六根丝
  let pos = ((2.0, 3.2), (3.04, 2.6), (3.04, 1.4), (2.0, 0.8), (0.96, 1.4), (0.96, 2.6))
  for (i, p) in pos.enumerate() {
    circle(p, radius: 0.62, stroke: 0.9pt + ink, fill: luma(245))
    t(p.at(0), p.at(1), [#(i + 1)], size: 9pt)
  }
})

// ============================================================
// 图 2.7 相同腐蚀损失下不同损失截面的突变程度
// ============================================================
#let fig_2_7() = canvas({
  // 左：突变剧烈——深而窄的 V 形蚀坑（与右图损失面积近似相等）
  let (cx, cy, r) = (1.55, 1.55, 1.15)
  let a1 = 78deg
  let a2 = 102deg
  let pts = ()
  for k in range(0, 69) {
    let a = a1 - k * 5deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  pts.push((cx, cy + 0.12))
  line(..pts, close: true, fill: palegray, stroke: 0.9pt + ink)
  arr((3.25, 2.38), (1.72, 2.16), thick: 0.6pt)
  t(3.35, 2.38, [突变剧烈], size: 8.4pt, anchor: "west")

  // 右：突变平缓——浅而宽的弧形蚀坑（损失面积与左图近似相等）
  let (cx2, cy2, r2) = (6.35, 1.55, 1.15)
  let b1 = 52deg
  let b2 = 128deg
  let pts2 = ()
  for k in range(0, 53) {
    let a = b1 - k * 5deg
    pts2.push((cx2 + r2 * calc.cos(a), cy2 + r2 * calc.sin(a)))
  }
  let xl = cx2 + r2 * calc.cos(b2)
  let xr = cx2 + r2 * calc.cos(b1)
  let yt = cy2 + r2 * calc.sin(b1)
  let depth = 0.22
  for k in range(0, 21) {
    let u = k / 20
    let x = xl + (xr - xl) * u
    let y = yt - depth * 4 * u * (1 - u)
    pts2.push((x, y))
  }
  line(..pts2, close: true, fill: palegray, stroke: 0.9pt + ink)
  arr((8.25, 2.64), (6.98, 2.36), thick: 0.6pt)
  t(8.35, 2.64, [突变平缓], size: 8.4pt, anchor: "west")
})


// ============================================================
// 图 3.15 预应力混凝土中应力分布示意图
// ============================================================
#let fig_3_15() = canvas({
  // 三维混凝土块：正面与顶面/右侧面
  line((0.3, 0.4), (5.0, 0.4), (5.0, 4.6), (0.3, 4.6), close: true, stroke: 0.9pt + ink, fill: palegray)
  line((0.3, 4.6), (2.1, 5.6), (6.8, 5.6), (5.0, 4.6), stroke: 0.9pt + ink, fill: luma(245))
  line((5.0, 0.4), (6.8, 1.4), (6.8, 5.6), stroke: 0.9pt + ink, fill: luma(238))
  // 钢绞线带（正面）
  line((2.35, 2.05), (5.0, 2.05), (5.0, 3.25), (2.35, 3.25), close: true, stroke: 0.8pt + ink, fill: luma(205))
  t(3.75, 2.65, [预应力钢绞线], size: 8.2pt)
  // 7 丝截面（左侧倾斜视图简化为圆组）
  let cx=1.65; let cy=2.6
  circle((cx, cy), radius: 0.42, fill: luma(210), stroke: 0.7pt + ink)
  for ang in (0deg, 60deg, 120deg, 180deg, 240deg, 300deg) {
    let p=(cx + 0.55*calc.cos(ang), cy + 0.55*calc.sin(ang))
    circle(p, radius: 0.36, fill: luma(200), stroke: 0.7pt + ink)
  }
  // 锈蚀产物与裂缝
  arc((cx, cy), start: 200deg, stop: 340deg, radius: 0.9, stroke: 1.3pt + red, fill: red, close: true)
  line((cx - 0.2, cy + 0.85), (cx - 1.4, cy + 0.85), stroke: 0.9pt + ink)
  line((cx - 1.4, cy + 0.85), (cx - 1.9, cy + 1.0), stroke: 0.9pt + ink)
  t(0.9, cy + 1.15, [裂缝], size: 8.2pt)
  t(0.95, 1.1, [锈蚀产物], size: 8.2pt)
  line((1.35, 1.25), (cx - 0.5, cy - 0.6), thick: 0.5pt)
  // 拉应力箭头
  for i in range(5) {
    let yy = 1.35 + i * 0.55
    arr((4.9, yy), (4.45, yy), col: blue, thick: 0.6pt)
  }
  t(4.45, 4.3, [拉应力], size: 8.2pt)
  line((4.55, 4.2), (4.75, 3.7), thick: 0.5pt)
  // 顶面/右侧预应力箭头 P
  for i in range(4) {
    arr((0.7 + i * 1.1, 4.65), (1.3 + i * 1.1, 5.05), col: blue, thick: 0.7pt)
  }
  for i in range(4) {
    let x = 5.9; let y = 2.0 + i * 0.7
    arr((x, y+0.1), (x+0.5, y+0.4), col: blue, thick: 0.7pt)
  }
  t(7.05, 3.4, [$P$], size: 9.5pt)
})

// ============================================================
// 图 3.16 钢绞线—混凝土界面变形
// ============================================================
#let fig_3_16() = canvas({
  // 外边界与未开裂区
  circle((3.6, 3.3), radius: 3.0, stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"), fill: none)
  circle((3.6, 3.3), radius: 2.3, stroke: 1.1pt + blue, fill: none)
  // 中心丝与外围六丝
  circle((3.6, 3.3), radius: 0.52, fill: luma(200), stroke: 0.7pt + ink)
  for ang in (90deg, 30deg, -30deg, -90deg, -150deg, 150deg) {
    let p=(3.6 + 0.86*calc.cos(ang), 3.3 + 0.86*calc.sin(ang))
    circle(p, radius: 0.58, fill: luma(210), stroke: 0.7pt + ink)
    circle(p, radius: 0.72, stroke: 1.6pt + red, fill: none)
  }
  // 内部裂缝
  line((2.35, 4.0), (1.8, 4.55), stroke: 1.0pt + red)
  line((2.35, 4.0), (1.55, 3.9), stroke: 1.0pt + red)
  t(1.75, 4.95, [内部裂缝], size: 8.0pt)
  // 标注
  arr((3.6, 3.3), (3.6, 2.75), thick: 0.5pt)
  t(3.75, 2.95, [$R_0$], size: 8.4pt)
  arr((3.6, 3.3), (4.3, 4.0), thick: 0.5pt)
  t(4.15, 4.2, [$R_rho$], size: 8.4pt)
  arr((3.6, 3.3), (2.5, 3.9), thick: 0.5pt)
  t(2.75, 4.15, [$R_t$], size: 8.4pt)
  arr((3.6, 3.3), (1.4, 2.1), thick: 0.5pt)
  t(1.9, 2.05, [$R_u$], size: 8.4pt)
  arr((3.6, 3.3), (6.2, 2.0), thick: 0.5pt)
  t(5.6, 2.45, [$R_c$], size: 8.4pt)
  // 膨胀压力
  arr((5.85, 3.95), (5.0, 3.75), thick: 0.7pt)
  t(6.15, 4.15, [$P_u$], size: 8.6pt)
  t(3.6, 1.35, [开裂区], size: 8.6pt)
  t(3.6, 0.45, [未开裂区], size: 8.6pt)
  // 骨料小三角
  for p in ((1.0, 4.6), (5.9, 5.2), (1.1, 1.6), (6.1, 1.2), (5.5, 0.9)) {
    line(p, (p.at(0)+0.14, p.at(1)+0.02), (p.at(0)+0.07, p.at(1)+0.16), close: true, stroke: 0.4pt + luma(110))
  }
})

// ============================================================
// 图 3.17 裂缝扩展至混凝土表面
// ============================================================
#let fig_3_17() = canvas({
  rect((0.4, 0.4), (6.4, 5.9), stroke: 0.8pt + ink, fill: luma(246))
  // 中心丝与外围六丝
  circle((3.2, 3.0), radius: 0.5, fill: luma(200), stroke: 0.7pt + ink)
  for ang in (90deg, 30deg, -30deg, -90deg, -150deg, 150deg) {
    let p=(3.2 + 0.84*calc.cos(ang), 3.0 + 0.84*calc.sin(ang))
    circle(p, radius: 0.56, fill: luma(210), stroke: 0.7pt + ink)
    circle(p, radius: 0.7, stroke: 1.5pt + red, fill: none)
  }
  // 顶部楔形裂缝 + 锈蚀产物
  line((2.95, 4.35), (2.95, 5.85), stroke: 0.8pt + ink)
  line((3.55, 4.35), (3.75, 5.85), stroke: 0.8pt + ink)
  line((2.98, 4.45), (3.08, 5.55), (3.5, 5.55), (3.55, 4.45), close: true, fill: red, stroke: none)
  t(1.75, 5.05, [锈蚀产物], size: 8.2pt)
  line((2.55, 4.95), (3.02, 5.0), thick: 0.5pt)
  // 裂缝宽度标注
  line((3.05, 5.97), (2.95, 5.97), thick: 0.5pt)
  line((3.62, 5.97), (3.72, 5.97), thick: 0.5pt)
  arr((3.05, 5.97), (3.35, 5.97), thick: 0.5pt)
  arr((3.62, 5.97), (3.32, 5.97), thick: 0.5pt)
  t(3.75, 5.9, [$w$], size: 8.6pt)
  // 标注
  arr((3.2, 3.0), (3.2, 2.52), thick: 0.5pt)
  t(3.35, 2.7, [$R_0$], size: 8.2pt)
  arr((3.2, 3.0), (4.05, 3.65), thick: 0.5pt)
  t(3.8, 3.85, [$R_rho$], size: 8.2pt)
  arr((3.2, 3.0), (2.85, 1.95), thick: 0.5pt)
  t(3.0, 1.95, [$R_t$], size: 8.2pt)
  // 内部裂缝
  line((4.6, 2.35), (5.2, 1.75), stroke: 1.0pt + red)
  line((4.6, 2.35), (5.0, 2.15), stroke: 1.0pt + red)
  t(4.75, 1.35, [内部裂缝], size: 8.2pt)
  t(2.4, 0.85, [混凝土], size: 8.6pt)
})

// ============================================================
// 图 3.19 钢绞线的空间螺旋性
// ============================================================
#let fig_3_19() = canvas({
  // (a) 捻距示意：中心直线 + 螺旋线
  for i in range(4) {
    let y = 0.8 + i * 0.55
    line((0.2, y), (5.0, y), stroke: (paint: luma(130), thickness: 0.7pt, dash: "dashed"))
  }
  // 中心丝
  line((0.2, 1.45), (5.0, 1.45), stroke: 1.6pt + luma(120))
  // 螺旋线投影（正弦波）
  let pts = range(0, 51).map(i => {
    let x = 0.2 + i * 0.096
    (x, 1.45 + 0.62 * calc.sin((x - 0.2) / 4.8 * 2 * calc.pi))
  })
  line(..pts, stroke: 1.0pt + red)
  // 捻距标注
  line((0.2, 0.35), (0.2, 2.7), thick: 0.5pt)
  line((5.0, 0.35), (5.0, 2.7), thick: 0.5pt)
  arr((0.2, 0.5), (5.0, 0.5), thick: 0.5pt)
  arr((5.0, 0.5), (0.2, 0.5), thick: 0.5pt)
  t(2.6, 0.2, [$L_D$], size: 9pt)
  t(2.6, 2.95, [(a) 捻距], size: 8.6pt)
  // (b) 截面旋转
  circle((7.6, 1.75), radius: 1.25, stroke: 0.8pt + ink, fill: luma(240))
  circle((7.6, 1.75), radius: 0.45, stroke: 0.7pt + ink, fill: luma(200))
  let p0=(7.6, 3.0)
  circle(p0, radius: 0.38, stroke: 0.7pt + ink, fill: luma(215))
  t(6.85, 3.4, [$O$], size: 8.4pt)
  line((7.6, 1.75), (8.6, 2.55), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"), mark: (end: (symbol: ">", fill: blue)))
  arc((7.6, 1.75), start: 30deg, stop: 100deg, radius: 1.55, stroke: 0.7pt + blue)
  t(8.8, 2.25, [$theta$], size: 8.6pt)
  t(7.6, 2.95, [外丝 $O_1$], size: 7.8pt)
  t(7.6, 0.2, [(b) 横截面], size: 8.6pt)
})

// ============================================================
// 图 3.20 腐蚀膨胀模式
// ============================================================
#let fig_3_20() = canvas({
  // (a) 单根外丝
  circle((1.5, 0.95), radius: 1.0, stroke: 0.8pt + ink, fill: luma(205))
  circle((1.5, 0.95), radius: 0.11, fill: ink, stroke: none)
  t(1.5, 2.08, [$r_0$], size: 8.4pt)
  t(1.5, -0.78, [(a) 单根外丝], size: 8.6pt)

  // (b) 按式 (3.28)–(3.30) 的几何：r0 = 1，rc = 1.35，两圆圆心均在径向轴上，
  // 切线 OA 与径向轴成 30°（斜率 1/√3），分别切小圆于 x = 1.5 r0、切大圆于 x = 1.5 rc。
  let ox = 3.05
  let cy = 0.95
  let r0 = 1.0
  let rc = 1.35
  let x0 = ox + 2 * r0
  let xc = ox + 2 * rc
  let x1 = ox + 1.5 * r0
  let x2 = ox + 1.5 * rc
  let x3 = ox + 3 * r0
  let x4 = ox + 3 * rc

  // 径向轴（O 为钢绞线中心）
  line((ox, cy), (ox + 4.42, cy), stroke: 0.5pt + luma(120))

  // S1：切线 OA 与小圆上弧之间的狭长区域
  let s1 = ()
  let n = 24
  for k in range(0, n + 1) {
    let x = x1 + (x2 - x1) * k / n
    s1.push((x, cy + (x - ox) / calc.sqrt(3)))
  }
  for k in range(0, n + 1) {
    let x = x2 - (x2 - x1) * k / n
    s1.push((x, cy + calc.sqrt(r0 * r0 - (x - x0) * (x - x0))))
  }
  line(..s1, close: true, fill: rgb("#f3cbb4"), stroke: none)

  // S2：大圆与小圆之间（x≥1.5rc）以及大圆右侧到 x=3rc 的增量区域
  let s2 = ()
  for k in range(0, 41) {
    let x = x2 + (x4 - x2) * k / 40
    s2.push((x, cy + calc.sqrt(calc.max(0, rc * rc - (x - xc) * (x - xc)))))
  }
  line((x4, cy), (x3, cy), stroke: none)
  s2.push((x4, cy))
  s2.push((x3, cy))
  for k in range(1, 21) {
    let x = x3 - (x3 - x2) * k / 20
    s2.push((x, cy + calc.sqrt(r0 * r0 - (x - x0) * (x - x0))))
  }
  line(..s2, close: true, fill: rgb("#f3cbb4"), stroke: none)

  // 小圆（原外丝）与大圆（含腐蚀产物外丝）
  circle((x0, cy), radius: r0, stroke: 0.8pt + ink, fill: luma(215))
  circle((xc, cy), radius: rc, stroke: 0.8pt + ink, fill: none)
  circle((x0, cy), radius: 0.09, fill: ink, stroke: none)
  circle((xc, cy), radius: 0.09, fill: ink, stroke: none)

  // 切线 OA（虚线）
  let A = (x2, cy + (x2 - ox) / calc.sqrt(3))
  line((ox, cy), A, stroke: (paint: red, thickness: 0.75pt, dash: "dashed"))
  circle((ox, cy), radius: 0.08, fill: ink, stroke: none)
  t(ox - 0.16, cy - 0.08, [$O$], size: 8.2pt, anchor: "east")
  t(A.at(0) + 0.12, A.at(1) + 0.08, [$A$], size: 8.2pt, anchor: "west")

  // 半径标注
  t(x0 - 0.55, cy - 0.28, [$r_0$], size: 8.2pt)
  t(xc + 0.85, cy - 0.28, [$r_c$], size: 8.2pt)

  // S1、S2 标注
  t(4.35, 2.34, [$S_1$], size: 8.6pt, fill: red)
  line((4.52, 2.26), (4.82, 1.97), stroke: 0.5pt + red)
  t(6.78, 1.46, [$S_2$], size: 8.6pt, fill: red)
  t(5.15, -0.78, [(b) 腐蚀产物增量面积], size: 8.6pt)
})

