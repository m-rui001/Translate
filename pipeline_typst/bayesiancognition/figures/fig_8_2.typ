// 图 8.2 —— 客体与特征层面的层级贝叶斯模型（原图 1126×457）
#import "_kit.typ": *
#let W = 1126
#let H = 457
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 左侧模型文字
    txt(30, 44, [Object-level], size: 8pt); txt(30, 62, [knowledge], size: 8pt)
    txt(30, 168, [Feature-level], size: 8pt); txt(30, 186, [knowledge], size: 8pt)
    txt(30, 278, [Object-level], size: 8pt); txt(30, 296, [observations], size: 8pt)
    arr((58, 70), (58, 150), col: ink, t: 1.0pt, scale: 0.5)
    arr((164, 196), (164, 262), col: ink, t: 1.0pt, scale: 0.5)
    // 顶部一组圆形节点（每个对象）
    let topx = (240, 330, 420, 510, 640, 760, 880, 1000)
    for (i, x) in topx.enumerate() {
      circle(x, 62, 16, fill: white, stroke: st(ink, 0.9pt))
      txt(x, 62, if i < 3 { [O" + str(i + 1)] } else if i == 7 { [O_new] } else { [⋯] }, size: 6.5pt)
      arr((x, 80), (x, 220), col: ink, t: 0.8pt, scale: 0.35)
    }
    // 中间特征分布矩阵：三组灰条
    for g in range(3) {
      let y0 = 236 + g * 34
      for c in range(28) {
        let x = 196 + c * 28
        let h = 14 + calc.rem(c * 7 + g * 5, 13)
        rect(x, y0, x + 18, y0 + h, fill: rgb("#333333"), stroke: none)
      }
    }
    // 底部对象观测
    let fx = (196, 282, 368, 452, 540, 660, 780, 900, 1000)
    for (i, x) in fx.enumerate() {
      circle(x, 398, 20, fill: white, stroke: st(ink, 0.9pt))
    }
    txt(640, 442, [⋯], size: 12pt)
  })
}
