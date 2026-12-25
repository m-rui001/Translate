// =============================================================
// 图 ch08_fig5 —— tsMS 模拟中 T12-IS、T12-LR、C5-IS 线圈位置与方向
// 原图：ch08_fig5.jpg（1200×613）
// 说明：沿脊柱 z 轴的归一化电场剖面按原图曲线形状手工量取。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 613
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let skin = rgb("#e7c7a3"); let dark = rgb("#c99e73"); let coil = rgb("#8a6a1f")
  for (i, title) in ((0, "T12-IS"), (1, "T12-LR"), (2, "C5-IS")) {
    let ox = 25 + i * 400
    // 头/颈
    ell(k, ox + 165, 95, 42, 55, fill: skin, stroke: st(dark, 0.9pt))
    rect(ox + 150, 140, ox + 182, 180, fill: skin, stroke: st(dark, 0.9pt))
    // 躯干
    pl(((ox+60, 190),(ox+115, 150),(ox+220, 150),(ox+280, 195),(ox+245, 290),(ox+255, 560),(ox+80, 560),(ox+90, 290)), fill: skin, stroke: st(dark, 0.9pt), close: true)
    // 腹部中线
    ln((ox+170, 205), (ox+170, 545), stroke: st(rgb("#d8b18a"), 1pt))
    // 线圈 / 电极位置
    if i == 0 { rect(ox+95, 180, ox+130, 225, fill: coil, stroke: st(ink, 0.8pt), radius: 4pt); rect(ox+210, 180, ox+245, 225, fill: coil, stroke: st(ink, 0.8pt), radius: 4pt) }
    if i == 1 { rect(ox+95, 280, ox+130, 330, fill: coil, stroke: st(ink, 0.8pt), radius: 4pt); rect(ox+210, 280, ox+245, 330, fill: coil, stroke: st(ink, 0.8pt), radius: 4pt) }
    if i == 2 { ell(k, ox+170, 205, 28, 35, fill: coil, stroke: st(ink, 0.8pt)) }
    txt(ox + 170, 595, title + " tsMS", size: 9.0pt, weight: "bold")
  }
})
