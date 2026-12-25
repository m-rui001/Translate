// 图 1.42 —— 基因较少的染色体三体更易存活：A. 各染色体编码基因数 B. 小鼠胚胎致死时间与染色体大小
// 原图 1975×685
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1975
#let H = 685
#let wcm = 13.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let dia(x, y, r, fill: ink) = pl(((x, y - r), (x + r, y), (x, y + r), (x - r, y)), fill: fill, stroke: none, close: true)
  // ===== 面板 A =====
  txt(20, 22, "A", size: 12pt, weight: "bold", anchor: "west")
  let ox = 105
  let oy = 570
  let sx = 72
  let sy = 0.20
  arr((ox, oy), (ox + 1150, oy), col: ink, t: 0.8pt, scale: 0.35)
  arr((ox, oy), (ox, oy - 530), col: ink, t: 0.8pt, scale: 0.35)
  for i in range(6) {
    let yy = oy - i * 100
    ln((ox - 6, yy), (ox, yy), stroke: st(ink, 0.6pt))
    txt(ox - 14, yy, str(i * 500), size: 6.8pt)
  }
  for i in range(0, 23) {
    let xx = ox + i * 46.5
    ln((xx, oy), (xx, oy + 6), stroke: st(ink, 0.6pt))
    if i > 0 { txt(xx, oy + 18, str(i), size: 6.8pt) }
  }
  txt(ox - 62, oy - 250, "已知编码基因数", size: 7.5pt, angle: 90deg)
  // y 轴标签放在旋转坐标（draw.content rotate）
  txt(ox + 520, oy + 48, "染色体编号", size: 7.5pt)
  let vals = (2140, 1370, 1100, 810, 920, 1110, 720, 980, 900, 820, 1080, 1390, 350, 640, 655, 910, 1210, 300, 1420, 600, 270, 510)
  for (i, v) in vals.enumerate() {
    dia(ox + (i + 1) * 46.5, oy - v * sy, 9)
  }
  ln((ox, oy - 390), (ox + 1070, oy - 390), stroke: st(rgb("#888888"), 0.6pt))
  txt(ox + 580, oy - 340, "Patau", size: 7pt)
  txt(ox + 790, oy - 330, "Edward", size: 7pt)
  txt(ox + 1010, oy - 300, "Down", size: 7pt)
  // ===== 面板 B =====
  let bx = 1230
  let by = 570
  txt(1100, 22, "B", size: 12pt, weight: "bold", anchor: "west")
  arr((bx, by), (bx + 640, by), col: ink, t: 0.8pt, scale: 0.35)
  arr((bx, by), (bx, by - 520), col: ink, t: 0.8pt, scale: 0.35)
  for i in range(6) {
    let yy = by - i * 104
    ln((bx - 6, yy), (bx, yy), stroke: st(ink, 0.6pt))
    txt(bx - 24, yy, str(calc.round(i * 0.5, digits: 1)), size: 6.8pt)
  }
  for i in range(0, 10) {
    let xx = bx + i * 64
    ln((xx, by), (xx, by + 6), stroke: st(ink, 0.6pt))
    txt(xx, by + 18, str(11 + i), size: 6.8pt)
  }
  txt(bx - 70, by - 260, "小鼠染色体大小（10⁸ bp）", size: 7pt, angle: 90deg)
  txt(bx + 300, by + 48, "胚胎致死天数", size: 7.5pt)
  // 数据点 (day, size)
  let bp = ((12.1, 1.95, "1 号"), (12.2, 1.50, "6 号"), (12.1, 1.28, "10 号"), (15.0, 1.18, "12 号"), (17.0, 1.24, "14 号"), (17.0, 1.20, "13 号"), (17.1, 0.97, "16 号"), (17.0, 0.88, "18 号"), (20.0, 0.59, "19 号"))
  for (d, s, lab) in bp {
    let xx = bx + (d - 11) * 64
    let yy = by - s * 208
    dia(xx, yy, 9)
    txt(xx - 22, yy, lab, size: 7pt, anchor: "east")
  }
  ln((bx + (11.9 - 11) * 64, by - 1.60 * 208), (bx + (20.0 - 11) * 64, by - 0.68 * 208), stroke: st(ink, 0.8pt))
  txt(bx + 90, by - 110, "R² = 0.71", size: 7.5pt)
})
