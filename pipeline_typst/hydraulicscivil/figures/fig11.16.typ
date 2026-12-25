// =====================================================================
// 图 11.16 —— 两台串联相同泵的泵特性曲线与工作点
// 原图：figures/fig11.16.png（599×1040，上部残留图 11.15 与正文已裁去 y<560）
// 串联后扬程相加：泵曲线沿 H 方向加倍，工作点由 Q1 移至 Q1+2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 599
#let Y0 = 560
#let H = 480
#let k = kit(W, H, wcm: 11.0)
#let (P, rect, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let dash-pat = (5pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（原图 y = 本图 y + 560）
  draw.line(P(95, 420), P(95, 40), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.line(P(95, 420), P(540, 420), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(48, 45, [$H_p$], size: 14pt)
  txt(45, 92, [$H_("0/1+2")$], size: 14pt)
  txt(45, 235, [$H_("0/1")$], size: 14pt)
  txt(38, 310, [$H_"geo"$], size: 14pt)
  txt(540, 405, [$Q$], size: 14pt)

  // 串联（双泵）特性曲线：扬程相加
  curve(((95, 100), (160, 112), (230, 140), (300, 190), (360, 255), (420, 330), (470, 395), (500, 420)),
    stroke: st(ink, 1.6pt))
  // 单泵特性曲线
  curve(((95, 240), (160, 245), (230, 262), (300, 295), (360, 335), (420, 375), (470, 402), (505, 420)),
    stroke: st(ink, 1.6pt))
  // 管道特性曲线
  curve(((95, 310), (160, 305), (220, 297), (290, 288), (360, 280), (420, 270), (470, 258), (540, 245)),
    stroke: st(ink, 1.6pt))

  // 工作点
  draw.circle(P(335, 290), radius: 16 * u, fill: white, stroke: st(ink, 1.5pt))
  draw.circle(P(430, 230), radius: 16 * u, fill: white, stroke: st(ink, 1.5pt))
  draw.line(P(95, 295), P(395, 295), stroke: st(ink, 1.2pt, dash: dash-pat))
  draw.line(P(335, 305), P(335, 420), stroke: st(ink, 1.2pt, dash: dash-pat))

  txt(268, 208, [工作], size: 14pt)
  txt(268, 240, [点], size: 14pt)
})
