// =====================================================================
// 图 4.17 —— 两端固定的拱形结构受水平推力 F（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_17.png（717×403 px）
//
// 拱线为抛物线/圆弧，两端固定；左右分别受水平推力 F；跨中附近取竖向截面，
// 标出高程 P、竖向坐标 z、水平距离 x 以及总跨长 L。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 403
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.6pt)
#let thick = stroke(paint: ink, thickness: 4.5pt)
#let thin = stroke(paint: ink, thickness: 1.0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 拱轴线（粗抛物线） ----------
  let arch = ()
  for i in range(0, 201) {
    let x = i * 717 / 200
    let t = (x - 358.5) / 358.5
    let y = 245 - 223 * (1 - t * t)
    arch.push(P(x, y))
  }
  draw.line(..arch, stroke: thick)

  // ---------- 水平基线 ----------
  draw.line(P(0, 245), P(717, 245), stroke: thin)

  // ---------- 左右推力 F ----------
  draw.line(P(55, 245), P(145, 245), stroke: st, mark: (end: "stealth", scale: 0.9))
  draw.content(P(72, 224), text(size: 11pt, fill: ink, style: "italic", $F$), anchor: "center")
  draw.line(P(610, 245), P(540, 245), stroke: st, mark: (end: "stealth", scale: 0.9))
  draw.content(P(636, 224), text(size: 11pt, fill: ink, style: "italic", $F$), anchor: "center")

  // ---------- 竖向截线 x=215 ----------
  draw.line(P(215, 52), P(215, 322), stroke: st)
  // P 引线指向截线与拱交点
  draw.line(P(170, 20), P(210, 42), stroke: thin, mark: (end: "stealth", scale: 0.7))
  draw.content(P(152, 20), text(size: 11pt, fill: ink, style: "italic", $P$), anchor: "center")

  // ---------- z 花括号（截线右侧） ----------
  draw.line(P(248, 64), P(262, 64), stroke: thin)
  draw.line(P(248, 222), P(262, 222), stroke: thin)
  draw.line(P(262, 68), P(262, 218), stroke: thin)
  draw.line(P(262, 143), P(278, 143), stroke: thin)
  draw.content(P(300, 143), text(size: 11pt, fill: ink, style: "italic", $z$), anchor: "center")

  // ---------- x 尺寸 ----------
  draw.line(P(0, 305), P(215, 305), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.75))
  draw.line(P(0, 290), P(0, 320), stroke: thin)
  draw.line(P(215, 290), P(215, 320), stroke: thin)
  draw.content(P(122, 290), text(size: 11pt, fill: ink, style: "italic", $x$), anchor: "center")

  // ---------- L 跨长 ----------
  draw.line(P(0, 363), P(717, 363), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.85))
  draw.line(P(0, 340), P(0, 382), stroke: thin)
  draw.line(P(717, 340), P(717, 382), stroke: thin)
  draw.content(P(358, 363), text(size: 12pt, fill: ink, style: "italic", $L$), anchor: "center")
})
