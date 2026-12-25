// 图 5.1 密度依赖种群增长的简单模型（N_t 与 R_t 反馈环 + 两幅诊断图）
// 原图 1376×1076 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 1076
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// 确定性伪随机折线（左侧 N_t 时间序列）
#let nseries = {
  let arr = ()
  for k in range(44) {
    let t = k * 0.95
    let v = 100 + 18 * calc.sin(k * 1.37) + 12 * calc.sin(k * 2.51 + 0.7) + 8 * calc.sin(k * 4.1)
    arr.push((t, v))
  }
  arr
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------------- 顶部反馈环 ----------------
  let nx = 728
  let ny1 = 205
  let ny2 = 430
  let rr = 105

  // 两个圆
  draw.circle(P(nx, ny1), radius: rr * u, fill: white, stroke: 3.4pt + rgb("#111111"))
  draw.circle(P(nx, ny2), radius: rr * u, fill: white, stroke: 3.4pt + rgb("#111111"))
  draw.content(P(nx, ny1), anchor: "center", text(size: 18.0pt)[N#sub[t]])
  draw.content(P(nx, ny2), anchor: "center", text(size: 18.0pt)[R#sub[t]])

  // 蓝色弧形箭头（左右两侧，自 N_t 向 R_t）
  let blue = rgb("#6E95D0")
  // 左侧弧：从 N 左侧向下弯到 R 左侧
  let arcL = ()
  for k in range(21) {
    let t = (190 - 100 * k / 20) * 1deg   // 角度（屏幕 y 向下）
    arcL.push(P(nx - 20 + 150 * calc.cos(t), (ny1 + ny2) / 2 - 30 + 185 * calc.sin(t) * 0.0 + (ny2 - ny1) / 2 * (1 - calc.cos((k / 20) * 1deg * 180))))
  }
  // 直接构造两条平滑曲线（参数方程）
  // 左：自 (nx-125, ny1+10) 向下外凸至 (nx-125, ny2-10)
  let quad(p0, pc, p1) = {
    let out = ()
    for k in range(21) {
      let t = k / 20
      let x = (1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * pc.at(0) + t * t * p1.at(0)
      let y = (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * pc.at(1) + t * t * p1.at(1)
      out.push(P(x, y))
    }
    out
  }
  let lcurve = quad((nx - 105, ny1 + 60), (nx - 165, (ny1 + ny2) / 2), (nx - 105, ny2 - 20))
  draw.line(..lcurve, stroke: 10pt + blue)
  draw.line(P(nx - 135, ny2 - 85), P(nx - 105, ny2 - 20), stroke: 10pt + blue,
    mark: (end: "stealth", fill: blue, scale: 1.4))
  let rcurve = quad((nx + 105, ny1 + 60), (nx + 165, (ny1 + ny2) / 2), (nx + 105, ny2 - 20))
  draw.line(..rcurve, stroke: 10pt + blue)
  draw.line(P(nx + 135, ny2 - 85), P(nx + 105, ny2 - 20), stroke: 10pt + blue,
    mark: (end: "stealth", fill: blue, scale: 1.4))

  // 左侧说明文字
  let ltxt = (
    "人均种群增长率",
    "每个个体对下一代的",
    "密度（N）升高而下降，",
    "简单情形所示（见",
    "当前世代个体",
    "的贡献，由下式给出：",
    "机制实现。该式中的各项代表",
    "随机和/或环境变异的贡献",
    "环境变异",
  )
  for (i, ln) in ltxt.enumerate() {
    draw.content(P(330, 130 + i * 47), anchor: "center", text(size: 12.0pt)[#ln])
  }
  // 右侧说明文字
  let rtxt = (
    "R 在很大程度上决定了",
    "贡献数量；它通常随",
    "正如负密度依赖的",
    "下文）。",
    "R 也可受前几代 N 的影响",
    "（Nt-1 等），通过“滞后”",
    "文中讨论的机制。",
    "平衡丰度（或环境容纳量",
    "K）是密度依赖",
    "关系的属性。",
  )
  for (i, ln) in rtxt.enumerate() {
    draw.content(P(1135, 108 + i * 43), anchor: "center", text(size: 11.4pt)[#ln])
  }

  // 黑色粗箭头：圆 → 下方两图
  draw.line(P(610, 512), P(460, 692), stroke: 5pt + rgb("#111111"),
    mark: (end: "stealth", fill: rgb("#111111"), scale: 1.3))
  draw.line(P(770, 555), P(880, 692), stroke: 5pt + rgb("#111111"),
    mark: (end: "stealth", fill: rgb("#111111"), scale: 1.3))

  // ---------------- 左下：N_t 时间序列 ----------------
  let ax0 = 250
  let ax1 = 680
  let ay0 = 730
  let ay1 = 980
  draw.line(P(ax0, ay0), P(ax0, ay1), stroke: 1.8pt + rgb("#222222"))
  draw.line(P(ax0, ay1), P(ax1, ay1), stroke: 1.8pt + rgb("#222222"))
  for v in (0, 50, 100, 150) {
    let y = ay1 - (ay1 - ay0) * v / 150
    draw.line(P(ax0 - 8, y), P(ax0, y), stroke: 1pt)
    draw.content(P(ax0 - 16, y), anchor: "east", text(size: 10.2pt)[#v])
  }
  for v in (0, 10, 20, 30, 40) {
    let x = ax0 + (ax1 - ax0) * v / 42
    draw.line(P(x, ay1), P(x, ay1 + 8), stroke: 1pt)
    draw.content(P(x, ay1 + 18), anchor: "north", text(size: 10.2pt)[#v])
  }
  // K = 100 虚线
  let yK = ay1 - (ay1 - ay0) * 100 / 150
  draw.line(P(ax0, yK), P(ax1, yK),
    stroke: (paint: rgb("#222222"), thickness: 1.6pt, dash: "dashed"))
  draw.content(P(ax1 + 22, yK), anchor: "center", text(size: 9.6pt)[K])
  // N_t 折线（蓝色）
  let poly = ()
  for (t, v) in nseries {
    poly.push(P(ax0 + (ax1 - ax0) * t / 42, ay1 - (ay1 - ay0) * calc.max(0, calc.min(160, v)) / 150))
  }
  draw.line(..poly, stroke: 1.8pt + rgb("#2B4C8C"))
  // 公式与轴标题
  draw.content(P(510, 650), anchor: "center",
    text(size: 13.2pt)[$ N_t = N_0 e^(R_t) + epsilon $])
  draw.content(P(80, (ay0 + ay1) / 2), anchor: "center", text(size: 14.4pt)[N#sub[t]])
  draw.content(P((ax0 + ax1) / 2, ay1 + 68), anchor: "north", text(size: 12.6pt)[世代数（t）])

  // ---------------- 右下：R_t 与 N_t 的线性关系 ----------------
  let bx0 = 860
  let bx1 = 1290
  let by0 = 710
  let by1 = 975
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 1.8pt + rgb("#222222"))
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 1.8pt + rgb("#222222"))
  // y -2..2
  for v in (-2, -1, 0, 1, 2) {
    let y = by1 - (by1 - by0) * (v + 2) / 4
    draw.line(P(bx0 - 8, y), P(bx0, y), stroke: 1pt)
    draw.content(P(bx0 - 16, y), anchor: "east", text(size: 10.2pt)[#if v == -1 { "−1" } else if v == -2 { "−2" } else { str(v) }])
  }
  for v in (0, 50, 100, 150, 200) {
    let x = bx0 + (bx1 - bx0) * v / 200
    draw.line(P(x, by1), P(x, by1 + 8), stroke: 1pt)
    draw.content(P(x, by1 + 18), anchor: "north", text(size: 10.2pt)[#v])
  }
  // y=0 虚线
  let y0 = by1 - (by1 - by0) * 2 / 4
  draw.line(P(bx0, y0), P(bx1, y0),
    stroke: (paint: rgb("#222222"), thickness: 1.4pt, dash: "dashed"))
  // 蓝色下降直线 (0,1) → (200,-1)
  draw.line(P(bx0, by1 - (by1 - by0) * 3 / 4), P(bx1, by1 - (by1 - by0) * 1 / 4),
    stroke: 2.4pt + rgb("#2B3C8C"))
  // 黑色平衡点 (100, 0) 与辅助虚线
  let xK = bx0 + (bx1 - bx0) * 100 / 200
  draw.line(P(xK, y0), P(xK, by1),
    stroke: (paint: rgb("#222222"), thickness: 1.4pt, dash: "dotted"))
  draw.circle(P(xK, y0), radius: 10 * u, fill: rgb("#111111"), stroke: none)
  // K 箭头
  draw.content(P(1000, 900), anchor: "east", text(size: 12.6pt)[K])
  draw.line(P(1010, 905), P(xK - 8, by1 - 8), stroke: 2.4pt + rgb("#222222"),
    mark: (end: "stealth", fill: rgb("#222222"), scale: 0.8))
  // 小公式
  draw.content(P(1140, 720), anchor: "center",
    text(size: 3.6pt)[$ R = f(N_t, N_(t-1), dots, N_(t-x)) + epsilon $])
  draw.content(P(800, (by0 + by1) / 2), anchor: "center", text(size: 14.4pt)[R#sub[t]])
  draw.content(P((bx0 + bx1) / 2, by1 + 72), anchor: "north", text(size: 13.8pt)[N#sub[t]])
})
