// =====================================================================
// 图 16.6 —— pH 对血红蛋白氧饱和曲线的影响（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.6.png（1500×990 px）
// 横轴：PO2（mmHg，0–140）；纵轴：血红蛋白氧饱和度（%）。
// pH 降低（酸中毒）使曲线右移（波尔效应），pH 升高使曲线左移；
// 曲线自左至右依次为 pH = 7.6、7.4、7.2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 990
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")
#let TAN = rgb("#9a7a58")
#let MAR = rgb("#662022")

#let t(x, y, body, size: 12pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th))
}

// 坐标换算：原点 (160, 791)；x 每 mmHg 8.87 px；y 每 1% 7.70 px
#let OX = 160
#let OY = 791
#let SX = 8.87
#let SY = 7.70
#let X(p) = OX + p * SX
#let Y(s) = OY - s * SY
// Hill 方程生成饱和度曲线
#let hill(p50, xmax, n: 2.5, steps: 120) = {
  let out = ()
  for i in range(steps + 1) {
    let p = xmax * i / steps
    let s = 100 * calc.pow(p, n) / (calc.pow(p, n) + calc.pow(p50, n))
    out.push((X(p), Y(s)))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let xr = X(140)
  let yt = 21
  pl(((OX, yt), (OX, OY), (xr, OY)), th: 2.2pt)
  for i in range(15) {
    let x = X(i * 10)
    pl(((x, OY), (x, OY - 24)), th: 1.8pt)
    t(x, OY + 55, str(i * 10), size: 10pt)
  }
  for i in range(11) {
    let y = Y(i * 10)
    pl(((OX, y), (OX + 24, y)), th: 1.8pt)
    t(OX - 14, y + 7, str(i * 10), size: 10pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  t(815, 935, [PO#sub[2]], size: 14.5pt, weight: "bold")
  t(815, 982, [(mmHg)], size: 14.5pt, weight: "bold")
  draw.content(P(28, 420), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 13.5pt, weight: "bold", fill: INK)[血红蛋白饱和度 (%)]))

  // ---------- 三条不同 pH 的曲线 ----------
  // pH = 7.6（黑色，最左，止于 PO2 = 100）
  pl(hill(22.0, 100, n: 2.7), col: INK, th: 4.2pt)
  // pH = 7.4（棕色，居中，止于 PO2 = 120）
  pl(hill(32.0, 120, n: 2.5), col: TAN, th: 4.2pt)
  // pH = 7.2（栗色，最右，止于 PO2 = 128）
  pl(hill(46.0, 128, n: 2.2), col: MAR, th: 4.2pt)

  // ---------- 曲线标注 ----------
  t(955, 18, [pH = 7.6], size: 10.5pt, weight: "bold")
  t(1215, 24, [pH = 7.4], size: 10.5pt, weight: "bold", fill: TAN)
  t(1425, 62, [pH = 7.2], size: 10.5pt, weight: "bold", fill: MAR)
})
