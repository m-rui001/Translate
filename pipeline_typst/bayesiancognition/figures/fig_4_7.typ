// 图 4.7 —— 五种判断规则（Humans 与 ΔP、Power、Support、χ²）在 14 种 P(e+|c±) 组合下的表现（原图 1040×1165）
#import "_kit.typ": *
#let W = 1040
#let H = 1165
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let cpos = ("8/8","6/8","4/8","2/8","0/8","8/8","6/8","4/8","2/8","8/8","6/8","4/8","8/8","6/8","8/8")
    let cneg = ("8/8","6/8","4/8","2/8","0/8","6/8","4/8","2/8","0/8","4/8","2/8","0/8","2/8","0/8","0/8")
    // 顶部表头两行
    txt(30, 28, [$P(e+ | c+)$], size: 8pt)
    txt(30, 46, [$P(e+ | c-)$], size: 8pt)
    for i in range(15) {
      let x = 140 + i * 58
      txt(x, 28, cpos.at(i), size: 7.5pt)
      txt(x, 46, cneg.at(i), size: 7.5pt)
    }
    let rows = (
      ([人类], (39, 42, 36, 30, 11, 56, 46, 45, 34, 68, 54, 56, 74, 68, 86)),
      ([$Delta P$], (8, 8, 7, 6, 5, 28, 27, 27, 27, 46, 45, 45, 63, 63, 84)),
      ([效力], (9, 9, 8, 7, 6, 85, 43, 30, 23, 85, 56, 44, 84, 63, 84)),
      ([支持], (37, 26, 21, 17, 10, 44, 36, 31, 26, 53, 46, 50, 65, 62, 82)),
      ([$chi^2$], (9, 8, 7, 6, 5, 30, 22, 22, 31, 46, 41, 45, 64, 62, 82))
    )
    for (ri, (name, vals)) in rows.enumerate() {
      let y0 = 120 + ri * 205
      // 轴
      ln((140, y0 + 130), (900, y0 + 130), stroke: st(ink, 0.8pt))
      ln((140, y0), (140, y0 + 130), stroke: st(ink, 0.8pt))
      for t in (0, 50, 100) {
        let yy = y0 + 130 - t / 100 * 130
        ln((140, yy), (134, yy), stroke: st(ink, 0.7pt)); txt(126, yy, str(t), size: 7pt, anchor: "east")
      }
      txt(240, y0 + 28, name, size: 8.5pt)
      for (i, v) in vals.enumerate() {
        let x = 146 + i * 49.5
        let h = v / 100 * 128
        rect(x, y0 + 128 - h, x + 32, y0 + 128, fill: rgb("#222222"), stroke: none)
        if ri == 0 {
          // 误差棒
          ln((x + 16, y0 + 128 - h - 4), (x + 16, y0 + 128 - h + 4), stroke: st(ink, 0.7pt))
          ln((x + 10, y0 + 128 - h - 4), (x + 22, y0 + 128 - h - 4), stroke: st(ink, 0.7pt))
        }
      }
    }
  })
}
