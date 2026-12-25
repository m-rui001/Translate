// =====================================================================
// 图 ch11_fig04 —— 飓风 Harvey 前后 SAR VV/VH 影像与淹没区预测对比（a~f）
// 原图 924×675：a/b VV 前后；c/d VH 前后；e 真实值；f 预测结果
// 注：SAR 灰度纹理与海岸线以矢量纹理近似重绘，二值图为示意分布
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 675
#let wcm = 13.5
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

// 在给定区域绘制灰度 SAR 纹理 + 海岸线
#let sar-panel(x0, y0, pw, ph, seed, bright) = {
  rect(x0, y0, x0 + pw, y0 + ph, fill: rgb("#7a7a7a"), stroke: 0.6pt)
  // 随机灰块纹理（模拟斑点噪声与陆地/水体差异）
  for i in range(90) {
    for j in range(56) {
      let r = calc.rem((i * 37 + j * 91 + seed * 17) * 1103515245 + 12345, 1000) / 1000
      let g = calc.max(0.0, calc.min(1.0, (if j > 42 and i > 62 { 0.9 } else { 0.42 + 0.2 * calc.sin(i * 0.7 + seed) }) + (r - 0.5) * 0.35))
      let is-bright = bright == 1 and r > 0.72
      let base = if is-bright { 0.95 } else { g }
      let col = rgb(base * 100%, base * 100%, base * 100%)
      rect(x0 + i * pw / 90, y0 + j * ph / 56, x0 + (i + 1) * pw / 90 + 0.5, y0 + (j + 1) * ph / 56 + 0.5, fill: col, stroke: none)
    }
  }
  // 海岸线（左下→右上斜线，右下角为白色水域）
  ln(((x0 + pw * 0.66, y0 + ph), (x0 + pw, y0 + ph * 0.62)), stroke: (paint: white, thickness: 1.4pt))
  poly(((x0 + pw * 0.66, y0 + ph), (x0 + pw, y0 + ph * 0.62), (x0 + pw, y0 + ph)), fill: white, stroke: none)
  // 坐标刻度
  txt(x0 - 4, y0 + ph * 0.28, [29°N], size: 6pt, anchor: "east")
  txt(x0 - 4, y0 + 8, [1°], size: 6pt, anchor: "east")
  for tx in (0.14, 0.5, 0.86) {
    ln(((x0 + pw * tx, y0 + ph), (x0 + pw * tx, y0 + ph + 3)), stroke: 0.5pt)
    if tx == 0.5 { txt(x0 + pw * tx, y0 + ph + 12, [96°W], size: 6pt) }
    if tx == 0.86 { txt(x0 + pw * tx, y0 + ph + 12, [30′], size: 6pt) }
    if tx == 0.14 { txt(x0 + pw * tx, y0 + ph + 12, [30′], size: 6pt) }
  }
  // 色标
  let cbx = x0 + pw + 10
  let cbh = ph
  for i in range(40) {
    let t = 1 - i / 39
    let c = rgb(t * 100%, t * 100%, t * 100%)
    rect(cbx, y0 + i / 40 * cbh, cbx + 14, y0 + (i + 1) / 40 * cbh + 1, fill: c, stroke: none)
  }
  rect(cbx, y0, cbx + 14, y0 + cbh, fill: none, stroke: 0.5pt)
  let tick-v = if bright == 0 { (0, -5, -10, -15, -20, -25) } else { (1, 0.5, 0) }
  for i in range(tick-v.len()) {
    let y = y0 + i / (tick-v.len() - 1) * cbh
    txt(cbx + 18, y, str(tick-v.at(i)), size: 5.8pt, anchor: "west")
  }
  draw.content(P(cbx + 44, y0 + cbh / 2), anchor: "center", text(size: 6.2pt, rotate(-90deg, reflow: true)[if bright == 0 { "NRCS（dB）" } else { "标签" }]))
}

// 二值标签图：黑底 + 白色斑点
#let 标签-panel(x0, y0, pw, ph, pred) = {
  rect(x0, y0, x0 + pw, y0 + ph, fill: black, stroke: 0.6pt)
  for i in range(1, 76) {
    for j in range(1, 48) {
      let r = calc.rem((i * 53 + j * 29 + (if pred { 7 } else { 0 })) * 1103515245 + 12345, 1000) / 1000
      let r2 = calc.rem((i * 91 + j * 17 + 5) * 1103515245 + 12345, 1000) / 1000
      // 陆地区域（下部及右侧）白点较多
      let frac = if j > 30 { 0.62 } else if i > 48 { 0.42 } else { 0.16 }
      if r < frac * (if pred { 0.9 } else { 1.0 }) and r2 > 0.2 {
        let s = pw / 76
        rect(x0 + i * s, y0 + j * ph / 48, x0 + (i + 0.6) * s, y0 + (j + 0.7) * ph / 48, fill: white, stroke: none)
      }
    }
  }
  // 海岸线
  ln(((x0 + pw * 0.66, y0 + ph), (x0 + pw, y0 + ph * 0.62)), stroke: (paint: rgb("#555555"), thickness: 0.8pt))
  txt(x0 - 4, y0 + ph * 0.28, [29°N], size: 6pt, anchor: "east")
  txt(x0 - 4, y0 + 8, [1°], size: 6pt, anchor: "east")
  let cbx = x0 + pw + 10
  rect(cbx, y0, cbx + 14, y0 + ph / 2, fill: white, stroke: 0.5pt)
  rect(cbx, y0 + ph / 2, cbx + 14, y0 + ph, fill: black, stroke: 0.5pt)
  txt(cbx + 18, y0, [1], size: 5.8pt, anchor: "west")
  txt(cbx + 18, y0 + ph / 2, [0], size: 5.8pt, anchor: "west")
  draw.content(P(cbx + 44, y0 + ph / 2), anchor: "center", text(size: 6.2pt, rotate(-90deg, reflow: true)[标签]))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let pw = 366
  let ph = 150
  let xs = (46, 500)
  // 标题
  txt(xs.at(0) + pw / 2, 8, [飓风 Harvey 前 VV 2017-08-05T00:26UTC], size: 7pt, weight: "bold")
  txt(xs.at(1) + pw / 2, 8, [飓风 Harvey 后 VV 2017-08-29T00:26UTC], size: 7pt, weight: "bold")
  sar-panel(xs.at(0), 28, pw, ph, 1, 0)
  sar-panel(xs.at(1), 28, pw, ph, 2, 1)
  txt(xs.at(0) + pw / 2, 206, [a], size: 8pt)
  txt(xs.at(1) + pw / 2, 206, [b], size: 8pt)

  txt(xs.at(0) + pw / 2, 228, [飓风 Harvey 前 VH 2017-08-05T00:26UTC], size: 7pt, weight: "bold")
  txt(xs.at(1) + pw / 2, 228, [飓风 Harvey 后 VH 2017-08-29T00:26UTC], size: 7pt, weight: "bold")
  sar-panel(xs.at(0), 246, pw, ph, 3, 0)
  sar-panel(xs.at(1), 246, pw, ph, 4, 1)
  txt(xs.at(0) + pw / 2, 424, [c], size: 8pt)
  txt(xs.at(1) + pw / 2, 424, [d], size: 8pt)

  txt(xs.at(0) + pw / 2, 448, [真实值], size: 9pt, weight: "bold")
  txt(xs.at(1) + pw / 2, 448, [SARCFMNet 淹没区预测], size: 9pt, weight: "bold")
  标签-panel(xs.at(0), 462, pw, ph, false)
  标签-panel(xs.at(1), 462, pw, ph, true)
  txt(xs.at(0) + pw / 2, 640, [e], size: 8pt)
  txt(xs.at(1) + pw / 2, 640, [f], size: 8pt)
})
