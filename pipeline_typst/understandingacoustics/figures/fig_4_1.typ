// =====================================================================
// 图 4.1 —— 单向受压杆件的变形（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_1.png（809×337 px）
//
// 杆件原始高 h、长 l，受压后高度变为 h-Δh、长度缩短 Δl；两侧均布拉力 F
// 以多个水平箭头表示（左侧向左、右侧向右），虚线表示未压缩时的轮廓。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 809
#let H = 337
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 2.6pt)
#let thin = stroke(paint: ink, thickness: 1.3pt)
#let dash = (paint: ink, thickness: 1.2pt, dash: (5pt, 4pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 杆件（实线） ----------
  draw.rect(P(160, 10), P(600, 220), stroke: st, fill: white)
  // 虚线：未变形位置（右端多出 Δl）
  draw.line(P(165, 15), P(628, 15), stroke: dash)
  draw.line(P(165, 212), P(628, 212), stroke: dash)
  draw.line(P(628, 15), P(628, 212), stroke: dash)

  // ---------- 左侧均布力 F（向左箭头） ----------
  let ys = (32, 68, 104, 140)
  for (i, y) in ys.enumerate() {
    let x0 = 160
    let x1 = if i == 1 or i == 3 { 115 } else { 130 }
    draw.line(P(x0, y), P(x1, y), stroke: st, mark: (end: "stealth", scale: 0.9))
  }
  draw.content(P(98, 72), text(size: 12pt, fill: ink, font: ("Arial",))[F], anchor: "center")
  // ---------- 右侧均布力 F（向右箭头） ----------
  for (i, y) in ys.enumerate() {
    let x0 = 630
    let x1 = if i == 1 or i == 3 { 678 } else { 660 }
    draw.line(P(x0, y), P(x1, y), stroke: st, mark: (end: "stealth", scale: 0.9))
  }
  draw.content(P(700, 72), text(size: 12pt, fill: ink, font: ("Arial",))[F], anchor: "center")

  // ---------- 左：高度 h ----------
  draw.line(P(16, 10), P(160, 10), stroke: thin)
  draw.line(P(16, 220), P(160, 220), stroke: thin)
  draw.line(P(16, 14), P(16, 216), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.8))
  draw.content(P(8, 115), text(size: 13pt, fill: ink, style: "italic", font: "Times New Roman")[h], anchor: "center")

  // ---------- 右：高度 h-Δh ----------
  draw.line(P(660, 28), P(780, 28), stroke: thin)
  draw.line(P(660, 197), P(780, 197), stroke: thin)
  draw.line(P(755, 32), P(755, 193), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.8))
  draw.content(P(738, 112), text(size: 12pt, fill: ink, font: "Times New Roman")[h − Δh], anchor: "center")

  // ---------- 底部：长度 l ----------
  draw.line(P(160, 244), P(160, 275), stroke: thin)
  draw.line(P(600, 244), P(600, 275), stroke: thin)
  draw.line(P(164, 258), P(370, 258), stroke: thin, mark: (start: "stealth", scale: 0.8))
  draw.line(P(432, 258), P(596, 258), stroke: thin, mark: (end: "stealth", scale: 0.8))
  draw.content(P(400, 258), text(size: 13pt, fill: ink, style: "italic", font: "Times New Roman")[l], anchor: "center")

  // ---------- 底部：缩短量 Δl ----------
  draw.line(P(628, 244), P(628, 275), stroke: thin)
  draw.line(P(662, 258), P(634, 258), stroke: thin, mark: (end: "stealth", scale: 0.8))
  draw.content(P(700, 258), text(size: 11pt, fill: ink, font: "Times New Roman")[Δl], anchor: "center")
  draw.line(P(738, 258), P(636, 258), stroke: thin, mark: (end: "stealth", scale: 0.8))
})
