// =====================================================================
// 图 11.15 —— 两台并联相同泵的泵特性曲线与工作点
// 原图：figures/fig11.15.png（584×355）
// 并联后流量相加：泵曲线沿 Q 方向加倍，工作点由 Q1 移至 Q1+2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 584
#let H = 355
#let k = kit(W, H, wcm: 12.0)
#let (P, rect, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let dash-pat = (5pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(75, 320), P(75, 40), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.line(P(75, 320), P(520, 320), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(38, 45, [$H_p$], size: 14pt)
  txt(48, 88, [$H_0$], size: 14pt)
  txt(42, 160, [$H_"geo"$], size: 14pt)
  txt(528, 308, [$Q$], size: 14pt)

  // 单泵特性曲线（左）与两台并联泵特性曲线（右，Q 加倍）
  curve(((75, 90), (120, 95), (160, 112), (200, 145), (240, 200), (270, 260), (295, 320)),
    stroke: st(ink, 1.6pt))
  curve(((75, 90), (160, 98), (240, 112), (310, 138), (370, 180), (420, 235), (460, 280), (490, 320)),
    stroke: st(ink, 1.6pt))

  // 管道特性曲线
  curve(((75, 162), (140, 155), (200, 146), (270, 132), (340, 112), (410, 88), (480, 68)),
    stroke: st(ink, 1.6pt))

  // 工作点
  draw.circle(P(190, 130), radius: 16 * u, fill: white, stroke: st(ink, 1.5pt))
  draw.circle(P(285, 130), radius: 16 * u, fill: white, stroke: st(ink, 1.5pt))
  draw.line(P(75, 130), P(330, 130), stroke: st(ink, 1.2pt, dash: dash-pat))
  draw.line(P(190, 146), P(190, 320), stroke: st(ink, 1.2pt, dash: dash-pat))
  draw.line(P(285, 146), P(285, 320), stroke: st(ink, 1.2pt, dash: dash-pat))

  txt(190, 338, [$Q_1$], size: 15pt)
  txt(290, 338, [$Q_("1+2")$], size: 15pt)
  txt(290, 80, [工作点], size: 14pt)
})
