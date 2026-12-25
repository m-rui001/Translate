// 图 6.9 —— 两种推断顺序下精确后验与 ADF 近似的 2×2 概率表（原图 1039×640）
#import "_kit.typ": *
#let W = 1039
#let H = 640
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 灰底背景块
    rect(34, 48, 522, 632, fill: rgb("#e4e4e4"), stroke: none)
    rect(562, 48, 1006, 632, fill: rgb("#e4e4e4"), stroke: none)
    let cell(x, y, vals, w: 70, h: 70) = {
      rect(x, y, x + w, y + h, fill: white, stroke: st(ink, 0.8pt))
      ln((x, y + h / 2), (x + w, y + h / 2), stroke: st(ink, 0.8pt))
      ln((x + w / 2, y), (x + w / 2, y + h), stroke: st(ink, 0.8pt))
      txt(x + w / 4, y + h / 4, vals.at(0), size: 9pt)
      txt(x + 3 * w / 4, y + h / 4, vals.at(1), size: 9pt)
      txt(x + w / 4, y + 3 * h / 4, vals.at(2), size: 9pt)
      txt(x + 3 * w / 4, y + 3 * h / 4, vals.at(3), size: 9pt)
    }
    let arrow(a, b) = (K.arr)(a, b, col: ink, t: 1.0pt, scale: 0.45)
    // 左半：Dependent first
    txt(178, 56, [依赖第一], size: 10pt)
    txt(112, 86, [精确], size: 10pt); txt(112, 104, [推断], size: 10pt)
    txt(378, 86, [ADF], size: 10pt)
    txt(32, 198, [先验], size: 9pt, angle: -90deg)
    cell(96, 128, (".25", ".25", ".25", ".25")); cell(350, 128, (".25", ".25", ".25", ".25"))
    txt(234, 170, [依赖], size: 9pt); txt(234, 188, [似然], size: 9pt)
    cell(202, 206, (".40", ".10", ".10", ".40"), w: 64, h: 62)
    arrow((130, 198), (130, 264)); arrow((380, 198), (380, 264))
    arrow((230, 270), (176, 290)); arrow((300, 270), (334, 290))
    txt(32, 340, [第一], size: 9pt, angle: -90deg); txt(32, 360, [后验], size: 9pt, angle: -90deg)
    cell(96, 300, (".40", ".10", ".10", ".40")); cell(350, 300, (".25", ".25", ".25", ".25"))
    txt(234, 352, [独立], size: 9pt); txt(234, 370, [似然], size: 9pt)
    cell(202, 388, (".40", ".10", ".40", ".10"), w: 64, h: 62)
    arrow((130, 372), (130, 450)); arrow((380, 372), (380, 450))
    arrow((230, 452), (176, 474)); arrow((300, 452), (334, 474))
    txt(32, 520, [第二], size: 9pt, angle: -90deg); txt(32, 540, [后验], size: 9pt, angle: -90deg)
    cell(96, 490, (".64", ".04", ".16", ".16")); cell(350, 490, (".40", ".10", ".40", ".10"))
    // 右半：Independent first
    txt(754, 56, [独立第一], size: 10pt)
    txt(650, 86, [精确], size: 10pt); txt(650, 104, [推断], size: 10pt)
    txt(906, 86, [ADF], size: 10pt)
    txt(556, 198, [先验], size: 9pt, angle: -90deg)
    cell(626, 128, (".25", ".25", ".25", ".25"), w: 64, h: 64); cell(884, 128, (".25", ".25", ".25", ".25"), w: 64, h: 64)
    txt(760, 166, [独立], size: 9pt); txt(760, 184, [似然], size: 9pt)
    cell(730, 202, (".40", ".10", ".40", ".10"), w: 60, h: 58)
    arrow((658, 198), (658, 264)); arrow((916, 198), (916, 264))
    arrow((754, 264), (700, 284)); arrow((820, 264), (856, 284))
    txt(556, 340, [第一], size: 9pt, angle: -90deg); txt(556, 360, [后验], size: 9pt, angle: -90deg)
    cell(626, 300, (".40", ".10", ".40", ".10"), w: 64, h: 64); cell(884, 300, (".40", ".10", ".40", ".10"), w: 64, h: 64)
    txt(760, 352, [依赖], size: 9pt); txt(760, 370, [似然], size: 9pt)
    cell(730, 388, (".40", ".10", ".10", ".40"), w: 60, h: 58)
    arrow((658, 372), (658, 450)); arrow((916, 372), (916, 450))
    arrow((754, 450), (700, 470)); arrow((820, 450), (856, 470))
    txt(556, 520, [第二], size: 9pt, angle: -90deg); txt(556, 540, [后验], size: 9pt, angle: -90deg)
    cell(626, 490, (".64", ".04", ".16", ".16"), w: 64, h: 64); cell(884, 490, (".54", ".14", ".26", ".06"), w: 64, h: 64)
  })
}
