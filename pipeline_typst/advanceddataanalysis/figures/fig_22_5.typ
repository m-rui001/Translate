// 图 22.5：学术职业的因果图（能力→毕业→first→酒吧，性别→酒吧，产出uctivity↔citations↔酒吧）
#set page(width: 11cm, height: (11 * 372 / 339) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 339
#let H = 372
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let oval(x, y, w, h, body, size: 9pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), radius: (h / 2) * u, fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  oval(46, 28, 78, 40, [能力], size: 9pt)
  oval(46, 142, 78, 34, [毕业], size: 9pt)
  oval(46, 258, 70, 30, [第一], size: 9pt)
  oval(172, 258, 60, 30, [性别], size: 9pt)
  oval(172, 360, 66, 30, [酒吧], size: 9pt)
  oval(300, 142, 74, 30, [产出], size: 9pt)
  oval(300, 258, 70, 30, [引用], size: 9pt)
  darr(P(46, 48), P(46, 125))
  darr(P(46, 159), P(46, 243))
  darr(P(46, 273), P(140, 350))
  darr(P(192, 273), P(178, 345))
  darr(P(285, 152), P(240, 235))
  darr(P(285, 258), P(206, 258))
  darr(P(280, 258), P(285, 157))
})
