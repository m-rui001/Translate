// =====================================================================
// 图 ch11_fig05 —— 预测的沿海淹没区域与淹没强度热力图
// 原图 925×534：a 二值预测（黑底白点）；b SAR 灰底叠加彩色热力斑块
// 注：二值斑块与热力斑块按原图分布用确定性散点近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 534
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)

// 二值预测图（左）
#let binary-panel(x0, y0, pw, ph) = {
  rect(x0, y0, x0 + pw, y0 + ph, fill: black, stroke: 0.8pt)
  // 右侧及下部密集白斑，上部稀疏
  for i in range(700) {
    let r1 = rnd(i * 7 + 3)
    let r2 = rnd(r1 + 11)
    let fx = calc.rem(r1, 10000) / 10000
    let fy = calc.rem(r2, 10000) / 10000
    // 偏向右侧/下部
    let px = fx * fx * 0.45 + 0.45 + calc.rem(r1, 7) / 100
    let py = if fy > 0.35 { 0.55 + (fy - 0.35) * 0.68 } else { fy * 1.3 }
    if px < 0.99 and py < 0.99 {
      let s = 3 + calc.rem(r2, 4)
      ell(x0 + px * pw, y0 + py * ph, s * 1.4, s, fill: white, stroke: none)
    }
  }
  // y 轴纬度与 x 轴经度标注
  txt(x0 - 4, y0 + ph * 0.2, [30°N], size: 7.5pt, anchor: "east")
  txt(x0 - 4, y0 + ph * 0.52, [30′], size: 7.5pt, anchor: "east")
  txt(x0 - 4, y0 + ph * 0.96, [29°N], size: 7.5pt, anchor: "east")
  txt(x0 + pw * 0.24, y0 + ph + 18, [96°W], size: 7.5pt)
  txt(x0 + pw * 0.62, y0 + ph + 18, [40′], size: 7.5pt)
  txt(x0 + pw * 0.92, y0 + ph + 18, [20′], size: 7.5pt)
  // 色标
  let cbx = x0 + pw + 12
  rect(cbx, y0, cbx + 18, y0 + ph * 0.62, fill: white, stroke: 0.6pt)
  rect(cbx, y0 + ph * 0.62, cbx + 18, y0 + ph, fill: black, stroke: 0.6pt)
  txt(cbx + 24, y0 + 6, [1], size: 7pt, anchor: "west")
  txt(cbx + 24, y0 + ph * 0.62, [0], size: 7pt, anchor: "west")
  draw.content(P(cbx + 44, y0 + ph * 0.5), anchor: "center", text(size: 8pt, rotate(-90deg, reflow: true)[标签]))
}

// 热力图（右）
#let heat-panel(x0, y0, pw, ph) = {
  // 灰底 SAR 纹理
  rect(x0, y0, x0 + pw, y0 + ph, fill: rgb("#9a9a9a"), stroke: 0.8pt)
  for i in range(60) {
    for j in range(40) {
      let r = calc.rem((i * 37 + j * 91 + 3) * 1103515245 + 12345, 1000) / 1000
      let g = 0.52 + (r - 0.5) * 0.35
      rect(x0 + i * pw / 60, y0 + j * ph / 40, x0 + (i + 1) * pw / 60 + 0.5, y0 + (j + 1) * ph / 40 + 0.5, fill: rgb(g * 100%, g * 100%, g * 100%), stroke: none)
    }
  }
  // 热力斑块（蓝→绿→黄→红），集中右下方
  let blobs = (
    (0.72, 0.62, 0.10, 0.10), (0.78, 0.72, 0.09, 0.13), (0.68, 0.74, 0.08, 0.12),
    (0.82, 0.82, 0.07, 0.10), (0.64, 0.56, 0.05, 0.06), (0.70, 0.45, 0.05, 0.05),
    (0.34, 0.54, 0.06, 0.055), (0.46, 0.45, 0.05, 0.045), (0.58, 0.50, 0.05, 0.05),
    (0.42, 0.68, 0.045, 0.05), (0.55, 0.72, 0.05, 0.06), (0.60, 0.86, 0.05, 0.06),
    (0.50, 0.78, 0.04, 0.045), (0.74, 0.36, 0.04, 0.04), (0.30, 0.65, 0.04, 0.04),
  )
  for b in blobs {
    let bcx = x0 + b.at(0) * pw
    let bcy = y0 + b.at(1) * ph
    ell(bcx, bcy, b.at(2) * pw, b.at(3) * ph, fill: rgb("#3a6fc0"), stroke: none)
    ell(bcx, bcy, b.at(2) * pw * 0.68, b.at(3) * ph * 0.68, fill: rgb("#60c060"), stroke: none)
    ell(bcx, bcy, b.at(2) * pw * 0.42, b.at(3) * ph * 0.42, fill: rgb("#f0d020"), stroke: none)
    if b.at(0) > 0.62 and b.at(1) > 0.58 {
      ell(bcx, bcy, b.at(2) * pw * 0.2, b.at(3) * ph * 0.2, fill: rgb("#e04020"), stroke: none)
    }
  }
  // 倾斜的白色无数据边角
  poly(((x0, y0), (x0 + pw * 0.1, y0), (x0, y0 + ph * 0.14)), fill: white, stroke: none)
  poly(((x0 + pw, y0), (x0 + pw, y0 + ph * 0.10), (x0 + pw * 0.88, y0)), fill: white, stroke: none)
  // 坐标与比例
  txt(x0 - 4, y0 + ph * 0.2, [30°N], size: 7.5pt, anchor: "east")
  txt(x0 - 4, y0 + ph * 0.52, [30′], size: 7.5pt, anchor: "east")
  txt(x0 - 4, y0 + ph * 0.96, [29°N], size: 7.5pt, anchor: "east")
  txt(x0 + pw * 0.2, y0 + ph + 18, [96°W], size: 7.5pt)
  txt(x0 + pw * 0.55, y0 + ph + 18, [40′], size: 7.5pt)
  txt(x0 + pw * 0.86, y0 + ph + 18, [20′], size: 7.5pt)
  // 右侧比例尺刻度 0,50,100 km
  let sbx = x0 + pw + 10
  ln(((sbx, y0 + ph * 0.86), (sbx, y0 + ph * 0.26)), stroke: (paint: black, thickness: 2pt))
  for i in range(11) {
    let y = y0 + ph * (0.86 - i * 0.06)
    ln(((sbx + 4, y), (sbx + (if i == 0 or i == 5 or i == 10 { 12 } else { 8 }), y)), stroke: 0.7pt)
  }
  txt(sbx + 18, y0 + ph * 0.26, [100 km], size: 7pt, anchor: "west")
  txt(sbx + 18, y0 + ph * 0.56, [50], size: 7pt, anchor: "west")
  txt(sbx + 18, y0 + ph * 0.86, [0], size: 7pt, anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let pw = 340
  let ph = 400
  txt(46 + pw / 2, 24, [预测海岸洪水], size: 12pt, weight: "bold")
  binary-panel(46, 44, pw, ph)
  txt(46 + pw / 2, 476, [a], size: 12pt, weight: "bold")

  txt(520 + pw / 2, 24, [海岸洪水热力图], size: 12pt, weight: "bold")
  heat-panel(520, 44, pw, ph)
  txt(520 + pw / 2, 476, [b], size: 12pt, weight: "bold")
})
