// =====================================================================
// 图 4.3 —— 有用能与熵随时间的变化（能量品质的退化）
// 原图：figures/fig_4.3.png（878×533）
// 红线：Useful energy (E_useful) 下降；绿线：Entropy (E_useless) 上升。
// 纵轴：上为 more unstable、下为 more stable；横轴：time。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 878
#let H = 533
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, txt, u) = (k.P, k.ln, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.91pt, lang: "zh", region: "cn")

#let redc = rgb("#e01010")
#let greenc = rgb("#0c7a0c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（左竖、底横、右竖）
  ln((190, 48), (190, 478), stroke: st(ink, 1.4pt))
  ln((190, 478), (750, 478), stroke: st(ink, 1.4pt))
  ln((750, 48), (750, 520), stroke: st(ink, 1.4pt))

  // 轴标签
  txt(100, 20, [更多], size: 8.6pt, weight: "bold")
  txt(100, 58, [不稳定的], size: 8.6pt, weight: "bold")
  txt(822, 412, [更多], size: 7.42pt, weight: "bold")
  txt(822, 448, [稳定的], size: 7.42pt, weight: "bold")
  txt(450, 512, [时间], size: 9.38pt, weight: "bold")

  // 两条趋势线
  ln((230, 35), (735, 455), stroke: st(redc, 2.2pt),
     mark: (end: "stealth", scale: 0.7, fill: redc))
  ln((210, 470), (720, 30), stroke: st(greenc, 2.2pt),
     mark: (end: "stealth", scale: 0.7, fill: greenc))

  // 曲线标签
  txt(440, 46, [有用能量], size: 8.21pt, fill: redc, weight: "bold")
  txt(408, 96, [(E#sub[有用的])], size: 7.81pt, fill: redc, weight: "bold")
  txt(395, 388, [熵], size: 8.21pt, fill: greenc, weight: "bold")
  txt(398, 438, [(E#sub[无用])], size: 7.81pt, fill: greenc, weight: "bold")
})
