// 甲基化分段诊断图（6 面板）：各组甲基化比例、片段长度、片段数、得分密度、BIC/AIC。原图 2688×1536。
#set page(width: 13.1cm, height: 9.143cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 2688
#let P(x, y) = (x * u, (1536 - y) * u)

// 箱线图（在给定像素坐标系内）
#let boxplot(cx, w, q1, med, q3, lo, hi) = {
  draw.line(P(cx, lo), P(cx, hi), stroke: 1.4pt + black)
  draw.line(P(cx - w * 0.3, lo), P(cx + w * 0.3, lo), stroke: 1.4pt + black)
  draw.line(P(cx - w * 0.3, hi), P(cx + w * 0.3, hi), stroke: 1.4pt + black)
  draw.rect(P(cx - w / 2, q1), P(cx + w / 2, q3), fill: rgb("#d8d8d8"), stroke: 1.6pt + black)
  draw.line(P(cx - w / 2, med), P(cx + w / 2, med), stroke: 3pt + black)
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(2688, 1536), fill: white, stroke: none)

  // ============ 上排左：methylation per group ============
  draw.content(P(310, 42), text(size: 3.4pt, weight: "bold")[各分组甲基化], anchor: "center")
  let a-x0 = 80
  let a-x1 = 700
  let a-y0 = 60
  let a-y1 = 610
  let apx(v) = a-x0 + v / 0.95 * (a-x1 - a-x0)
  let apy(v) = a-y1 - v / 4.6 * (a-y1 - a-y0)
  draw.line(P(a-x0, a-y0), P(a-x1, a-y0), P(a-x1, a-y1), P(a-x0, a-y1), P(a-x0, a-y0), stroke: 1.4pt + black)
  for v in (0, 1, 2, 3, 4) {
    draw.line(P(a-x0, apy(v)), P(a-x0 - 8, apy(v)), stroke: 1.4pt + black)
    draw.content(P(a-x0 - 30, apy(v)), text(size: 3.0pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for v in (0.0, 0.2, 0.4, 0.6, 0.8) {
    draw.line(P(apx(v), a-y1), P(apx(v), a-y1 + 8), stroke: 1.4pt + black)
    draw.content(P(apx(v), a-y1 + 26), text(size: 2.9pt)[#v], anchor: "center")
  }
  boxplot(apx(0.08), 26, apy(0.16), apy(0.2), apy(0.34), apy(0.03), apy(0.68))
  boxplot(apx(0.38), 26, apy(1.25), apy(1.5), apy(2.45), apy(0.75), apy(3.6))
  boxplot(apx(0.79), 26, apy(2.9), apy(3.25), apy(3.6), apy(2.6), apy(3.95))
  boxplot(apx(0.85), 26, apy(3.35), apy(3.6), apy(4.05), apy(3.0), apy(4.4))
  draw.content(P(400, 660), text(size: 2.7pt)[甲基化], anchor: "center")

  // ============ 上排中：segment length per group ============
  draw.content(P(1050, 42), text(size: 3.4pt, weight: "bold")[各分组片段长度], anchor: "center")
  let b-x0 = 760
  let b-x1 = 1400
  let b-y0 = 60
  let b-y1 = 610
  let bpx(v) = b-x0 + (v - 1.5) / 4.5 * (b-x1 - b-x0)
  let bpy(v) = b-y1 - v / 4.8 * (b-y1 - b-y0)
  draw.line(P(b-x0, b-y0), P(b-x1, b-y0), P(b-x1, b-y1), P(b-x0, b-y1), P(b-x0, b-y0), stroke: 1.4pt + black)
  for v in (1, 2, 3, 4) {
    draw.line(P(b-x0, bpy(v)), P(b-x0 - 8, bpy(v)), stroke: 1.4pt + black)
    draw.content(P(b-x0 - 26, bpy(v)), text(size: 3.0pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for v in (2, 3, 4, 5) {
    draw.line(P(bpx(v), b-y1), P(bpx(v), b-y1 + 8), stroke: 1.4pt + black)
    draw.content(P(bpx(v), b-y1 + 26), text(size: 2.9pt)[#v], anchor: "center")
  }
  boxplot(bpx(3.05), 26, bpy(1.8), bpy(2.15), bpy(2.5), bpy(1.55), bpy(2.75))
  boxplot(bpx(3.1), 26, bpy(2.05), bpy(2.3), bpy(2.62), bpy(1.75), bpy(2.9))
  boxplot(bpx(3.7), 26, bpy(2.15), bpy(2.95), bpy(3.35), bpy(1.95), bpy(3.55))
  boxplot(bpx(4.6), 26, bpy(3.35), bpy(3.6), bpy(4.0), bpy(2.9), bpy(4.3))
  draw.content(P(1080, 660), text(size: 2.7pt)[log10（长度，bp）], anchor: "center")

  // ============ 上排右：number of segments ============
  draw.content(P(1800, 42), text(size: 3.4pt, weight: "bold")[片段数量], anchor: "center")
  let c-x0 = 1480
  let c-x1 = 2120
  let c-y0 = 60
  let c-y1 = 610
  let cpy(v) = c-y1 - v / 1500 * (c-y1 - c-y0)
  draw.line(P(c-x0, c-y0), P(c-x1, c-y0), P(c-x1, c-y1), P(c-x0, c-y1), P(c-x0, c-y0), stroke: 1.4pt + black)
  for v in (0, 500, 1000, 1500) {
    draw.line(P(c-x0, cpy(v)), P(c-x0 - 8, cpy(v)), stroke: 1.4pt + black)
    draw.content(P(c-x0 - 36, cpy(v)), text(size: 3.0pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  let vals = (600, 1250, 480, 1420)
  for (i, v) in vals.enumerate() {
    let xa = c-x0 + 40 + i * 140
    draw.rect(P(xa, cpy(v)), P(xa + 80, cpy(0)), fill: rgb("#b8b8b8"), stroke: 2pt + black)
    draw.content(P(xa + 40, c-y1 + 26), text(size: 3.0pt)[#(i + 1)], anchor: "center")
  }
  draw.content(P(1660, 660), text(size: 2.7pt)[片段分组], anchor: "center")
  draw.content(P(1400, 410), text(size: 2.7pt, rot(-90deg, reflow: true)[片段数量]), anchor: "center")

  // ============ 下排左：scores gSseg mean 密度 ============
  draw.content(P(310, 700), text(size: 3.4pt, weight: "bold")[gSseg 评分均值], anchor: "center")
  let d-x0 = 80
  let d-x1 = 700
  let d-y0 = 720
  let d-y1 = 1400
  let dpx(v) = d-x0 + (v + 0.1) / 1.15 * (d-x1 - d-x0)
  let dpy(v) = d-y1 - calc.min(v, 6.3) / 6.5 * (d-y1 - d-y0)
  draw.line(P(d-x0, d-y0), P(d-x1, d-y0), P(d-x1, d-y1), P(d-x0, d-y1), P(d-x0, d-y0), stroke: 1.4pt + black)
  for v in (0, 1, 2, 3, 4, 5, 6) {
    draw.line(P(d-x0, dpy(v)), P(d-x0 - 8, dpy(v)), stroke: 1.4pt + black)
    draw.content(P(d-x0 - 30, dpy(v)), text(size: 3.0pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(dpx(v), d-y1), P(dpx(v), d-y1 + 8), stroke: 1.4pt + black)
    draw.content(P(dpx(v), d-y1 + 26), text(size: 2.9pt)[#v], anchor: "center")
  }
  draw.content(P(400, 1470), text(size: 2.7pt)[gSseg 评分均值], anchor: "center")
  draw.content(P(40, 1060), text(size: 2.7pt, rot(-90deg, reflow: true)[密度]), anchor: "center")
  // 密度曲线：三个峰（0.08, 0.42, 0.86）
  let dens(x) = {
    let g(xx, mu, s) = calc.exp(-0.5 * calc.pow((xx - mu) / s, 2)) / (s * 2.5066)
    0.02 + 1.3 * g(x, 0.09, 0.035) + 1.1 * g(x, 0.42, 0.14) + 6.0 * g(x, 0.865, 0.045)
  }
  let curve = range(230).map(i => {
    let x = -0.1 + 1.15 * i / 229
    (dpx(x), dpy(dens(x)))
  })
  draw.line(..curve.map(p => P(p.at(0), p.at(1))), stroke: 2.0pt + black)

  // ============ 下排中：BIC vs components ============
  draw.content(P(1060, 700), text(size: 3.4pt, weight: "bold")[BIC], anchor: "center")
  let e-x0 = 760
  let e-x1 = 1400
  let e-y0 = 720
  let e-y1 = 1400
  let epx(v) = e-x0 + (v - 0.8) / 3.4 * (e-x1 - e-x0)
  let epy(v) = e-y1 - (v + 1200) / 5000 * (e-y1 - e-y0)
  draw.line(P(e-x0, e-y0), P(e-x1, e-y0), P(e-x1, e-y1), P(e-x0, e-y1), P(e-x0, e-y0), stroke: 1.4pt + black)
  for v in (-1000, 0, 1000, 2000, 3000) {
    draw.line(P(e-x0, epy(v)), P(e-x0 - 8, epy(v)), stroke: 1.4pt + black)
    draw.content(P(e-x0 - 44, epy(v)), text(size: 2.9pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for v in (1, 2, 3, 4) {
    draw.line(P(epx(v), e-y1), P(epx(v), e-y1 + 8), stroke: 1.4pt + black)
    draw.content(P(epx(v), e-y1 + 26), text(size: 3.0pt)[#v], anchor: "center")
  }
  draw.content(P(1080, 1470), text(size: 2.7pt)[主成分数量], anchor: "center")
  draw.content(P(720, 1060), text(size: 2.7pt, rot(-90deg, reflow: true)[BIC]), anchor: "center")
  // BIC（黑线三角形点）与 AIC（灰线）
  let bic = ((1, -1450), (2, 2550), (3, 3050), (4, 3600))
  let aic = ((1, -1500), (2, 850), (3, 2750), (4, 2820))
  for i in range(bic.len() - 1) {
    draw.line(P(epx(bic.at(i).at(0)), epy(bic.at(i).at(1))), P(epx(bic.at(i + 1).at(0)), epy(bic.at(i + 1).at(1))), stroke: 2.0pt + black)
  }
  for i in range(aic.len() - 1) {
    draw.line(P(epx(aic.at(i).at(0)), epy(aic.at(i).at(1))), P(epx(aic.at(i + 1).at(0)), epy(aic.at(i + 1).at(1))), stroke: 2.0pt + rgb("#a8a8a8"))
  }
  for (x, y) in bic {
    let cx = epx(x)
    let cy = epy(y)
    let d = 9 * u
    draw.line(P(cx, cy - d), P(cx + d, cy), P(cx, cy + d), P(cx - d, cy), close: true, fill: black, stroke: none)
  }
  // 图例
  draw.rect(P(1240, 1300), P(1380, 1390), fill: white, stroke: 1.4pt + black)
  draw.content(P(1254, 1316), text(size: 2.9pt)[BIC], anchor: "west")
  draw.content(P(1254, 1344), text(size: 2.9pt, fill: rgb("#a8a8a8"))[AIC], anchor: "west")
})
