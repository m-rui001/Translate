// 图 18.2 —— 反事实眼跳实验的屏幕与时间轴（原图 1043×1433）
#import "_kit.typ": *
#let W = 1043
#let H = 1433
#let K = kit(W, H, wcm: 12.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 12.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 顶部黑色实验屏幕
    rect(60, 60, 980, 620, fill: rgb("#1a1a1a"), stroke: st(ink, 1.5pt))
    circle(300, 280, 70, fill: rgb("#6a8a4a"), stroke: st(rgb("#3a5a2a"), 1.2pt))
    circle(760, 460, 45, fill: rgb("#6a8a4a"), stroke: st(rgb("#3a5a2a"), 1.2pt))
    // 底部刻度与蓝色点
    ln((110, 560), (930, 560), stroke: st(white, 1.0pt))
    for i in range(31) { ln((120 + i * 26, 560), (120 + i * 26, 548), stroke: st(rgb("#aaa"), 0.8pt)) }
    circle(430, 536, 7, fill: rgb("#4a6ae0"), stroke: none)
    // 下方时间轴与柱
    for i in range(20) {
      let h = 20 + calc.rem(i * 31 + 13, 110)
      rect(180 + i * 32, 830 - h, 200 + i * 32, 830, fill: rgb("#2a4a8a"), stroke: none)
    }
    ln((110, 830), (930, 830), stroke: st(ink, 1.0pt))
    txt(520, 900, [时间], size: 9pt)
    // 说明文字
    let lines = ([左: 回溯线索在 500 ms], [右: 回溯线索在 1000 ms], [被试 report the 目标's 位置], [using 一只老鼠点击], [试次序列: 注视 -> 线索 -> 目标], [-> 反应 -> 反馈])
    for (i, s) in lines.enumerate() { txt(80, 980 + i * 36, s, size: 9pt, anchor: "west") }
  })
}
