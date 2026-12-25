// =====================================================================
// 图 2.19 —— 不同初始能量质子束的深度剂量曲线（实线）与 LET（虚线）
// 原图：fig_2.19.png（933×450 px）
// 纯 CeTZ：双纵轴（Dose 0–4 / LET 0–30）、Depth 0–40 mm，五条 Bragg 峰曲线。
// 数据曲线按原图峰位/峰高定性绘制（近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 450
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

// 坐标映射
#let x0 = 80
#let x1 = 760
#let y0 = 360
#let y1 = 20
#let px(d) = x0 + d / 40 * (x1 - x0)
#let pyd(v) = y0 - v / 4.0 * (y0 - y1)      // 左轴 0..4
#let pyl(v) = y0 - v / 30 * (y0 - y1)        // 右轴 0..30

// 曲线
#let curve(pts, th: 1.4pt, dash: none) = {
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: black, thickness: th, dash: dash))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格
  for v in (0, 1, 2, 3, 4) {
    draw.line(P(x0, pyd(v)), P(x1, pyd(v)), stroke: (paint: rgb("#dddddd"), thickness: 0.6pt))
    draw.line(P(x0 - 6, pyd(v)), P(x0, pyd(v)), stroke: 1pt)
    T(x0 - 22, pyd(v), str(v) + ".0", size: 9pt)
  }
  for v in (0, 5, 10, 15, 20, 25, 30) {
    draw.line(P(x1, pyl(v)), P(x1 + 6, pyl(v)), stroke: 1pt)
    T(x1 + 26, pyl(v), str(v), size: 9pt)
  }
  for d in range(0, 41, step: 5) {
    draw.line(P(px(d), y0), P(px(d), y0 + 6), stroke: 1pt)
    T(px(d), y0 + 20, str(d), size: 9pt)
    draw.line(P(px(d), y1), P(px(d), y0), stroke: (paint: rgb("#eeeeee"), thickness: 0.6pt))
  }
  // 轴
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.2pt)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt)
  draw.line(P(x1, y0), P(x1, y1), stroke: 1.2pt)
  // 标题
  draw.content(P(30, 190), text(size: 13pt, weight: "bold", rotate(-90deg, reflow: true)[剂量 [任意单位]]), anchor: "center")
  draw.content(P(805, 190), text(size: 13pt, weight: "bold", rotate(-90deg, reflow: true)[LET [keV/μm]]), anchor: "center")
  T(420, 415, [深度 [mm]], size: 13pt, weight: "bold")

  // ============ 五组 Bragg 峰 ============
  // 每条：峰位 d0、峰高 dose、入口剂量 d0val、LET 峰位略后
  let peaks = (
    (d0: 2.3, dh: 3.55, base: 0.62, label: "50 MeV", lx: 98, ly: 32, lpeak: 3.4),
    (d0: 8.0, dh: 2.1, base: 0.42, label: "100 MeV", lx: 150, ly: 160, lpeak: 9.2),
    (d0: 15.9, dh: 1.55, base: 0.34, label: "150 MeV", lx: 250, ly: 205, lpeak: 17.2),
    (d0: 25.6, dh: 1.2, base: 0.29, label: "200 MeV", lx: 400, ly: 235, lpeak: 27.0),
    (d0: 37.2, dh: 1.0, base: 0.25, label: "250 MeV", lx: 580, ly: 240, lpeak: 38.5),
  )
  for pk in peaks {
    // 剂量曲线：从 0 到峰位，先缓慢上升，接近峰位陡升，峰后迅速降为 0
    let pts = ()
    let d = 0.0
    while d <= 40 {
      let val = 0.0
      if d < pk.d0 {
        // 入口平台 + 指数上升
        let t = d / pk.d0
        val = pk.base * (0.55 + 0.45 * t) + (pk.dh - pk.base) * calc.pow(t, 9) * 0.7
      } else if d < pk.d0 + 0.55 {
        val = pk.dh * (1 - (d - pk.d0) / 0.55)
      } else {
        val = 0
      }
      pts.push(P(px(d), pyd(val)))
      d += 0.12
    }
    curve(pts, th: 1.3pt)
    // LET 曲线：低平台，随后陡升到右轴约 26，峰后截断
    let pts2 = ()
    let d2 = 0.0
    while d2 <= 40 {
      let val = 0.0
      if d2 < pk.lpeak {
        let t = d2 / pk.lpeak
        val = 0.9 + 1.2 * t + 24 * calc.pow(t, 22)
      } else if d2 < pk.lpeak + 1.4 {
        val = 26 * (1 - (d2 - pk.lpeak) / 1.4 * 0.8)
      } else {
        val = 0
      }
      pts2.push(P(px(d2), pyl(val)))
      d2 += 0.12
    }
    curve(pts2, th: 1.3pt, dash: "dashed")
    T(pk.lx, pk.ly, [pk.label], size: 9pt, anchor: "west", weight: "bold")
  }
})
