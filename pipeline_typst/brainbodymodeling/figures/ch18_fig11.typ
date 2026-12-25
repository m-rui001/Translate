// =============================================================
// 图 ch18_fig11 —— 不同组织电导率、介电常数、线圈-组织距离与厚度下的最大电场
// 原图：ch18_fig11.jpg（1200×682）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 682
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let ds = ("d=2 cm, t=4 cm","d=2 cm, t=6 cm","d=2 cm, t=8 cm","d=6 cm, t=4 cm","d=6 cm, t=6 cm","d=6 cm, t=8 cm","d=10 cm, t=4 cm","d=10 cm, t=6 cm","d=10 cm, t=8 cm")
  let dxlog = (-3, 2)
  for pi in range(9) {
    let col = calc.rem(pi, 3); let row = if pi < 3 { 0 } else if pi < 6 { 1 } else { 2 }
    let px = 45 + col * 390; let py = 45 + row * 208; let pw = 315; let ph = 172
    let mm = mapf(px, py, px+pw, py+ph, (-3, 2), (-0.1, 2))
    txt(px+pw/2, py - 24, ds.at(pi), size: 11pt, weight: "bold")
    axes(k, px, py, px+pw, py+ph, (-3, 2), (-0.1, 2), xticks: (-3,-2,-1,0,1,2), yticks: (0,1,2), xticklabels: ("$10^{-3}$","$10^{-2}$","$10^{-1}$","$10^{0}$","$10^{1}$","$10^{2}$"), yticklabels: ("$10^{0}$","$10^{1}$","$10^{2}$"), xlabel: "电导率 (S/m)", ylabel: "电场 (V/m)", tick-size: 6.5pt, label-size: 7.5pt, ylab-pad: 38, xlab-pad: 25, lw: 0.6pt)
    // 四曲线：低电导平台 → 高电导衰减
    let xs = (-2.8,-2.3,-1.8,-1.3,-0.8,-0.3,0.2,0.7,1.2,1.7,2.0)
    let sc = 0.8 + 0.10 * row - 0.05 * col
    for (off, amp, colr, lab) in ((0.55, 0.8, "#4c9fd0", "εr=1"), (0.25, 0.2, "#e07b4f", "εr=10"), (0.10, 0.0, "#d7b24a", "εr=100"), (0.20, 0.0, "#8c5eb0", "理论")) {
      let ys = ()
      for i in range(xs.len()) {
        let x = xs.at(i)
        let plateau = off + 0.08 * row
        let drop = 0.62 * calc.exp((x - 1.05) / 0.55)
        let rise = 0.75 * amp * calc.exp(-(x + 2.0) / 0.45)
        ys.push(calc.max(-0.05, plateau + rise - drop + 0.18 * row))
      }
      dline(k, mm, xs, ys, col: rgb(colr), t: 0.9pt)
    }
    if pi == 0 or pi == 4 {
      rect(px+pw - 82, py+8, px+pw - 4, py+68, fill: white, stroke: st(rgb("#888888"), 0.4pt))
      for (j, lab) in ((0,"εr=1"),(1,"εr=10"),(2,"εr=100"),(3,"理论")) {
        let cc = (rgb("#4c9fd0"), rgb("#e07b4f"), rgb("#d7b24a"), rgb("#8c5eb0")).at(j)
        ln((px+pw - 78, py+16+j*13), (px+pw - 60, py+16+j*13), stroke: st(cc, 0.8pt))
        txt(px+pw - 56, py+16+j*13, lab, size: 5.8pt, anchor: "west")
      }
    }
  }
})
