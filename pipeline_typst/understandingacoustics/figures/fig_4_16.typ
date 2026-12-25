// =====================================================================
// 图 4.16 —— 悬臂梁端部受横向力 F（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_16.png（796×264 px）
//
// 梁左端固定于阴影墙，自由端受向左的力 F；梁弯曲后自由端竖向位移 z(L)，
// 左端截面高 2a，自由端附近标出伸长量 ΔL 与总长 L。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 264
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 2.4pt)
#let thin = stroke(paint: ink, thickness: 1.0pt)
#let arrow = (end: "stealth", scale: 0.75)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 固定墙（斜线阴影） ----------
  draw.line(P(42, 96), P(42, 264), stroke: st)
  for i in range(0, 12) {
    let y = 104 + i * 14
    draw.line(P(42, y), P(4, y - 16), stroke: stroke(paint: ink, thickness: 1.0pt))
  }

  // ---------- 弯曲梁（两条曲线围成的等截面梁） ----------
  // 上表面：y_top(x) = 130 - 112*(x/655)^2 附近；下表面相近
  let top = ()
  let bot = ()
  for i in range(0, 161) {
    let x = 42 + (655 - 42) * i / 160
    let t = (x - 42) / 613
    let yt = 132 - 114 * calc.pow(t, 2.1)
    let yb = 186 - 136 * calc.pow(t, 2.1)
    top.push(P(x, yt))
    bot.push(P(x, yb))
  }
  // 填充并描边
  draw.line(..(top + bot.rev()), close: true, stroke: st, fill: white)
  // 右端封口粗线
  draw.line(P(655, 18), P(655, 50), stroke: st)
  // 左端与墙相接的截面
  draw.line(P(42, 132), P(42, 186), stroke: st)

  // ---------- F 箭头（作用在自由端） ----------
  draw.line(P(762, 40), P(668, 40), stroke: st, mark: arrow)
  draw.content(P(752, 22), text(size: 12pt, fill: ink, style: "italic", $F$), anchor: "center")

  // ---------- 左端 2a ----------
  draw.line(P(72, 96), P(72, 128), stroke: thin, mark: arrow)
  draw.line(P(72, 214), P(72, 188), stroke: thin, mark: arrow)
  draw.content(P(50, 160), text(size: 11pt, fill: ink, font: "Times New Roman")[2a], anchor: "center")

  // ---------- 右端 ΔL ----------
  draw.line(P(628, 68), P(628, 92), stroke: thin)
  draw.line(P(658, 60), P(658, 92), stroke: thin)
  draw.line(P(604, 78), P(626, 78), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.line(P(684, 78), P(662, 78), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(640, 108), text(size: 10pt, fill: ink, font: "Times New Roman")[ΔL], anchor: "center")

  // ---------- z(L) ----------
  draw.line(P(690, 32), P(792, 32), stroke: thin)
  draw.line(P(655, 208), P(792, 208), stroke: thin)
  draw.line(P(724, 36), P(724, 204), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.8))
  draw.content(P(766, 120), text(size: 11pt, fill: ink, font: "Times New Roman", style: "italic")[z(L)], anchor: "center")

  // ---------- 基准线与 L ----------
  draw.line(P(42, 208), P(796, 208), stroke: thin)
  draw.line(P(38, 196), P(38, 230), stroke: thin)
  draw.line(P(660, 196), P(660, 262), stroke: thin)
  draw.line(P(660, 238), P(660, 256), stroke: thin)
  draw.content(P(660, 250), text(size: 12pt, fill: ink, font: "Times New Roman", style: "italic")[L], anchor: "center")
})
