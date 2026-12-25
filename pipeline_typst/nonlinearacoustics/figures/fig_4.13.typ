// =====================================================================
// 图 4.13 —— 有限振幅波从正弦到锯齿波再到衰减的演化全过程（a–h）
// 原图：figures/fig_4.13.png（970×595 px）
//   (a) x=0 源波形；(b) 畸变显现；(c) x=x̄ 激波形成；(d) x=π/2 x̄ 最大激波振幅；
//   (e) x=3x̄ 完整锯齿；(f) 衰减锯齿；(g) 开始弥散；(h) 老年期
// 坐标沿用原图像素（左上原点，y 向下）；每个小图配一条带箭头的水平时间轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 970
#let H = 595
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.8pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 画带箭头的时间轴
#let taxis(y, x0, x1) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.1pt)
  draw.line(P(x1, y), P(x1 - 12, y - 5), stroke: 1.1pt)
  draw.line(P(x1, y), P(x1 - 12, y + 5), stroke: 1.1pt)
}

// 小图通用：给定面板左边界 x0、基线 y0，画一条波形
#let wavepanel(x0, y0, kind) = {
  // 轴
  taxis(y0, x0, x0 + 235)
  let pts = ()
  if kind == 0 {
    // (a) 正弦（先波谷后波峰）
    for i in range(0, 121) {
      let t = i / 120
      pts.push((x0 + 8 + 220 * t, y0 + 105 * calc.sin(2 * calc.pi * (t - 0.16))))
    }
  } else if kind == 1 {
    // (b) 畸变：上升沿变陡、下降沿变缓
    for i in range(0, 121) {
      let t = i / 120
      let th = 2 * calc.pi * (t - 0.16)
      pts.push((x0 + 8 + 220 * (t + 0.035 * calc.sin(2 * th)), y0 + 108 * calc.sin(th)))
    }
  } else if kind == 2 {
    // (c) 激波形成：跃升接近垂直
    for i in range(0, 121) {
      let t = i / 120
      let th = 2 * calc.pi * (t - 0.16)
      pts.push((x0 + 8 + 220 * (t + 0.065 * calc.sin(2 * th) - 0.01 * calc.sin(4 * th)), y0 + 110 * calc.sin(th)))
    }
  } else if kind == 3 {
    // (d) 最大激波振幅：近似锯齿
    draw.line(P(x0 + 8, y0), P(x0 + 100, y0 + 108), stroke: 1.8pt)
    draw.line(P(x0 + 100, y0 + 108), P(x0 + 100, y0 - 118), stroke: 1.8pt)
    draw.line(P(x0 + 100, y0 - 118), P(x0 + 232, y0 + 28), stroke: 1.8pt)
  } else if kind == 4 {
    // (e) 完整锯齿
    draw.line(P(x0 + 8, y0 - 10), P(x0 + 105, y0 + 122), stroke: 1.8pt)
    draw.line(P(x0 + 105, y0 + 122), P(x0 + 105, y0 - 132), stroke: 1.8pt)
    draw.line(P(x0 + 105, y0 - 132), P(x0 + 232, y0 + 32), stroke: 1.8pt)
  } else if kind == 5 {
    // (f) 衰减锯齿：振幅减小
    draw.line(P(x0 + 8, y0), P(x0 + 112, y0 + 48), stroke: 1.8pt)
    draw.line(P(x0 + 112, y0 + 48), P(x0 + 112, y0 - 52), stroke: 1.8pt)
    draw.line(P(x0 + 112, y0 - 52), P(x0 + 232, y0 + 16), stroke: 1.8pt)
  } else if kind == 6 {
    // (g) 开始弥散：台阶加长、跳变变缓
    draw.line(P(x0 + 8, y0 + 2), P(x0 + 95, y0 + 26), stroke: 1.8pt)
    draw.line(P(x0 + 95, y0 + 26), P(x0 + 127, y0 - 34), stroke: 1.8pt)
    draw.line(P(x0 + 127, y0 - 34), P(x0 + 232, y0 + 2), stroke: 1.8pt)
  } else {
    // (h) 老年期：几乎平直的小振幅波
    let pts8 = ()
    for i in range(0, 121) {
      let t = i / 120
      pts8.push((x0 + 8 + 224 * t, y0 - 5 * calc.sin(2 * calc.pi * (t - 0.05))))
    }
    // 在波前附近画微小台阶
    let pts9 = ()
    for i in range(0, 61) {
      let t = i / 60
      pts9.push((x0 + 8 + 224 * t, y0 + 6 * calc.sin(2 * calc.pi * t) - 4 * calc.tanh(8 * (t - 0.5))))
    }
    pline(pts9, stroke: 1.8pt)
  }
  if kind < 7 and kind != 3 and kind != 4 and kind != 5 and kind != 6 {
    pline(pts, stroke: 1.8pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上排 (a)–(d)：每个面板宽约 240 px，基线 y=130
  wavepanel(10, 130, 0)
  wavepanel(250, 130, 1)
  wavepanel(490, 130, 2)
  wavepanel(730, 130, 3)

  // 下排 (e)–(h)：基线 y=440
  wavepanel(10, 440, 4)
  wavepanel(250, 440, 5)
  wavepanel(490, 440, 6)
  wavepanel(730, 440, 7)

  // 文字标注
  draw.content(P(115, 280), text(size: 11pt)[（a）源波形], anchor: "center")
  draw.content(P(112, 332), text(size: 11pt)[x = 0], anchor: "center")

  draw.content(P(355, 280), text(size: 11pt)[（b）畸变渐趋显著], anchor: "center")

  draw.content(P(600, 280), text(size: 11pt)[（c）激波形成], anchor: "center")
  draw.content(P(600, 332), text(size: 11pt)[x = x̄], anchor: "center")

  draw.content(P(845, 280), text(size: 11pt)[（d）最大激波振幅], anchor: "center")
  draw.content(P(848, 360), text(size: 11pt)[x = #math.frac([$π$], [$2$]) x̄], anchor: "center")

  draw.content(P(115, 575), text(size: 11pt)[（e）完全锯齿波，x = 3x̄], anchor: "center")

  draw.content(P(355, 575), text(size: 11pt)[（f）衰减锯齿波], anchor: "center")

  draw.content(P(600, 575), text(size: 11pt)[（g）激波开始色散], anchor: "center")

  draw.content(P(845, 575), text(size: 11pt)[（h）老年期], anchor: "center")
})
