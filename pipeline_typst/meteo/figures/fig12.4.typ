// =====================================================================
// 图 12.4 —— 大气模式中的气压、σ、混合垂直坐标（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig12.4.png（1027×1007 px）
//
// 四个面板（横轴 i = 0…100，纵轴气压 0…1000 hPa，向下增大）：
//   左上：气压坐标（水平蓝线）；右上：σ 坐标（红线随地形抬升）；
//   左下：混合坐标（绿线，近地面随地形、高层趋平）；
//   右下：三种坐标叠加。深褐色为地形。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1027
#let H = 1007
#let u = 13.0 / W
#set page(width: 13.0cm + 1pt, height: H * u * 1cm + 1pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")
#let c-green = rgb("#1f7a3a")
#let c-land = rgb("#5a2200")

// 各面板绘图区（像素）：(x0, x1, yt, yb)
#let panels = ((75, 452, 33, 428), (596, 973, 33, 428), (75, 452, 533, 927), (596, 973, 533, 927))

// 山地表面气压（以像素 y 表示）：山在 i=50 达峰，峰面约 600 hPa
#let terrain_y(x) = {
  let i = (x - 75) / 377 * 100
  let h = if i > 30 and i < 70 { 420 * (0.5 + 0.5 * calc.cos(calc.pi * (i - 50) / 20)) } else { 0 }
  1000 - h
}

#let drawpanel(ix, kind) = {
  let (x0, x1, yt, yb) = panels.at(ix)
  // 数据坐标 → 像素：p 为气压 hPa（0…1000）
  let py(p) = yt + (yb - yt) * p / 1000
  let px(i) = x0 + (x1 - x0) * i / 100
  // 地形
  let pts = ()
  for k in range(0, 101) {
    let i = k
    pts.push(P(px(i), py(terrain_y(px(i)))))
  }
  pts.push(P(px(100), py(1000)))
  pts.push(P(px(0), py(1000)))
  draw.line(..pts, fill: c-land, stroke: 1pt + c-ink, close: true)
  // 坐标框
  draw.rect(P(x0, yt), P(x1, yb), stroke: 1pt + c-ink)
  // 坐标曲线
  if kind == "p" {
    for p in range(100, 1000, step: 100) {
      draw.line(P(x0, py(p)), P(x1, py(p)), stroke: 0.9pt + c-blue)
    }
  } else if kind == "sigma" or kind == "hybrid" or kind == "both" {
    let col = if kind == "sigma" or kind == "both" { c-red } else { c-green }
    for k in range(1, 10) {
      let frac = k / 10
      let pts2 = ()
      for ii in range(0, 101) {
        let x = px(ii)
        let psurf = terrain_y(x)
        let pp = if kind == "sigma" or kind == "both" { frac * psurf } else { frac * (200 + (psurf - 200) * (1 - 0.8 * frac)) + 0 }
        pts2.push(P(x, py(pp)))
      }
      draw.line(..pts2, stroke: 0.9pt + col)
      if kind == "both" {
        let pts3 = ()
        for ii in range(0, 101) {
          let x = px(ii)
          let psurf = terrain_y(x)
          let pp = frac * (200 + (psurf - 200) * (1 - 0.75 * frac))
          pts3.push(P(x, py(pp)))
        }
        draw.line(..pts3, stroke: 0.9pt + c-green)
      }
    }
  } else if kind == "both" {
    for p in range(100, 1000, step: 100) {
      draw.line(P(x0, py(p)), P(x1, py(p)), stroke: 0.9pt + c-blue)
    }
  }
  // 刻度与轴标题
  for i in range(0, 101, step: 10) {
    draw.content(P(px(i), yb + 16), text(size: 8pt)[#i])
    draw.line(P(px(i), yb), P(px(i), yb - 4), stroke: 0.6pt + c-ink)
  }
  for p in range(0, 1001, step: 200) {
    draw.content(P(x0 - 8, py(p)), text(size: 8pt)[#p], anchor: "east")
  }
  draw.content(P((x0 + x1) / 2, yb + 36), text(size: 10pt)[$i$])
  if ix == 0 or ix == 2 {
    draw.content(P(x0 - 38, (yt + yb) / 2), rtext(-90deg, text(size: 11pt)[气压 (hPa)]))
  } else {
    draw.content(P(x0 - 38, (yt + yb) / 2), rtext(-90deg, text(size: 10pt)[气压 (hPa)]))
  }
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  drawpanel(0, "p")
  drawpanel(1, "sigma")
  drawpanel(2, "hybrid")
  drawpanel(3, "both")

  // ---- 面板标题 ----
  draw.content(P(92, 52), text(size: 11pt, fill: c-blue)[气压坐标])
  draw.content(P(612, 52), text(size: 11pt, fill: c-red)[$sigma$ 坐标], anchor: "west")
  draw.content(P(92, 552), text(size: 11pt, fill: c-green)[混合坐标], anchor: "west")
})
