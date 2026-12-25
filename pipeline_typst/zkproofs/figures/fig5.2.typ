// =====================================================================
// 图 5.2 —— 公开币交互协议 →（Fiat–Shamir）→ 非交互论证
// 原图：figures/fig5.2.png（826×392）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 826
#let H = 392
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, arr, txt) = (k.P, k.rect, k.ln, k.arr, k.txt)

#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(175, 35, [公开币], size: 13pt)
  txt(175, 65, [交互协议], size: 13pt)
  txt(600, 35, [非交互], size: 13pt)
  txt(600, 65, [论证], size: 13pt)

  // 左边缘被裁切的 P
  txt(25, 190, [$P$], size: 15pt, weight: "bold")
  txt(335, 190, [$V$], size: 15pt, weight: "bold")
  let lw = st(ink, 0.9pt)
  arr((70, 195), (245, 195), t: 0.9pt, scale: 0.45)
  txt(160, 175, [$alpha$], size: 13pt)
  arr((245, 250), (70, 250), t: 0.9pt, scale: 0.45)
  txt(160, 232, [$beta$], size: 13pt)
  arr((70, 302), (245, 302), t: 0.9pt, scale: 0.45)
  txt(160, 284, [$gamma$], size: 13pt)

  // 竖直虚线
  ln((375, 160), (375, 340), stroke: st(ink, 1.0pt, dash: "dashed"))

  txt(450, 190, [$P_(F S)$], size: 13pt, weight: "bold")
  rect(520, 130, 760, 200, fill: white, stroke: st(ink, 1.4pt))
  txt(640, 165, [随机预言机 $R$], size: 12pt)
  txt(785, 192, [$V_(F S)$], size: 13pt, weight: "bold")
  arr((520, 240), (725, 240), t: 0.9pt, scale: 0.45)
  txt(615, 220, [$alpha, beta, gamma$], size: 13pt)
  txt(410, 295, [$beta = R(x, alpha)$], size: 13pt, anchor: "west")
})
