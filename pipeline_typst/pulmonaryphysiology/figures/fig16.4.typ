// =====================================================================
// 图 16.4 —— 温度对血红蛋白氧饱和曲线的影响（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.4.png（1500×1084 px）
// 横轴：PO2（mmHg，0–140）；纵轴：血红蛋白氧饱和度（%）。
// 温度降低时曲线左移（P50 降低，Hb 对 O2 亲和力增大）；
// 温度升高时曲线右移（P50 升高，氧释放增加）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1084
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

// 坐标换算：原点 (167, 876)；x 每 mmHg 9.34 px；y 每 1% 7.97 px
#let OX = 167
#let OY = 876
#let SX = 9.34
#let SY = 7.97
#let X(p) = OX + p * SX
#let Y(s) = OY - s * SY
// 由 Hill 方程生成一条饱和度曲线（p50：半饱和氧分压，n：Hill 系数）
#let hill(p50, xmax, n: 2.7, steps: 110) = {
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
  let xr = 1475
  let yt = 79
  pl(((OX, yt), (OX, OY), (xr, OY)), th: 2.4pt)
  // 横轴刻度 0–140，每 10 mmHg
  for i in range(15) {
    let x = X(i * 10)
    pl(((x, OY), (x, OY - 24)), th: 2pt)
    t(x, OY + 55, str(i * 10), size: 10pt)
  }
  // 纵轴刻度 0–100，每 10%
  for i in range(11) {
    let y = Y(i * 10)
    pl(((OX, y), (OX + 24, y)), th: 2pt)
    t(OX - 24, y + 7, str(i * 10), size: 10pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  t(820, 1002, [PO#sub[2]], size: 14pt, weight: "bold")
  t(820, 1058, [(mmHg)], size: 14pt, weight: "bold")
  draw.content(P(38, 500), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 14.5pt, weight: "bold", fill: INK)[血红蛋白饱和度 (%)]))

  // ---------- 6 条不同温度的氧解离曲线 ----------
  // 每条：(p50, 终止 PO2, 标签 x, 标签 y, 温度文字, 华氏文字)
  let curves = (
    (3.2, 22, 385, 14, "0°C", "(32°F)"),
    (6.0, 33, 520, 12, "10°C", "(50°F)"),
    (11.0, 54, 705, 34, "20°C", "(68°F)"),
    (17.5, 85, 955, 26, "30°C", "(86°F)"),
    (26.6, 105, 1170, 30, "38°C", "(100°F)"),
    (34.0, 118, 1285, 95, "43°C", "(109°F)"),
  )
  for (p50, xmax, lx, ly, tc, tf) in curves {
    pl(hill(p50, xmax), col: MAR, th: 3pt)
    t(lx, ly, tc, size: 10.5pt, weight: "bold")
    t(lx, ly + 50, tf, size: 9.5pt)
  }
})
