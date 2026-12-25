// =====================================================================
// 图 3.34 —— 溶解度/分配标准化学势差随温度的变化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_34.png（730×575 px）
//
// 内容：纵轴 [Δμ_g^0/(k_B T)]_{Tf, C8G1^-}，横轴 T / K（280–360 K）。
//   实线：随温度上升的（近似线性、略下弯）曲线；
//   虚线：浅极小值曲线（约在 320 K 处取最低点），与实线在 T≈292 K 相交。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 730
#let H = 575
#let u = 14 / W // 画布宽 14 cm
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.31pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板与线型 -------------------------
#let c-ink = rgb("#221F20")
#let st-frame = stroke(paint: c-ink, thickness: 1.8pt, join: "miter")
#let st-tick  = stroke(paint: c-ink, thickness: 1.8pt)

// ------------------------- 坐标框几何（原图像素） -------------------------
#let xl = 148.5 // 左框线
#let xr = 717   // 右框线
#let yt = 24.5  // 上框线
#let yb = 483.5 // 下框线
// 横轴：T=280 K → x=179.5，每 20 K 对应 126.4 px
#let tx(T) = 179.5 + (T - 280) * (126.4 / 20)
// 纵轴：-12.0 → y=25，每 0.5 单位对应 91.6 px
#let ty(v) = 25 + (-12.0 - v) * (91.6 / 0.5)

// 折线
#let poly(pts, st) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// ------------------------- 两条曲线（数字化点列） -------------------------
// 实线：自左下 (180,425) 平滑上升到右上 (686,86)
#let curve-solid = (
  (180, 425), (190, 421), (210, 413), (230, 404), (250, 395), (270, 385),
  (290, 374), (310, 363), (330, 351), (350, 339), (370, 326), (390, 313),
  (410, 299), (430, 285), (450, 271), (470, 257), (490, 242), (510, 226),
  (530, 211), (550, 195), (570, 179), (590, 162), (610, 146), (630, 129),
  (650, 112), (670, 95), (685, 80),
)
// 虚线：自 (180,364) 下降到约 (370,407) 的极小值，再上升到 (686,258)
#let curve-dash = (
  (180, 364), (200, 377), (220, 384), (240, 392), (260, 397), (280, 401),
  (300, 404), (320, 406), (345, 407), (370, 407), (395, 406), (415, 402),
  (435, 397), (455, 391), (475, 385), (495, 378), (515, 370), (535, 361),
  (555, 351), (575, 340), (595, 328), (615, 316), (635, 302), (655, 286),
  (675, 269), (684, 261),
)

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 两条曲线 =================
  poly(curve-solid, stroke(paint: c-ink, thickness: 1.6pt, join: "round", cap: "round"))
  poly(curve-dash,
    stroke(paint: c-ink, thickness: 1.6pt, join: "round", cap: "butt", dash: (8pt, 5pt)))

  // ================= 坐标框 =================
  draw.rect(P(xl, yt), P(xr, yb), stroke: st-frame)

  // ---- 横轴刻度 ----
  // 主刻度（每 20 K）：上下框各向内 14 px；短刻度（每 10 K）：向内 8 px
  for T in range(280, 361, step: 10) {
    let px = tx(T)
    let len = if calc.rem(T, 20) == 0 { 14 } else { 8 }
    draw.line(P(px, yb), P(px, yb - len), stroke: st-tick)
    draw.line(P(px, yt), P(px, yt + len), stroke: st-tick)
  }
  // 原图在框线端点处无额外短刻度线（— 已核对原图）

  // ---- 纵轴刻度 ----
  // 主刻度（每 0.5）：左右框各向内 16 px；短刻度（每 0.25）：向内 9 px
  for k in range(0, 11) {
    let v = -12.0 - k * 0.25
    let py = ty(v)
    let len = if calc.rem(k, 2) == 0 { 16 } else { 9 }
    draw.line(P(xl, py), P(xl + len, py), stroke: st-tick)
    draw.line(P(xr - len, py), P(xr, py), stroke: st-tick)
  }

  // ================= 刻度数字 =================
  // 横轴：280、300、320、340、360（位于下框下方）
  for T in range(280, 360, step: 20) {
    draw.content(P(tx(T), 499), text(size: 7.31pt, fill: c-ink)[#T], anchor: "center")
  }
  // 纵轴：-12.0 ~ -14.5（右对齐于刻度左侧，保留一位小数）
  let ylabs = ("-12.0", "-12.5", "-13.0", "-13.5", "-14.0", "-14.5")
  for (i, lab) in ylabs.enumerate() {
    draw.content(P(137, 25 + i * 91.6), text(size: 7.31pt, fill: c-ink)[#lab], anchor: "east")
  }

  // ================= 轴标题 =================
  // 横轴标题：T / K（下方居中）
  draw.content(P(425, 540), text(size: 8.43pt, fill: c-ink)[T / K], anchor: "center")

  // 纵轴标题（逆时针旋转 90°）：
  // [Δμ_g^0/(k_B T)]_{Tf, C8G1^-}
  draw.content(P(38, 252), angle: 90deg,
    text(size: 8.43pt, fill: c-ink,
      math.equation(block: false, $[Delta mu_g^0\/ (k_B T)]_(T_f, C_8 G_1^-)$)))
})
