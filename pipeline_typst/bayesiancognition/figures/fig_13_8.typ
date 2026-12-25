// 图 13.8 —— 顺序决策中的信念状态与计划选择（原图 1038×304）
#import "_kit.typ": *
#let W = 1038
#let H = 304
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle, ellipse) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.ellipse)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 三阶段：信念 -> 计划 -> 行动
    let box(x, y, w, h, s) = {
      rect(x, y, x + w, y + h, fill: rgb("#f6f6f6"), stroke: st(ink, 1.0pt), radius: 8pt)
      txt(x + w / 2, y + h / 2, s, size: 9pt)
    }
    box(60, 90, 200, 120, [信念])
    box(400, 90, 200, 120, [规划])
    box(740, 90, 220, 120, [动作])
    arr((264, 150), (396, 150), col: ink, t: 1.2pt, scale: 0.55); txt(330, 132, [evaluate], size: 8pt)
    arr((604, 150), (736, 150), col: ink, t: 1.2pt, scale: 0.55); txt(670, 132, [执行], size: 8pt)
    arr((850, 216), (160, 216), col: rgb("#555555"), t: 1.0pt, scale: 0.5, dash: (4pt, 3pt))
    txt(500, 240, [观察结果], size: 8pt)
  })
}
