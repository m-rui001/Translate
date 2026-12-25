// 图 3.27 —— Jul'hoan 人群的混合连锁不平衡（Admixture LD）：回归系数随遗传距离衰减
// 原图 733×557
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 733
#let H = 557
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let grd = rgb("#9a9a9a")
  let rd = rgb("#d83a3a")
  txt(30, 40, "a", size: 10pt, weight: "bold", anchor: "west")
  txt(420, 32, "Jul'hoan 人群的混合连锁不平衡", size: 9.4pt)
  let ox = 145
  let oy = 450
  let pw = 500
  let ph = 370
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.4pt))
  let tx(d) = ox + d / 0.20 * pw
  let ty(v) = oy - (v + 0.012) / (0.075) * ph
  for (i, lab) in ("0.00", "0.05", "0.10", "0.15", "0.20").enumerate() {
    let x = tx(i * 0.05)
    ln((x, oy), (x, oy + 7), stroke: st(o, 1.2pt))
    txt(x, oy + 28, lab, size: 10pt)
  }
  for (i, lab) in ("0.00", "0.02", "0.04", "0.06").enumerate() {
    let y = ty(i * 0.02)
    ln((ox, y), (ox - 7, y), stroke: st(o, 1.2pt))
    txt(ox - 12, y, lab, size: 10pt, anchor: "east")
  }
  txt(45, oy - ph / 2, "回归系数", size: 10pt, angle: 90deg)
  txt(ox + pw / 2, oy + 68, "距离（Morgans）", size: 10pt)
  // 红色拟合曲线
  let pts = ()
  for i in range(0, 101) {
    let d = i / 100 * 0.20
    let v = 0.045 * calc.exp(-d / 0.018) + 0.0012
    pts.push((tx(d), ty(v)))
  }
  curve(pts, stroke: st(rd, 1.8pt))
  // 黑色 x：来自 Bantu -> Jul'hoan_North，随距离衰减
  for i in range(0, 64) {
    let d = 0.008 + i * 0.0030
    let u = calc.rem(i * 7919, 101) / 101.0 - 0.5
    let v = 0.046 * calc.exp(-d / 0.02) + 0.001 + u * 0.0045 * calc.exp(-d / 0.05)
    let jx = tx(d) + u * 1.5
    let jy = ty(calc.clamp(v, -0.005, 0.07))
    ln((jx - 4, jy - 4), (jx + 4, jy + 4), stroke: st(o, 1.4pt))
    ln((jx - 4, jy + 4), (jx + 4, jy - 4), stroke: st(o, 1.4pt))
  }
  // 灰色 x：Jul'hoan_North -> Bantu，接近 0
  for i in range(0, 120) {
    let d = 0.006 + i * 0.0016
    let u = calc.rem(i * 104729, 103) / 103.0 - 0.5
    let v = 0.0001 + u * 0.008
    let jx = tx(d) + u * 1.2
    let jy = ty(calc.clamp(v, -0.009, 0.008))
    ln((jx - 4, jy - 4), (jx + 4, jy + 4), stroke: st(grd, 1.4pt))
    ln((jx - 4, jy + 4), (jx + 4, jy - 4), stroke: st(grd, 1.4pt))
  }
  txt(240, 265, "Bantu → Jul'hoan_North", size: 8.3pt)
  txt(465, 350, "Jul'hoan_North → Bantu", size: 8.3pt, fill: grd)
})
