// =====================================================================
// 图 12.6 —— 28 个变量间相关系数热力图
// 原图：figures/12.6.png（760×751）
// 色阶由绿（负相关）经黄到红（正相关）；两侧与底部为旋转变量名。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 751
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, rtxt, bg, st) = (K.P, K.L, K.line, K.rect, K.rtxt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(20), lang: "zh", region: "cn")

#context canvas({
  bg()
  let n = 28
  let x0 = 130
  let y0 = 40
  let sz = 20
  // 相关矩阵：利用三角函数生成对称的平滑相关块
  let grid(i, j) = {
    let d = calc.abs(i - j)
    let r = if i == j { 1.0 }
    else if d < 5 { 0.55 * calc.cos(d * 0.65) + 0.15 * calc.sin((i + j) * 0.4) }
    else { 0.32 * calc.sin(i * 0.5 + 0.3) * calc.cos(j * 0.42 - 0.2) }
    r
  }
  for i in range(n) {
    for j in range(n) {
      let r = grid(i, j)
      let col = if r > 0.75 { rgb("#d82020") } else if r > 0.45 { rgb("#e87820") } else if r > 0.15 { rgb("#e8d020") } else if r > -0.15 { rgb("#d8e878") } else if r > -0.4 { rgb("#80c840") } else { rgb("#18a028") }
      rect(x0 + j * sz, y0 + i * sz, x0 + (j + 1) * sz - 0.6, y0 + (i + 1) * sz - 0.6, fill: col, c: rgb(0, 0, 0, 0), w: 0.4)
    }
  }
  let names = ("V1", "V2", "V3", "V4", "V5", "V6", "V7", "V8", "V9", "V10", "V11", "V12", "V13", "V14", "V15", "V16", "V17", "V18", "V19", "V20", "V21", "V22", "V23", "V24", "V25", "V26", "V27", "V28")
  for i in range(n) {
    rtxt(x0 - 22, y0 + i * sz + sz / 2, 0deg, names.at(i), px: 17)
    rtxt(x0 + i * sz + sz / 2, y0 + n * sz + 24, 90deg, names.at(i), px: 17)
  }
})
