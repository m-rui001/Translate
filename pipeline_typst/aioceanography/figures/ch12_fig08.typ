// =====================================================================
// 图 ch12_fig08 —— DAU-Net 消融实验：VV/VH 与不同注意力/融合方式对比
// 原图 924×526：2×3 面板（VV、VH、DAU-Net_SA / DAU-Net_V / DAU-Net_VH / DAU-Net）
// 注：SAR 灰度纹理与二值海冰分布以矢量纹理/斑块近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 526
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)

#let panel-frame(x0, y0, pw, ph) = {
  rect(x0, y0, x0 + pw, y0 + ph, fill: white, stroke: 0.6pt)
  for i in range(7) {
    let x = x0 + 14 + i * (pw - 28) / 6
    ln(((x, y0), (x, y0 + 4)), stroke: 0.4pt)
    txt(x, y0 - 2, [17#(30 - i * 3)°W], size: 4.8pt)
    txt(x, y0 + ph + 6, [17#(30 - i * 3)°W], size: 4.8pt)
  }
  for i in range(5) {
    let y = y0 + ph - 10 - i * (ph - 20) / 4
    ln(((x0, y), (x0 + 4, y)), stroke: 0.4pt)
    ln(((x0 + pw - 4, y), (x0 + pw, y)), stroke: 0.4pt)
    txt(x0 - 3, y, [6#(i + 3)°N], size: 4.8pt, anchor: "east")
    txt(x0 + pw + 3, y, [6#(i + 3)°N], size: 4.8pt, anchor: "west")
  }
}

#let swath(x0, y0, pw, ph, kind, model) = {
  let A = (x0 + pw * 0.14, y0 + ph * 0.10)
  let B = (x0 + pw * 0.86, y0 + ph * 0.22)
  let Cc = (x0 + pw * 0.76, y0 + ph * 0.88)
  let D = (x0 + pw * 0.10, y0 + ph * 0.72)
  if kind == "灰色" {
    poly((A, B, Cc, D), fill: rgb("#6a6a6a"), stroke: 0.5pt)
    poly(((A.at(0), A.at(1) + ph * 0.34), (B.at(0), B.at(1) + ph * 0.26), (Cc.at(0), Cc.at(1)), (D.at(0), D.at(1))), fill: rgb("#333333"), stroke: none)
    // 中央亮冰区（白色斑块，偏上中）
    for i in range(340) {
      let r1 = rnd(i * 7 + 13 + model * 31)
      let r2 = rnd(r1 + 17)
      let uu = 0.22 + calc.rem(r1, 1000) / 1000 * 0.6
      let vv = 0.06 + calc.rem(r2, 1000) / 1000 * 0.46
      let px = x0 + pw * (0.14 + 0.72 * uu - 0.04 * vv)
      let py = y0 + ph * (0.10 + 0.12 * uu + 0.66 * vv)
      ell(px, py, 5.5, 3.8, fill: rgb("#d8d8d8"), stroke: none)
    }
  } else {
    poly((A, B, Cc, D), fill: black, stroke: 0.5pt)
    let cover = if kind == 0 { 0.52 } else if kind == 1 { 0.58 } else { 0.66 }
    for i in range(720) {
      let r1 = rnd(i * 5 + 11 + model * 53)
      let r2 = rnd(r1 + 7)
      let uu = calc.rem(r1, 1000) / 1000
      let vv = calc.rem(r2, 1000) / 1000
      let boundary = cover + 0.1 * calc.sin(uu * 8) + 0.06 * calc.sin(uu * 21)
      if vv < boundary {
        let px = x0 + pw * (0.14 + 0.72 * uu - 0.04 * vv)
        let py = y0 + ph * (0.10 + 0.12 * uu + 0.66 * vv)
        let s = 4.2 + calc.rem(r2, 5)
        ell(px, py, s, s * 0.78, fill: white, stroke: none)
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let pw = 286
  let ph = 212
  let gx = (16, 318, 620)
  let gy = (20, 286)
  let 标签s = ("a VV", "b VH", "c DAU-Net$_(SA)$", "d DAU-Net$_(V)$", "e DAU-Net$_(VH)$", "f DAU-Net")
  let kinds = ("灰色", "灰色", 0, 1, 2, 3)
  for idx in range(6) {
    let r = calc.floor(idx / 3)
    let c = calc.rem(idx, 3)
    let x = gx.at(c)
    let y = gy.at(r)
    panel-frame(x, y, pw, ph)
    swath(x, y, pw, ph, kinds.at(idx), idx)
    txt(x + pw / 2, y + ph + 20, 标签s.at(idx), size: 9pt)
  }
  // 图例
  let ly = 506
  rect(486, ly - 10, 520, ly + 8, fill: white, stroke: 0.7pt)
  txt(526, ly, [海冰], size: 7.5pt, anchor: "west")
  rect(596, ly - 10, 630, ly + 8, fill: black, stroke: 0.7pt)
  txt(636, ly, [水体], size: 7.5pt, anchor: "west")
})
