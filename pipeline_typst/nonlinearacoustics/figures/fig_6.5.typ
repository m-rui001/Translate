// =====================================================================
// 图 6.5 —— 圆盘声扭矩随声能（上，同 6.4）及随相位差 φ 的变化（下）
// 原图：figures/fig_6.5.png（766×1514 px，含原书中的一段英文图注）
//   上：双对数 τ–p² 图（模型实线、严格理论虚线、实心圆数据点）
//   中：英文图注残段（按原扫描保留左右裁切）
//   下：线性坐标 τ–φ 图，φ∈[0,360°]，两条曲线对应 145 dB 与 150 dB
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 766
#let H = 774
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

// 仅保留下部 τ–φ 图（裁去顶部重复的图 6.4 与英文图注），y 方向平移 -740 px
#let P(x, y) = (x * u, -(y - 740) * u)
#let pline(pts, stroke: 1.5pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// ---------- 上幅（双对数 τ–p²）----------
#let X1(lx) = 145 + (700 - 145) * (lx + 0.3) / 2.35
#let Y1(ly) = 495 - (495 - 18) * (ly + 3.6) / 2.3
#let f1(lx) = -3.155 + 0.95 * lx
#let fd(lx) = -3.155 + 0.95 * lx + 0.09

// ---------- 下幅（τ–φ）----------
// φ∈[0,360] → px 150..710；τ∈[0,2.2e-2] → px 1375..800
#let X2(phi) = 150 + (710 - 150) * phi / 360
#let Y2(tau) = 1375 - (1375 - 800) * tau / 0.022
#let T150(phi) = 0.0135 + 0.0078 * calc.sin(phi * calc.pi / 180)
#let T145(phi) = 0.0139 + 0.0016 * calc.sin((phi - 10) * calc.pi / 180)

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // ================= 下幅 =================
  draw.rect(P(150, 800), P(710, 1375), stroke: 1.3pt)
  // 横轴刻度 0, 90, 180, 270, 360
  for (lab, phi) in (("0", 0), ("90", 90), ("180", 180), ("270", 270), ("360", 360)) {
    let xp = X2(phi)
    draw.line(P(xp, 1375), P(xp, 1390), stroke: 1pt)
    draw.content(P(xp, 1415), text(size: 10.5pt, weight: "bold")[#lab], anchor: "center")
  }
  draw.content(P(430, 1450), text(size: 11pt, weight: "bold")[相位差 φ（°）], anchor: "center")
  // 纵轴刻度 0, 1e-2, 2e-2
  for (lab, tau) in (("0", 0), ([1×10#super[-2]], 0.01), ([2×10#super[-2]], 0.02)) {
    let yp = Y2(tau)
    draw.line(P(150, yp), P(164, yp), stroke: 1pt)
    draw.content(P(142, yp), text(size: 10pt, weight: "bold")[#lab], anchor: "east")
  }
  draw.content(P(30, 1088), rotate(-90deg, reflow: true, text(size: 10.5pt, weight: "bold")[声力矩 τ（cgs）]), anchor: "center")

  // 两条曲线
  let c150 = ()
  let c145 = ()
  for i in range(0, 361) {
    let phi = i
    c150.push((X2(phi), Y2(T150(phi))))
    c145.push((X2(phi), Y2(T145(phi))))
  }
  pline(c150, stroke: 1.4pt)
  pline(c145, stroke: 1.4pt)

  // 150 dB：空心圆
  for i in range(0, 56) {
    let phi = i * 6.5
    draw.circle(P(X2(phi), Y2(T150(phi))), radius: 6.2 * u, fill: white, stroke: 1.4pt)
  }
  // 145 dB：实心三角
  for i in range(0, 61) {
    let phi = i * 6.0
    let cx = X2(phi)
    let cy = Y2(T145(phi))
    let r = 6.5
    draw.line(P(cx, cy - r), P(cx - r, cy + r * 0.8), P(cx + r, cy + r * 0.8), close: true, fill: black, stroke: none)
  }

  // 图例（置于框内右上空白处，避免压住边框）
  // 实心三角图例
  draw.line(P(500, 830), P(492, 844), P(508, 844), close: true, fill: black, stroke: none)
  draw.content(P(520, 838), text(size: 10pt, weight: "bold")[声级 145 dB], anchor: "west")
  draw.circle(P(500, 872), radius: 6.5 * u, fill: white, stroke: 1.5pt)
  draw.content(P(520, 872), text(size: 10pt, weight: "bold")[声级 150 dB], anchor: "west")
})
