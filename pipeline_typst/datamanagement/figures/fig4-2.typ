// 原图 fig4-2.png：在文本编辑器中查看文本文件（空格与行尾符可见）
#set page(width: 11cm, height: 11 * 151 / 430 * 1cm, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), size: 8.2pt, fill: luma(30))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 430
#let H = 151
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部标签栏与工具栏
  draw.rect(P(0, 0), P(W, 26), fill: rgb("#eeeeee"), stroke: none)
  draw.rect(P(6, 4), P(178, 24), fill: white, stroke: 0.5pt + luma(180))
  draw.content(P(14, 14), text(size: 7.6pt, fill: luma(40), "un-secretaries.txt ×"), anchor: "west")
  for i in range(0, 5) {
    draw.rect(P(196 + i * 26, 9), P(212 + i * 26, 18), fill: luma(200), stroke: none)
  }
  // 行号与文本
  draw.rect(P(0, 26), P(34, H), fill: rgb("#f2f2f2"), stroke: none)
  draw.line(P(34, 26), P(34, H), stroke: 0.5pt + luma(190))
  let lines = (
    "这·是·文本·文件.¶",
    "这·是·该·第二·行·在·该·文本·文件.¶",
  )
  for (i, ln) in lines.enumerate() {
    let y = 48 + i * 22
    draw.content(P(28, y), text(size: 8pt, fill: luma(120), str(i + 1)), anchor: "east")
    draw.content(P(44, y), text(size: 8.4pt, fill: luma(20), ln), anchor: "west")
  }
  draw.rect(P(0, 0), P(W, H), stroke: 0.6pt + luma(180))
})
