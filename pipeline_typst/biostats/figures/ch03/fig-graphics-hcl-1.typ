// 图 3.42(a) —— HCL 颜色空间中的同心圆环（L 固定为 75，C=0..60）（原图 640×640）
// 角度方向为色相 H（0–360°），径向为彩度 C（内圈灰、外圈饱和）。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W

// CIELAB → sRGB（D65）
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

// 环形扇区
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
  // 10 个环：C 由内向外 6..60；环间留白
  for i in range(10) {
    let C = 6 + i * 6
    let r0 = 42 + i * 24
    let r1 = r0 + 20
    for k in range(90) {
      let a0 = k * 4
      let a1 = a0 + 4.15
      ringseg(P, cx, cy, r0, r1, a0, a1, hcl((a0 + a1) / 2, C, 75))
    }
  }
}, size: 8pt)
