// =====================================================================
// 图 4.1 —— 有限振幅波的空间波形与不同位置处的时间波形
// 原图：figures/fig_4.1.png（1020×807 px）
//   上：空间波形 U(x)，标注局部传播速度 c₀+βU_p、c₀+½βU_p、c₀-β|U_v| 与 c₀
//   下：四个时刻/位置 (a) x=0、(b) x>0、(c) x=x̄、(d) x>x̄ 的时间波形
// 坐标沿用原图像素（左上原点，y 向下）；波形用采样折线手绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1020
#let H = 807
#let u = 15 / W // 画布宽 15 cm
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.5pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 小箭头：从 (x1,y) 到 (x2,y) 的水平方向箭头（虚线杆）
#let harrow(x1, x2, y, dash: (5pt, 3pt)) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: black, thickness: 1.1pt, dash: dash))
  draw.line(P(x2, y), P(x2 - 10, y - 4), stroke: 1.1pt)
  draw.line(P(x2, y), P(x2 - 10, y + 4), stroke: 1.1pt)
}

// 坐标轴箭头（向上/向右）
#let axis(x0, y0, x1, y1, stroke: 1.1pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.set-style(stroke: 1.1pt)

  // ================= 上幅：空间波形 U(x) =================
  // 横轴（c₀ 基线）位于 y=218
  draw.line(P(18, 218), P(625, 218), stroke: 1.1pt)
  // 横轴箭头
  draw.line(P(625, 218), P(612, 212), stroke: 1.1pt)
  draw.line(P(625, 218), P(612, 224), stroke: 1.1pt)
  draw.content(P(638, 218), text(size: 11pt)[x], anchor: "center")
  // 纵轴 U（在 x=445 处向上）
  draw.line(P(445, 218), P(445, 22), stroke: 1.1pt)
  draw.line(P(445, 22), P(439, 36), stroke: 1.1pt)
  draw.line(P(445, 22), P(451, 36), stroke: 1.1pt)
  draw.content(P(445, 12), text(size: 11pt)[U], anchor: "center")

  // 空间波形：从 (20,218) 升到波峰 (150,57)，穿零 (282,218)，波谷 (372,295)，回到 (445,218)
  let w = ()
  for i in range(0, 201) {
    let x = 20 + i * 2.13
    // 用分段正弦拼接：正半周压缩、负半周拉伸的畸变波形
    let y = if x < 282 {
      218 - 161 * calc.sin(calc.pi * (x - 20) / (282 - 20))
    } else {
      218 + 78 * calc.sin(calc.pi * (x - 282) / (445 - 282))
    }
    w.push((x, y))
  }
  pline(w, stroke: 1.8pt)

  // 局部速度虚线箭头与标注
  harrow(178, 305, 55)
  draw.content(P(202, 32), text(size: 10pt)[c#sub[0]+βU#sub[p]], anchor: "west")
  harrow(222, 355, 132)
  draw.content(P(282, 108), text(size: 10pt)[c#sub[0]+#h(1pt)½βU#sub[p]], anchor: "center")
  harrow(362, 456, 308)
  draw.content(P(420, 326), text(size: 10pt)[c#sub[0]-β|U#sub[v]|], anchor: "center")
  // c₀ 标注（三处）
  draw.content(P(65, 203), text(size: 10pt)[c#sub[0]], anchor: "center")
  draw.content(P(300, 203), text(size: 10pt)[c#sub[0]], anchor: "center")
  draw.content(P(468, 203), text(size: 10pt)[c#sub[0]], anchor: "center")
  // 右上角刻度小竖线
  draw.line(P(445, 203), P(445, 233), stroke: 1pt)

  draw.content(P(130, 285), text(size: 11pt, weight: "bold")[空间波形], anchor: "center")

  // ================= 下幅：四个时刻的时间波形 =================
  // 各子图纵向轴 x 位置、横向基线 y=595
  let bases = (18, 270, 520, 772)
  let labels = ("(a) x = 0", "(b) x > 0", "(c) x = x̄", "(d) x > x̄")
  for (k, bx) in bases.enumerate() {
    // 纵轴 U
    draw.line(P(bx, 595), P(bx, 378), stroke: 1.1pt)
    draw.line(P(bx, 378), P(bx - 6, 392), stroke: 1.1pt)
    draw.line(P(bx, 378), P(bx + 6, 392), stroke: 1.1pt)
    // 横轴 t/τ
    draw.line(P(bx, 595), P(bx + 250, 595), stroke: 1.1pt)
    draw.line(P(bx + 250, 595), P(bx + 236, 589), stroke: 1.1pt)
    draw.line(P(bx + 250, 595), P(bx + 236, 601), stroke: 1.1pt)
    draw.content(P(bx + 262, 588), text(size: 11pt)[#(if k == 0 {"t"} else {"τ"})], anchor: "center")
  }
  draw.content(P(22, 382), text(size: 11pt)[U], anchor: "west")

  // (a) x=0：正弦（先波谷后波峰）
  let c1 = ()
  for i in range(0, 121) {
    let x = 20 + i * 2.0
    let th = 2 * calc.pi * (x - 20) / 228
    c1.push((x, 595 - 128 * calc.sin(th)))
  }
  pline(c1, stroke: 1.7pt)

  // (b) x>0：已有轻微畸变的正弦
  let c2 = ()
  for i in range(0, 121) {
    let x = 272 + i * 2.0
    let th = 2 * calc.pi * (x - 272) / 228
    let xx = x + 10 * calc.sin(2 * th)
    c2.push((xx, 595 - 132 * (calc.sin(th) + 0.08 * calc.sin(2 * th))))
  }
  pline(c2, stroke: 1.7pt)
  draw.content(P(372, 648), text(size: 10pt)[τ = t - x/c#sub[0]], anchor: "center")

  // (c) x=x̄：前沿近似垂直的激波（陡化）
  let c3 = ()
  for i in range(0, 121) {
    let x = 522 + i * 2.0
    let th = 2 * calc.pi * (x - 522) / 228
    let xx = x + 26 * calc.sin(2 * th) - 6 * calc.sin(3 * th)
    c3.push((xx, 595 - 132 * calc.sin(th) * (1 + 0.04 * calc.cos(th))))
  }
  pline(c3, stroke: 1.7pt)

  // (d) x>x̄：多值回卷波形（参数化含折叠）
  let c4 = ()
  for i in range(0, 161) {
    let th = -0.15 + i * 2 * calc.pi * 1.03 / 160
    let xx = 774 + 228 * (th + 0.15) / (2 * calc.pi) + 60 * calc.sin(2 * th) - 14 * calc.cos(2 * th) + 14
    c4.push((xx, 595 - 130 * calc.sin(th) * (1 + 0.05 * calc.cos(th))))
  }
  pline(c4, stroke: 1.7pt)

  // 子图编号
  for (k, lab) in labels.enumerate() {
    let cx = bases.at(k) + 112
    draw.content(P(cx, 742), text(size: 11.5pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(138, 782), text(size: 11.5pt, weight: "bold")[时间波形], anchor: "center")
})
