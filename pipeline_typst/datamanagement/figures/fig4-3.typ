// 原图 fig4-3.png：在 RStudio 中选择文件编码（下拉列表）
#set page(width: 9.5cm, height: 9.5 * 334 / 344 * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 7pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 344
#let H = 334
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let opts = ("自动检测", "UTF-8", "ISO-8859-1", "ISO-8859-2", "Windows-1252", "GBK", "ASCII", "系统默认")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: 0.6pt + luma(170))
  draw.rect(P(0, 0), P(W, 28), fill: rgb("#e9e9e9"), stroke: 0.6pt + luma(170))
  draw.content(P(12, 14), text(size: 8.2pt, weight: "bold", fill: luma(30), "选择文件编码"), anchor: "west")
  draw.content(P(326, 14), text(size: 8pt, fill: luma(80), "×"), anchor: "center")
  draw.content(P(16, 44), text(size: 7pt, fill: luma(50), "文件编码："), anchor: "west")
  // 下拉框
  draw.rect(P(82, 32), P(328, 56), fill: white, stroke: 1pt + rgb("#5a9fd4"))
  draw.content(P(90, 44), text(size: 7.4pt, fill: luma(30), "ASCII"), anchor: "west")
  draw.content(P(316, 44), text(size: 6pt, fill: luma(70), "▾"), anchor: "center")
  // 下拉列表
  draw.rect(P(82, 58), P(328, 232), fill: white, stroke: 0.6pt + luma(170))
  for (i, o) in opts.enumerate() {
    let y = 74 + i * 21
    if o == "ASCII" {
      draw.rect(P(84, y - 10), P(326, y + 10), fill: rgb("#d6e8f7"), stroke: none)
    }
    draw.content(P(92, y), text(size: 7.2pt, fill: luma(30), o), anchor: "west")
  }
  // 底部按钮
  draw.rect(P(210, 286), P(268, 310), fill: rgb("#5a9fd4"), stroke: none)
  draw.content(P(239, 298), text(size: 7.2pt, fill: white, "确定"), anchor: "center")
  draw.rect(P(278, 286), P(330, 310), fill: white, stroke: 0.6pt + luma(160))
  draw.content(P(304, 298), text(size: 7.2pt, fill: luma(40), "取消"), anchor: "center")
})
