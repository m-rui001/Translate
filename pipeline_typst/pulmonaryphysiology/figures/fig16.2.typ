// =====================================================================
// 图 16.2 —— 血红蛋白氧解离曲线（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.2.png（1500×1440 px）
// 横轴：氧分压 PO2（mmHg，0–100）；纵轴：氧合血红蛋白饱和度（%）。
// 曲线呈 S 形：Hb 四个亚基结合 O2 时存在正协同效应，
// 低 PO2 段平坦、中段陡直、高 PO2 段趋近 100% 平台。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1440
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")

#let t(x, y, body, size: 12pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th))
}
// Catmull-Rom 样条采样
#let cr(pts, n: 14) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  // 原点 (313, 1130)；横轴每 mmHg 约 11.49 px；纵轴每 1% 约 11.19 px
  let ox = 313
  let oy = 1130
  let xr = 1462
  let yt = 13
  pl(((ox, yt), (ox, oy), (xr, oy)), th: 2.4pt)

  // 横轴刻度 0–100（每 10 mmHg）
  for i in range(11) {
    let x = ox + i * 114.9
    pl(((x, oy), (x, oy - 26)), th: 2pt)
    t(x, oy + 62, str(i * 10), size: 10.5pt)
  }
  // 纵轴刻度 0–100（每 10%）
  for i in range(11) {
    let y = oy - i * 111.7
    pl(((ox, y), (ox + 26, y)), th: 2pt)
    t(ox - 28, y + 8, str(i * 10), size: 10.5pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  t(ox + 6, 1322, [PO#sub[2]], size: 14pt, weight: "bold")
  t(ox + 6, 1398, [(mmHg)], size: 14pt, weight: "bold")
  draw.content(P(52, 570), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 14.5pt, weight: "bold", fill: INK)[氧合血红蛋白]))
  draw.content(P(122, 570), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 14pt, weight: "bold", fill: INK)[(饱和度 (%))]))

  // ---------- S 形氧解离曲线 ----------
  // 用 Hill 方程（P50 = 26 mmHg，n = 2.5）生成平滑 S 曲线
  let curve = ()
  for k in range(121) {
    let p = 100 * k / 120
    let s = 100 * calc.pow(p, 2.5) / (calc.pow(p, 2.5) + calc.pow(26, 2.5))
    curve.push((ox + p * 11.49, oy - s * 11.17))
  }
  pl(curve, col: MAR, th: 6pt)
})
