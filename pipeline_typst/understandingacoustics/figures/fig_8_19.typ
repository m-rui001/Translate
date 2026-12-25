// =====================================================================
// 图 8.19 —— 软件对话框 ThermophysicalProperties（空气、245.3 Hz、295.65 K）及计算结果
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_19.png（1118×187 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1118
#let Hp = 187
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "en")

#let ink = rgb("#1a1a1a")
#let panel = rgb("#f0f0f0")

#let field(x, y, w, label, val, dd: false, grey: false) = {
  if label != "" {
    draw.content(P(x, y + 12), text(size: 7.8pt, fill: ink)[#label], anchor: "west")
  }
  draw.rect(P(x + 78, y), P(x + 78 + w, y + 25), stroke: 0.5pt + luma(150), fill: if grey { luma(235) } else { white })
  draw.content(P(x + 84, y + 12), text(size: 7.8pt, fill: if grey { luma(130) } else { ink })[#val], anchor: "west")
  if dd {
    draw.rect(P(x + 78 + w - 18, y + 1), P(x + 78 + w - 1, y + 24), stroke: 0.5pt + luma(150), fill: luma(225))
    draw.line(P(x + 78 + w - 14, y + 10), P(x + 78 + w - 9, y + 15), P(x + 78 + w - 4, y + 10), stroke: 0.8pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ------- 标题栏 -------
  for i in range(0, 26) {
    let x = i * 43
    let t = i / 25
    let col = rgb(int(47 + (143 - 47) * t), int(111 + (183 - 111) * t), int(208 + (239 - 208) * t))
    draw.rect(P(x, 0), P(x + 43, 30), fill: col, stroke: none)
  }
  draw.rect(P(6, 6), P(26, 24), fill: rgb("#f4c63d"), stroke: 0.5pt + rgb("#7a5b00"))
  draw.line(P(10, 15), P(22, 15), stroke: 0.7pt + rgb("#7a5b00"))
  draw.content(P(34, 15), text(size: 9pt, fill: white)[热物性参数], anchor: "west")
  draw.rect(P(1032, 2), P(1062, 26), fill: rgb("#4d86dc"), stroke: 0.5pt + rgb("#2b5cab"))
  draw.line(P(1040, 18), P(1054, 18), stroke: 1.4pt + white)
  draw.rect(P(1064, 2), P(1092, 26), fill: rgb("#4d86dc"), stroke: 0.5pt + rgb("#2b5cab"))
  draw.rect(P(1071, 8), P(1085, 19), stroke: 1.2pt + white)
  draw.rect(P(1094, 2), P(1116, 26), fill: rgb("#e05545"), stroke: 0.5pt + rgb("#a52a1c"))
  draw.line(P(1099, 8), P(1111, 20), stroke: 1.4pt + white)
  draw.line(P(1111, 8), P(1099, 20), stroke: 1.4pt + white)

  // ------- 控件区 -------
  draw.rect(P(0, 30), P(Wp, Hp), fill: panel, stroke: 1pt + luma(110))
  field(8, 52, 66, "", "气体", dd: true)
  field(126, 52, 82, "", "空气", dd: true)
  field(240, 52, 68, "频率 (Hz):", "245.3")
  field(420, 52, 72, "温度 (K):", "295.65")
  field(670, 52, 88, "压力 (Pa):", "101325")
  field(900, 52, 44, "nL:", "0.5", grey: true)

  // ------- 输出文本区 -------
  draw.rect(P(8, 96), P(1112, 182), stroke: 0.6pt + luma(140), fill: white)
  let mono(body) = text(font: ("Consolas", "Noto Sans SC"), size: 7.5pt, body)
  draw.content(P(14, 108), mono[气体：空气，295.65 K，1.0133E+05 Pa], anchor: "west")
  draw.content(P(14, 128), mono[  gamma        a(m/s)      rho(kg/m^3)   cp(J/kg/K)    beta(1/K)      k(W/m/K)    Prandtl    mu(kg/s/m)], anchor: "west")
  draw.content(P(14, 146), mono[  1.4000       344.70       1.1939       1004.7      3.3824E-03     2.5901E-02   0.70804   1.8253E-05], anchor: "west")
  draw.content(P(14, 168), mono[频率=  245.30    Hz, delta_nu=  1.4085E-04 m, delta_kappa=  1.6739E-04 m], anchor: "west")
})
