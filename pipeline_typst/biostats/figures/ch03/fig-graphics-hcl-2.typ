// 图 3.42(b) —— HCL 颜色空间中的同心圆环（C 固定为 50，L=10..90）（原图 640×640）
// 角度方向为色相 H（0–360°），径向为亮度 L（内圈暗、外圈浅）。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W

#let finv(t) = if t > 6.0 / 29.0 { calc.pow(t, 3) } else { 3 * (6.0 / 29.0) * (6.0 / 29.0) * (t - 4.0 / 29.0) }
#let gam(t) = if t <= 0.0031308 { 12.92 * t } else { 1.055 * calc.pow(calc.max(t, 0.0), 1.0 / 2.4) - 0.055 }
#let clamp01(t) = calc.max(0.0, calc.min(1.0, t))
#let hcl(Hdeg, C, L) = {
  let a = C * calc.cos(Hdeg * calc.pi / 180)
  let b = C * calc.sin(Hdeg * calc.pi / 180)
  let fy = (L + 16) / 116
  let fx = fy + a / 500
  let fz = fy - b / 200
  let X = 0.95047 * finv(fx)
  let Y = 1.0 * finv(fy)
  let Z = 1.08883 * finv(fz)
  let r = 3.2406 * X - 1.5372 * Y - 0.4986 * Z
  let g = -0.9689 * X + 1.8758 * Y + 0.0415 * Z
  let bl = 0.0557 * X - 0.2040 * Y + 1.0570 * Z
  rgb(
    int(calc.round(255 * clamp01(gam(r)))),
    int(calc.round(255 * clamp01(gam(g)))),
    int(calc.round(255 * clamp01(gam(bl)))),
  )
}

#let ringseg(P, cx, cy, r0, r1, a0, a1, fill) = {
  let pts = ()
  for k in range(5) {
    let a = (a0 + (a1 - a0) * k / 4) * calc.pi / 180
    pts.push((cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)))
  }
  for k in range(5) {
    let a = (a1 + (a0 - a1) * k / 4) * calc.pi / 180
    pts.push((cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)))
  }
  ln(P, pts, closed: true, fill: fill, paint: none)
}

#fig(W, H, u, P => {
  let cx = 320
  let cy = 320
  // 9 个环：L 由内向外 10,20,...,90；C 固定 50
  for i in range(9) {
    let L = 10 + i * 10
    let r0 = 52 + i * 24
    let r1 = r0 + 20
    for k in range(90) {
      let a0 = k * 4
      let a1 = a0 + 4.15
      ringseg(P, cx, cy, r0, r1, a0, a1, hcl((a0 + a1) / 2, 50, L))
    }
  }
}, size: 8pt)
