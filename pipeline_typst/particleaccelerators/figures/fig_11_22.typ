// =====================================================================
// 图 11.22  EMMA 环中 10≤E≤20 MeV 加速-减速循环的纵向相空间（17 圈记录）
// 原图：fig_11_22.png（887×626 px），zpop：E (MeV) vs. vPhase (rad)
// 左右对称的稳定岛（bucket）随能量增高向上延伸；中心另有小岛。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(887, 626, wcm: 13)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 画一个细长透镜形稳定岛（中心 (px,py)，宽 w、高 h，倾斜 tilt）
#let island(px, py, w, h, tilt, col) = {
  let pts = ()
  for i in range(0, 49) {
    let a = i / 48 * 2 * calc.pi
    let x = w * calc.cos(a)
    let y = h * calc.sin(a) * (1 - 0.25 * calc.cos(a) * calc.cos(a))
    pts.push((px + x + y * tilt, py - y + x * tilt * 0.2))
  }
  curve(pts, stroke: st(col, 1.0pt), close: true)
}

#context canvas({
  rect(0, 0, 887, 626, fill: white, stroke: none)
  let x0 = 58
  let x1 = 885
  let y0 = 43
  let y1 = 599
  let X(ph) = x0 + ph / 4.5 * (x1 - x0)
  let Y(e) = y1 - (e - 9.5) / 11.2 * (y1 - y0)

  // 各行稳定岛：左列（相位~0.8–1.7）、右列（相位~3.3–4.4），能量 10–20 MeV
  let rows = ((10.6, 0.15), (12.1, 0.22), (13.6, 0.26), (15.1, 0.31), (16.6, 0.36), (18.1, 0.41), (19.5, 0.44))
  for r in rows {
    let e = r.at(0)
    let ph = 0.85 + r.at(1) * 0.4
    // 左列与右列（对称于 φ=2.5）
    island(X(ph), Y(e), 75, 10, -0.28, ink)
    island(X(4.5 - ph), Y(e), 75, 10, 0.24, ink)
  }
  // 中心小岛（E≈20.1, φ≈1.8）与右中心（φ≈2.55）
  island(X(1.78), Y(20.0), 26, 10, 0.05, ink)
  island(X(2.52), Y(20.1), 28, 9, 0.05, ink)
  // 底部中央小岛（E≈10.4, φ≈1.05 与 4.25）
  island(X(1.02), Y(10.4), 20, 8, 0.0, ink)
  island(X(4.05), Y(10.4), 26, 8, 0.0, ink)

  rect(x0, y0, x1, y1, fill: none, stroke: 1pt)
  for i in range(0, 5) {
    let p = i
    ln((X(p), y1), (X(p), y1 - 9), stroke: 0.8pt)
    txt(X(p), y1 + 22, str(p), size: 12pt)
  }
  for (e, l) in ((10, [10]), (12, [12]), (14, [14]), (16, [16]), (18, [18]), (20, [20])) {
    ln((x0, Y(e)), (x0 + 9, Y(e)), stroke: 0.8pt)
    txt(x0 - 10, Y(e), l, size: 12pt, anchor: "right")
  }
  txt(60, 18, [Zgoubi | zpop   E (MeV) 随 vPhase (rad) 变化], size: 12pt, anchor: "left")
  txt(60, 36, [20-10-2022], size: 8.5pt, anchor: "left")
  txt((x0 + x1) / 2, 620, [vPhase (rad)], size: 11pt)
  txt(16, (y0 + y1) / 2, [E (MeV)], size: 11pt, angle: -90deg)
})
