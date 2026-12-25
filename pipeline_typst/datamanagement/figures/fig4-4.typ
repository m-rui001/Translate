// 原图 fig4-4.png：以 ASCII 编码查看文本文件（显示不可见空格）
#set page(width: 10cm, height: 10 * 283 / 345 * 1cm, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), size: 6.8pt, fill: luma(25))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 345
#let H = 283
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: 0.6pt + luma(170))
  draw.rect(P(0, 0), P(W, 22), fill: rgb("#eeeeee"), stroke: none)
  draw.rect(P(6, 3), P(170, 20), fill: white, stroke: 0.5pt + luma(170))
  draw.content(P(12, 11.5), text(size: 6.8pt, fill: luma(40), "un-secretaries-ASCII.txt ×"), anchor: "west")
  // 工具栏
  draw.rect(P(0, 22), P(W, 42), fill: rgb("#f4f4f4"), stroke: none)
  for i in range(0, 6) { draw.rect(P(10 + i * 23, 28), P(24 + i * 23, 36), fill: luma(190), stroke: none) }
  draw.rect(P(0, 42), P(26, H), fill: rgb("#f2f2f2"), stroke: none)
  draw.line(P(26, 42), P(26, H), stroke: 0.5pt + luma(180))
  let names = ("Aaliyah·Nin", "Aaron·Wilkinson", "Abagail·Preston", "Abbey·Ward", "Abbey·Wells", "Abbie·Hodges", "Abbie·Sutton", "Abbie·Townsend", "Abby·Morgan", "Abby·Robinson")
  for (i, n) in names.enumerate() {
    let y = 56 + i * 21
    draw.content(P(21, y), text(size: 6.2pt, fill: luma(120), str(i + 1)), anchor: "east")
    draw.content(P(34, y), text(size: 6.8pt, fill: luma(20), n), anchor: "west")
  }
})
