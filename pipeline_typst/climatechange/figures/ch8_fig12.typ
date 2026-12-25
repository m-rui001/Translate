// =====================================================================
// 图 8-12 —— 五个 ODP/IODP 站位岩芯的 CaCO₃ 含量（wt%）深度剖面
// 原图：figures/ch8_fig12.png（1200×898）
// 各站位：1263C/D（2717 m）、1265A（3060 m）、1266C（3798 m）、
// 1267B（4355 m）、1262A（4755 m）。每列含岩芯照片示意（棕灰条带）、
// 深度刻度与 CaCO₃（0–100 wt%）曲线（蓝色）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 898
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 15.31cm, height: 10.92cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let c-blue = rgb("#1f6fb5")
#let yT = 70
#let yB = 820

// 单个站位列：x0 为深度轴刻度左边界，core 宽 52，曲线区宽 88
#let column(x0, wcore, dtop, dbot, title, water, depth-ticks, notch, curve-pts) = {
  let xcore0 = x0 + 18
  let xcore1 = xcore0 + wcore
  let xcur0 = xcore1
  let xcur1 = xcur0 + 88
  // 深度映射
  let Yd(d) = yT + (d - dtop) * (yB - yT) / (dbot - dtop)
  // 岩芯柱（米黄底 + 层状明暗带 + 深色界面）
  rect(xcore0, yT, xcore1, yB, fill: rgb("#b8a488"), stroke: st(ink, 1.4pt))
  for i in range(30) {
    let y0 = yT + i * (yB - yT) / 30.0
    let sh = 168 + 28 * calc.sin(i * 1.1 + x0) + 18 * calc.sin(i * 0.43)
    rect(xcore0 + 1, y0 + 1, xcore1 - 1, y0 + (yB - yT) / 30.0 - 1, fill: rgb(int(calc.round(sh)), int(calc.round(sh - 12)), int(calc.round(sh - 34))), stroke: none)
  }
  // 界面处深色层
  let yn = Yd(notch)
  rect(xcore0 + 1, yn - 10, xcore1 - 1, yn + 12, fill: rgb("#6a5a48").transparentize(30%), stroke: none)
  rect(xcore0 + 1, yn + 12, xcore1 - 1, yn + 45, fill: rgb("#e8e2d8").transparentize(35%), stroke: none)

  // 深度轴刻度（岩芯左侧）
  let step = (dbot - dtop) / 12
  let n = 12
  for i in range(n + 1) {
    let d = dtop + i * step
    ln((xcore0, Yd(d)), (xcore0 - 8, Yd(d)), stroke: st(ink, 0.8pt))
  }
  for d in depth-ticks {
    txt(xcore0 - 14, Yd(d), str(d), size: 9.0pt, anchor: "east")
  }

  // CaCO3 曲线（蓝色）与底部 x 轴
  let Xc(v) = xcur0 + v * (xcur1 - xcur0) / 100.0
  ln((xcur0, yB), (xcur1 + 8, yB), stroke: st(ink, 1.0pt))
  for v in (0, 50, 100) {
    ln((Xc(v), yB), (Xc(v), yB + 8), stroke: st(ink, 0.8pt))
    txt(Xc(v), yB + 22, str(v), size: 9.0pt)
  }
  txt((xcur0 + xcur1) / 2, yB + 42, [CaCO₃（wt%）], size: 9.0pt, fill: c-blue)
  // 曲线上边界（顶部小刻度线）
  ln((xcur0, yT), (xcur1, yT), stroke: st(ink, 0.8pt))
  for v in (0, 25, 50, 75, 100) {
    ln((Xc(v), yT), (Xc(v), yT - 6), stroke: st(ink, 0.7pt))
  }
  // 曲线
  let pts = ()
  let npts = 90
  for i in range(npts) {
    let d = dtop + i * (dbot - dtop) / (npts - 1)
    let v = 0.0
    // 分段插值（curve-pts: (depth, value)）
    v = curve-pts.at(0).at(1)
    for k in range(curve-pts.len() - 1) {
      let (d0, v0) = curve-pts.at(k)
      let (d1, v1) = curve-pts.at(k + 1)
      if d >= d0 and d <= d1 { v = v0 + (v1 - v0) * (d - d0) / (d1 - d0) }
    }
    v = v + 2.2 * calc.sin(i * 2.7) + 1.4 * calc.sin(i * 5.1 + 0.6)
    pts.push((Xc(calc.max(0, calc.min(100, v))), Yd(d)))
  }
  pl(pts, stroke: st(c-blue, 1.3pt))
  for p in pts { circle(p.at(0), p.at(1), 2.2, fill: c-blue, stroke: none) }

  // 标题
  txt((xcore0 + xcur1) / 2, 18, title, size: 12.5pt)
  txt((xcore0 + xcur1) / 2, 44, water, size: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧总深度标签
  txt(34, 430, [深度（mcd）], size: 11pt, angle: 90deg)

  column(42, 52, 334, 336.2, [1263C/D], [水深 2717 米], (334, 335, 336), 335.35, ((334, 90), (334.6, 88), (334.9, 86), (335.0, 85), (335.25, 76), (335.35, 26), (335.45, 5), (335.55, 88), (335.7, 85), (335.9, 82), (336.2, 80)))
  column(290, 52, 314.3, 316.5, [1265A], [水深 3060 米], (315, 316), 316.0, ((314.3, 82), (314.9, 88), (315.4, 84), (315.7, 78), (315.95, 50), (316.05, 10), (316.2, 88), (316.5, 86)))
  column(538, 52, 304.7, 307.4, [1266C], [水深 3798 米], (305, 306, 307), 306.35, ((304.7, 90), (305.5, 91), (306.0, 88), (306.25, 80), (306.35, 5), (306.45, 0), (306.6, 86), (307.0, 90), (307.4, 88)))
  column(786, 52, 229.4, 232.6, [1267B], [水深 4355 米], (230, 231, 232), 231.15, ((229.4, 78), (229.8, 75), (230.4, 70), (230.9, 68), (231.08, 45), (231.18, 1), (231.32, 50), (231.4, 82), (231.8, 86), (232.6, 88)))
  column(1034, 52, 138.5, 140.7, [1262A], [水深 4755 米], (139, 140), 140.05, ((138.5, 82), (139.2, 80), (139.85, 76), (139.98, 35), (140.08, 0), (140.2, 80), (140.4, 88), (140.7, 90)))
})
