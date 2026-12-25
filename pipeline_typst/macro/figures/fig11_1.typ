// =====================================================================
// 图 11.1 —— 债券存量与储蓄随时间的递减路径（T 时刻归零）
// 原图：pipeline_typst/macro/figures/fig11_1.png（1334×850 px）
// 上下两个面板共用时间轴；红色曲线从 b0 / s0 递减，在 T 时刻触及横轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 850 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)

// 曲线（原图像素坐标量取）
#let bond-curve = ((493,158),(520,160),(545,163),(580,173),(610,184),(640,202),(660,225),(676,258),(687,292),(693,320),(695,335))
#let sav-curve = ((493,512),(520,513),(545,515),(580,525),(610,536),(640,553),(660,575),(676,605),(687,632),(695,655))

#context canvas({
  draw.rect(P(0, 0), P(1334, 850), fill: white, stroke: none)

  // ---------- 上：债券 ----------
  draw.line(P(493, 333), P(493, 25), stroke: 0.7pt)
  draw.line(P(487, 36), P(493, 24), P(499, 36), close: true, fill: black, stroke: none)
  draw.line(P(493, 335), P(792, 335), stroke: 0.7pt)
  draw.line(P(782, 330), P(795, 335), P(782, 340), close: true, fill: black, stroke: none)
  draw.content(P(425, 38), text(size: 11pt, style: "italic")[债券], anchor: "center")
  draw.content(P(466, 160), text(size: 10pt)[#text(style: "italic")[b]#sub[0]], anchor: "center")
  draw.content(P(803, 335), text(size: 10pt, style: "italic")[t], anchor: "center")
  draw.content(P(693, 350), text(size: 10pt, style: "italic")[T], anchor: "center")
  draw.hobby(..bond-curve.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)

  // ---------- 下：储蓄 ----------
  draw.line(P(493, 403), P(792, 403), stroke: 0.7pt)
  draw.line(P(782, 398), P(795, 403), P(782, 408), close: true, fill: black, stroke: none)
  draw.line(P(493, 403), P(493, 707), stroke: 0.7pt)
  draw.line(P(487, 695), P(493, 708), P(499, 695), close: true, fill: black, stroke: none)
  draw.content(P(803, 403), text(size: 10pt, style: "italic")[t], anchor: "center")
  draw.content(P(693, 385), text(size: 10pt, style: "italic")[T], anchor: "center")
  draw.content(P(430, 700), text(size: 11pt, style: "italic")[储蓄], anchor: "center")
  draw.content(P(466, 513), text(size: 10pt)[#text(style: "italic")[s]#sub[0]], anchor: "center")
  draw.hobby(..sav-curve.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
})
