// =====================================================================
// 图 2.40 —— Lennard-Jones（原子间）势能曲线 V/ε ~ r/σ（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_40.png（544×540 px）
//
// 纵轴 V/ε 范围 5 ~ -1，横轴 r/σ 范围 0 ~ 2+；曲线 V/ε = 4[(σ/r)^12-(σ/r)^6]，
// 极小值位于 r = r_m (≈1.122σ)，V/ε = -1；图中标出 r_m 位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 544
#let H = 540
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.2pt)
#let thin = stroke(paint: ink, thickness: 0.9pt)

// 坐标换算：r/σ → 像素 x；V/ε → 像素 y
#let X(r) = 44 + 197 * r
#let Y(v) = 404 - 76 * v

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 图框 ----------
  draw.rect(P(44, 11), P(538, 498), stroke: thin, fill: none)
  // 零势能水平线（图框内横线）
  draw.line(P(44, 404), P(538, 404), stroke: st)

  // ---------- 纵轴刻度与标签 ----------
  for v in (5, 4, 3, 2, 1, 0, -1) {
    let y = Y(v)
    draw.line(P(44, y), P(54, y), stroke: st)
    draw.content(P(36, y), text(size: 9pt, fill: ink, font: ("Arial",), str(v)), anchor: "east")
  }
  // 纵轴标题 V/ε（位于刻度 5 下方、绘图区左侧）
  draw.content(P(48, 84), text(size: 10.5pt, fill: ink, $V \/ epsilon$), anchor: "center")

  // ---------- 横轴刻度与标签（并补上顶边与右边对应短刻度） ----------
  for (r, lab) in ((0, "0"), (1, "1"), (2, "2")) {
    let x = X(r)
    draw.line(P(x, 498), P(x, 486), stroke: st)
    draw.line(P(x, 11), P(x, 23), stroke: st)
    draw.content(P(x, 520), text(size: 9pt, fill: ink, font: ("Arial",), lab), anchor: "center")
  }
  for v in (0, 1, 2, 3, 4, 5) {
    let y = Y(v)
    draw.line(P(538, y), P(526, y), stroke: st)
  }
  // r_m 刻度（r_m ≈ 1.122σ）与标签
  let xm = X(1.122)
  draw.line(P(xm, 498), P(xm, 486), stroke: st)
  draw.content(P(xm + 6, 520), text(size: 10.5pt, fill: ink, $r_m$), anchor: "center")
  // 横轴标题 r/σ
  draw.content(P(498, 526), text(size: 10.5pt, fill: ink, $r \/ sigma$), anchor: "center")

  // ---------- 势能曲线 ----------
  let pts = ()
  for i in range(0, 401) {
    let r = 0.74 + (2.15 - 0.74) * i / 400
    let v = 4 * (calc.pow(1 / r, 12) - calc.pow(1 / r, 6))
    let x = X(r)
    let y = Y(v)
    if y >= 12 and y <= 497 {
      pts.push(P(x, y))
    } else if pts.len() > 0 and y > 497 {
      // 下探出底框处也绘制到框边
      pts.push(P(x, 497))
    }
  }
  draw.line(..pts, stroke: stroke(paint: ink, thickness: 1.3pt))
})
