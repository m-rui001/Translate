// =====================================================================
// 图 2.35 —— 带天线的浮标（配重与尺寸）（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_35.png（401×703 px）
//
// 细长浮标壳体（上端接天线），水面位于壳体中部；下部阴影段注有
// “Lots of weight”；右侧标总长 5.0 m，底部标直径 25cm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 401
#let H = 703
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)

// 斜线阴影矩形（45°）
#let hatch(x0, y0, x1, y1, step: 14) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
  let hh = y1 - y0
  let c = x0 - hh
  while c < x1 {
    let xa = calc.max(x0, c)
    let xb = calc.min(x1, c + hh)
    if xb > xa + 0.1 {
      draw.line(P(xa, y1 - (xa - c)), P(xb, y1 - (xb - c)), stroke: stroke(paint: ink, thickness: 1.0pt))
    }
    c += step
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 天线 ----------
  draw.line(P(234, 4), P(217, 162), P(251, 162), close: true, stroke: st, fill: white)
  draw.content(P(96, 12), text(size: 10.5pt, fill: ink, font: ("Arial",))[天线], anchor: "center")
  draw.line(P(112, 46), P(210, 46), stroke: st, mark: (end: "stealth", scale: 0.8))

  // ---------- 浮标壳体 ----------
  draw.rect(P(190, 162), P(300, 612), stroke: st, fill: white)
  // 下部配重阴影段（水面以下的下段）
  hatch(190, 440, 300, 612, step: 16)
  // 文字白色底衬（避免与阴影线重叠）
  draw.rect(P(200, 464), P(290, 548), fill: white, stroke: none)
  // 配重文字逐行居中
  draw.content(P(245, 482), text(size: 10pt, fill: ink, font: "Times New Roman")[大], anchor: "center")
  draw.content(P(245, 508), text(size: 10pt, fill: ink, font: "Times New Roman")[配], anchor: "center")
  draw.content(P(245, 534), text(size: 10pt, fill: ink, font: "Times New Roman")[重], anchor: "center")

  // ---------- 水面波浪线与标注 ----------
  let wave = ()
  for i in range(0, 121) {
    let x = 168 + i * 1.1
    let y = 280 + 4 * calc.sin(i * 0.35)
    wave.push(P(x, y))
  }
  draw.line(..wave, stroke: stroke(paint: ink, thickness: 1.3pt))
  draw.content(P(96, 262), text(size: 10.5pt, fill: ink, font: ("Arial",))[水], anchor: "center")
  draw.line(P(22, 276), P(160, 276), stroke: st)
  draw.content(P(96, 294), text(size: 10.5pt, fill: ink, font: ("Arial",))[线], anchor: "center")

  // ---------- 右侧 5.0 m 标注 ----------
  draw.line(P(300, 162), P(395, 162), stroke: st)
  draw.line(P(300, 612), P(395, 612), stroke: st)
  draw.line(P(345, 164), P(345, 330), stroke: st, mark: (start: "stealth", scale: 0.8))
  draw.line(P(345, 410), P(345, 610), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(345, 350), text(size: 11pt, fill: ink, font: ("Arial",))[5.0], anchor: "center")
  draw.content(P(345, 385), text(size: 11pt, fill: ink, font: ("Arial",))[m], anchor: "center")

  // ---------- 底部 25cm 标注 ----------
  draw.line(P(190, 620), P(190, 688), stroke: st)
  draw.line(P(300, 620), P(300, 688), stroke: st)
  draw.line(P(132, 655), P(186, 655), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.line(P(356, 655), P(304, 655), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(245, 654), text(size: 10.5pt, fill: ink, font: ("Arial",))[25cm], anchor: "center")
})
