// 图 21.2 —— Kanizsa 的图像：“看不见的方框”与波浪条纹（原图 1040×798）
#import "_kit.typ": *
#let W = 1040
#let H = 798
#let K = kit(W, H, wcm: 14.0)
#let (txt, curve, rect) = (K.txt, K.curve, K.rect)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 顶部英文说明文字（原图自带）
    let para = [
      Kanizsa's 图像, redrawn here, can be concisely encoded 通过 postulating 一只 “invisible” inner 方形, 哪个 bounds the 黑色 circles within 它 (Kanizsa, 1985). 一自然, though 不 inevitable, 知觉 interpretation 是 that the inner 方形 lies 后方一只方形白色帧 (also 带有黑色 circles). The invisible 方形 provides 一只 brief (和 hence probable) encoding 的 where the 黑色 circles 有 been “cut off.” The 相同是真的 the equally invisible “outer 方形” that frames the 图像.
    ]
    txt(22, 16, para, size: 9pt, anchor: "north-west")
    // 左侧波浪黑条（竖直条带，边缘呈正弦波）
    let x0 = 182; let x1 = 500; let y0 = 154; let y1 = 786
    let n = 5
    for k in range(n) {
      let bx = x0 + k * (x1 - x0) / n
      let pts = range(0, 41).map(i => {
        let t = i / 40.0
        let y = y0 + t * (y1 - y0)
        let off = 18 * calc.sin(t * 5.6 + k * 0.9)
        (bx + off, y)
      })
      let ptsr = range(0, 41).map(i => {
        let t = 1 - i / 40.0
        let y = y0 + t * (y1 - y0)
        let off = 18 * calc.sin(t * 5.6 + k * 0.9)
        (bx + (x1 - x0) / n + off, y)
      })
      (K.polygon)(pts + ptsr, fill: rgb("#1a1a1a"), stroke: none)
    }
    // 右侧四条独立波浪线
    for k in range(4) {
      let bx = 548 + k * 60
      let pts = range(0, 41).map(i => {
        let t = i / 40.0
        (bx + 14 * calc.sin(t * 5.2 + k * 1.2), y0 + t * (y1 - y0))
      })
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(rgb("#1a1a1a"), 9pt))
    }
  })
}
