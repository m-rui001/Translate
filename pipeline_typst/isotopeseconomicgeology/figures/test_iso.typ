#import "iso_lib.typ": *
#set page(width: 10cm, height: 6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1000
#let H = 600
#let u = 10cm / W
#context canvas({
  bg(u, W, H)
  ln(u, 100, 100, 900, 500, c: blue, w: 1.2pt)
  rc(u, 100, 100, 300, 200, fill: rgb("#eeeeee"))
  dk(u, 500, 300, 8, fill: red)
  txt(u, 500, 300, [测试 *文字*], size: 14pt)
  lines(u, 700, 200, ([第一行], [第二行]), size: 10pt, lh: 20)
})
