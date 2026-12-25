// =====================================================================
// 图 13.29 —— 12 个 SPEC CPU 基准在不同 gcc 版本下的性能变化百分比
// 原图：figures/13.29.png（752×884）
// 3 列 × 4 行小面板；红 + 与红色折线；横轴 gcc 版本 4.0~5.0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 752
#let H = 884
#let wcm = 12.5
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#d03030")
  let hdr = rgb("#f0c8a0")
  let names = ("255.vortex", "256.bzip2", "300.twolf", "252.eon", "253.perlbmk", "254.gap", "181.mcf", "186.crafty", "197.parser", "164.gzip", "175.vpr", "176.gcc")
  let base = (2, 2, 1, 4, 1, 1, 3, 1, 2, 1, 1, 1)
  for i in range(12) {
    let row = calc.div-euclid(i, 3)
    let col = calc.rem(i, 3)
    let x0 = 60 + col * 230
    let y0 = 20 + row * 215
    rect(x0, y0, x0 + 212, y0 + 28, fill: hdr, c: ink, w: 1.8)
    txt(x0 + 106, y0 + 14, names.at(i), px: 21)
    rect(x0, y0 + 30, x0 + 212, y0 + 180, fill: rgb("#f8f8f8"), c: ink, w: 1.8)
    // 折线：六个版本点
    let pts = ()
    for k in range(6) {
      let r = calc.fract(calc.sin((i * 9 + k) * 12.9898 + 0.4) * 43758.5453)
      let v = base.at(i) + (if k == 5 { 18 + 10 * r } else if k == 4 { 12 * r } else { 10 * r - 3 })
      let px = x0 + 16 + k * 36
      let py = y0 + 170 - v / 32 * 130
      pts.push((px, py))
      mark(px, py, kind: "plus", r: 5.5, c: redc, w: 2.0)
    }
    line(pts, c: redc, w: 2.0)
    txt(x0 + 106, y0 + 204, [4.0 4.1 4.2 4.3 4.4 5.0], px: 15)
    // 纵轴刻度
    txt(x0 - 4, y0 + 168, "0", px: 16, anchor: "east")
    txt(x0 - 4, y0 + 90, "30", px: 16, anchor: "east")
  }
  txt(376, 870, [gcc 版本], px: 26)
})
