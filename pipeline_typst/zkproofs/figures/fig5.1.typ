// =====================================================================
// 图 5.1 —— 公开币交互论证 →（一般化 Fiat–Shamir）→ 非交互论证
// 原图：figures/fig5.1.png（923×520）
// 左侧：P 与 V 的 g1/r1/…/gℓ 多轮交互；右侧：P_FS、随机预言机 R、V_FS。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 923
#let H = 520
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列标题
  txt(150, 45, [公开币], size: 13pt)
  txt(150, 76, [交互论证], size: 13pt)
  txt(585, 43, [非交互], size: 13pt)
  txt(585, 72, [论证], size: 13pt)

  // 粗黑块箭头 generically
  pl(((300, 35), (380, 35), (380, 18), (428, 58), (380, 98), (380, 80), (300, 80)), fill: ink, stroke: none, close: true)
  txt(350, 58, [一般地], size: 7pt, fill: white)

  // 左侧交互协议
  txt(290, 175, [$V$], size: 15pt, weight: "bold")
  let a = 0.8pt
  arr((45, 195), (220, 195), t: a, scale: 0.45)
  txt(135, 178, [$g_1$], size: 12pt)
  arr((220, 235), (45, 235), t: a, scale: 0.45)
  txt(135, 216, [$r_1$], size: 12pt)
  txt(135, 256, [$dots$], size: 12pt)
  arr((45, 300), (220, 300), t: a, scale: 0.45)
  txt(135, 282, [$g_(ell-1)$], size: 12pt)
  arr((220, 340), (45, 340), t: a, scale: 0.45)
  txt(135, 320, [$r_(ell-1)$], size: 12pt)
  arr((45, 395), (220, 395), t: a, scale: 0.45)
  txt(135, 378, [$g_ell$], size: 12pt)
  txt(35, 465, [各 $r_i$ 均匀随机], size: 11pt, anchor: "west")

  // 中间竖直虚线
  ln((350, 150), (350, 440), stroke: st(ink, 1.0pt, dash: "dashed"))

  // 右侧
  txt(420, 178, [$P_(F S)$], size: 13pt, weight: "bold")
  rect(490, 118, 725, 178, fill: white, stroke: st(ink, 1.4pt))
  txt(607, 148, [随机预言机 $R$], size: 12pt)
  txt(755, 178, [$V_(F S)$], size: 13pt, weight: "bold")
  arr((500, 240), (700, 240), t: a, scale: 0.45)
  txt(600, 220, [$g_1, dot.c, g_ell$], size: 12pt)
  txt(440, 275, [$r_1 = R(x,g_1)$], size: 12pt, anchor: "west")
  txt(440, 315, [$r_2 = R(x,g_1,g_2)$], size: 12pt, anchor: "west")
  txt(440, 345, [$dots$], size: 12pt, anchor: "west")
  txt(440, 380, [$r_i = R(x,g_1,dot.c,g_i)$], size: 12pt, anchor: "west")
})
