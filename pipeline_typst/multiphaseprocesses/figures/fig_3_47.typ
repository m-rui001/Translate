// =====================================================================
// 图 3.47 —— 连续反应/低聚反应机理示意图与对应的速率方程
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_47.png（1061×132 px）
//
// 左侧：A ⇌ X1 ⇌ X2 ⇌ … ⇌ X_{k-1} ⇌ P 的连续可逆反应链，
//       首尾两步带自催化/支路弧形箭头（B、C 旁路），并标注各步净速率 r_A、r_i、r_P；
// 右侧：三行速率方程（r_A、r_i、r_P）及指标范围 i = 1, …, k−1。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1061
#let H = 132
#let u = 21 / W // 21 cm 宽
#set page(width: 21cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// 线条样式
#let c-ink = rgb("#111111")
#let lw = stroke(paint: c-ink, thickness: 1.0pt)
#let aw = stroke(paint: c-ink, thickness: 0.9pt) // 弧形箭头细线

// 化学式文字样式（Times 斜体变量 + 正体下标字母）
#let chem(body) = text(size: 13pt, fill: c-ink, body)

// ---------------------------------------------------------------------
// 双向平衡箭头 helper：`x0 → x1` 水平，`y` 为箭头对中线
//   上箭头向右、下箭头向左，均画成开口箭头（与原图一致）
// ---------------------------------------------------------------------
#let eq-arrows(x0, x1, y) = {
  let dy = 4.2
  let hl = 9   // 箭头头部长度
  let hw = 4.5 // 箭头头部半高
  // 上：向右
  draw.line(P(x0, y - dy), P(x1, y - dy), stroke: lw)
  draw.line(P(x1 - hl, y - dy - hw), P(x1, y - dy), P(x1 - hl, y - dy + hw), stroke: lw)
  // 下：向左
  draw.line(P(x1, y + dy), P(x0, y + dy), stroke: lw)
  draw.line(P(x0 + hl, y + dy - hw), P(x0, y + dy), P(x0 + hl, y + dy + hw), stroke: lw)
}

// 二次贝塞尔曲线采样 + 端点箭头（弧形箭头）
#let qarrow(p0, p1, p2, head: 7, tail-len: 7) = {
  let n = 20
  let pts = ()
  for i in range(n + 1) {
    let t = i / n
    let mt = 1 - t
    let x = mt * mt * p0.at(0) + 2 * mt * t * p1.at(0) + t * t * p2.at(0)
    let y = mt * mt * p0.at(1) + 2 * mt * t * p1.at(1) + t * t * p2.at(1)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: aw)
  // 在终点处按末段方向画箭头两翼（head=0 时仅画弧线）
  if head > 0 {
    let e = p2
    let q = (p2.at(0) - p1.at(0), p2.at(1) - p1.at(1))
    let len = calc.sqrt(q.at(0) * q.at(0) + q.at(1) * q.at(1))
    let ux = q.at(0) / len
    let uy = q.at(1) / len
    let hx = e.at(0) - ux * head
    let hy = e.at(1) - uy * head
    let nx = -uy
    let ny = ux
    draw.line(P(e.at(0), e.at(1)), P(hx + nx * 3.6, hy + ny * 3.6), stroke: aw)
    draw.line(P(e.at(0), e.at(1)), P(hx - nx * 3.6, hy - ny * 3.6), stroke: aw)
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左侧：反应链示意图 =====================
  // 物种标签（y≈68 基线居中）
  let ysp = 68
  draw.content(P(29, 24), chem[#text(weight: "bold")[B]], anchor: "center")
  draw.content(P(17, ysp), chem[A], anchor: "center")
  draw.content(P(86, ysp), chem[X#sub[1]], anchor: "center")
  draw.content(P(167, ysp), chem[X#sub[2]], anchor: "center")
  draw.content(P(244, ysp), chem[...], anchor: "center")
  draw.content(P(328, ysp), chem[X#sub[k-1]], anchor: "center")
  draw.content(P(420, ysp), chem[P], anchor: "center")

  // 平衡箭头组
  eq-arrows(33, 67, ysp)
  eq-arrows(105, 145, ysp)
  eq-arrows(183, 223, ysp)
  eq-arrows(262, 302, ysp)
  eq-arrows(360, 401, ysp)

  // 各步净速率标签（箭头下方）
  draw.content(P(50, 87), chem[#text(style: "italic")[r]#sub[A]], anchor: "center")
  draw.content(P(124, 87), chem[#text(style: "italic")[r]#sub[1]], anchor: "center")
  draw.content(P(198, 87), chem[#text(style: "italic")[r]#sub[2]], anchor: "center")
  draw.content(P(282, 87), chem[#text(style: "italic")[r]#sub[i]], anchor: "center")
  // 最后一步：r_P 在上方，C 在下方支路末端
  draw.content(P(379, 47), chem[#text(style: "italic")[r]#sub[P]], anchor: "center")
  draw.content(P(390, 103), chem[C], anchor: "center")

  // 第一步上方的弧形可逆箭头（B 旁路）：上支 X1→A、下支 A→X1
  qarrow((72, 60), (54, 32), (35, 47))
  qarrow((38, 51), (55, 38), (73, 59))

  // 最后一步下方的支路弧形箭头（C 旁路）：两条弧线汇于一处箭头
  qarrow((354, 69), (366, 78), (385, 86), head: 7)
  qarrow((358, 73), (370, 80), (385, 86), head: 0)

  // ===================== 右侧：速率方程 =====================
  // 三行方程左对齐于 x≈467，行 y 分别约 22 / 66 / 108
  let eqx = 467
  draw.content(
    P(eqx, 22),
    text(size: 10.8pt, fill: c-ink)[
      $r_A = -lambda_(01) c_A + lambda_(10) c_1$
    ],
    anchor: "west",
  )
  draw.content(
    P(eqx, 66),
    text(size: 10.8pt, fill: c-ink)[
      $r_i = lambda_(i-1,i) c_(i-1) - (lambda_(i,i-1) + lambda_(i,i+1)) c_i + lambda_(i+1,i) c_(i+1)$
    ],
    anchor: "west",
  )
  draw.content(
    P(eqx, 108),
    text(size: 10.8pt, fill: c-ink)[
      $r_P = lambda_(k-1,k) c_(k-1) - lambda_(k,k-1) c_P$
    ],
    anchor: "west",
  )
  // 指标范围 i = 1, ..., k − 1（与第二行方程同一高度，靠右）
  draw.content(
    P(986, 64),
    text(size: 10.8pt, fill: c-ink)[$i = 1, dots, k - 1$],
    anchor: "center",
  )
})
