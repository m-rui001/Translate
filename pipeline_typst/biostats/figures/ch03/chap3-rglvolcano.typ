// 图 3.36 —— 用 rgl 绘制的三维火山地形 surface（原图 1115×883）
// 透视坐标盒（x 100–800，y 100–600，z 100–180）内的起伏曲面，低处绿色、高处黄褐色，
// 并叠加黑色等高线。曲面为按原图形态的定性矢量近似（网格 26×26）。
#import "/figures/_vec_common.typ": *
#let W = 1115
#let H = 883
#let u = 10 / W

// 高度场：在中心偏左形成火山口/双峰，并带细小起伏
#let zf(a, b) = {
  let r1 = calc.exp(-((a - 0.42) * (a - 0.42) + (b - 0.58) * (b - 0.58)) * 9)
  let r2 = calc.exp(-((a - 0.58) * (a - 0.58) + (b - 0.42) * (b - 0.42)) * 11)
  let r3 = 0.35 * calc.exp(-((a - 0.62) * (a - 0.62) + (b - 0.68) * (b - 0.68)) * 20)
  100 + 66 * r1 + 58 * r2 + 22 * r3 + 5 * calc.sin(a * 21) * calc.cos(b * 17)
}

// 透视投影：把参数 (a,b,z) 映射到屏幕像素坐标
#let proj(a, b, z) = {
  let sx = 250 + 345 * a + 95 * b + 0.15 * (z - 100)
  let sy = 690 - 95 * a - 255 * b - (z - 100) * 1.55
  (sx, sy)
}

// 按高度取色（绿→黄→棕）
#let zcol(z) = {
  let t = calc.max(0.0, calc.min(1.0, (z - 102) / 62))
  if t < 0.22 { rgb("#4E7A1E") }
  else if t < 0.42 { rgb("#7FA344") }
  else if t < 0.60 { rgb("#B7C43A") }
  else if t < 0.76 { rgb("#E8D24A") }
  else { rgb("#B07C42") }
}

#fig(W, H, u, P => {
  // 透视盒外框（由 proj 在 z=100 与 z=180 处生成）
  let corners = ((0, 0), (1, 0), (1, 1), (0, 1))
  for z in (100, 180) {
    let pts = corners.map(((a, b)) => proj(a, b, z))
    ln(P, pts, closed: true, paint: rgb("#3A3A3A"), sw: 1.2pt)
  }
  for (a, b) in corners {
    let p0 = proj(a, b, 100)
    let p1 = proj(a, b, 180)
    seg(P, p0.at(0), p0.at(1), p1.at(0), p1.at(1), paint: rgb("#3A3A3A"), sw: 1pt)
  }
  // 坐标轴刻度与标签（x: 100..800；y: 100..600；z: 100..180）
  for v in (100, 200, 300, 400, 500, 600, 700, 800) {
    let a0 = (v - 100) / 700
    let p = proj(a0, 0, 100)
    t(P, p.at(0), p.at(1) + 26, str(v), size: 8pt, anchor: "center")
  }
  for v in (100, 200, 300, 400, 500, 600) {
    let b0 = (v - 100) / 500
    let p = proj(1, b0, 100)
    t(P, p.at(0) + 10, p.at(1), str(v), size: 8pt, anchor: "start")
  }
  for v in (100, 120, 140, 160, 180) {
    let p = proj(1, 1, v)
    t(P, p.at(0) + 22, p.at(1), str(v), size: 8pt, anchor: "start")
  }
  t(P, 960, 560, "x", size: 10pt)
  t(P, 420, 800, "y", size: 10pt)
  t(P, 390, 260, "z", size: 10pt)
  // 曲面：由后向前绘制四边形
  let n = 26
  for j in range(n) {
    for i in range(n) {
      let a0 = i / n
      let a1 = (i + 1) / n
      let b0 = j / n
      let b1 = (j + 1) / n
      let z00 = zf(a0, b0)
      let z10 = zf(a1, b0)
      let z11 = zf(a1, b1)
      let z01 = zf(a0, b1)
      let zc = (z00 + z10 + z11 + z01) / 4
      let pts = (proj(a0, b0, z00), proj(a1, b0, z10), proj(a1, b1, z11), proj(a0, b1, z01))
      ln(P, pts, closed: true, fill: zcol(zc), paint: zcol(zc), sw: 0.4pt)
    }
  }
  // 黑色等高线（在参数空间画三条围绕峰区的闭合环）
  for (cx, cy, rr) in ((0.46, 0.55, 0.77), (0.49, 0.52, 0.6), (0.52, 0.50, 0.45)) {
    let pts = ()
    for k in range(48) {
      let th = 2 * calc.pi * k / 48
      let a = cx + rr * 0.40 * calc.cos(th) + 0.03 * calc.sin(3 * th)
      let b = cy + rr * 0.36 * calc.sin(th) + 0.03 * calc.cos(2 * th)
      let zz = calc.min(180, zf(a, b) + 1.5)
      pts.push(proj(a, b, zz))
    }
    ln(P, pts, closed: true, paint: rgb("#1A1A1A"), sw: 1.8pt)
  }
  // 轴标题
  t(P, 590, 815, "x", size: 9pt, anchor: "center")
  t(P, 130, 560, "y", size: 9pt, anchor: "center")
  t(P, 380, 210, "z", size: 9pt, anchor: "center")
}, size: 8pt)
