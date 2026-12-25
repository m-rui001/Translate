// 原图 fig5-4.png：Excel 的排序/筛选窗格（按 COUNTRY 筛选 Cameroon）
#set page(width: 9cm, height: 9 * 571 / 344 * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.2pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 344
#let H = 571
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f3f3f3"), stroke: 0.5pt + luma(170))
  draw.circle(P(24, 16), radius: 6 * u, fill: rgb("#ec6a5e"), stroke: none)
  draw.content(P(164, 18), text(size: 7pt, fill: luma(80), "国家"), anchor: "center")

  // 排序区
  draw.content(P(18, 58), text(size: 7.4pt, weight: "bold", fill: luma(30), "排序"), anchor: "west")
  draw.rect(P(18, 70), P(166, 106), fill: white, stroke: 0.6pt + luma(170))
  draw.content(P(28, 88), text(size: 7pt, fill: luma(35), "一个↓  升序"), anchor: "west")
  draw.rect(P(174, 70), P(324, 106), fill: white, stroke: 0.6pt + luma(170))
  draw.content(P(184, 88), text(size: 7pt, fill: luma(35), "Z↓  降序"), anchor: "west")
  draw.content(P(18, 128), text(size: 6.2pt, fill: luma(50), "按颜色："), anchor: "west")
  draw.rect(P(90, 116), P(300, 140), fill: white, stroke: 0.5pt + luma(180))
  draw.content(P(100, 128), text(size: 6.4pt, fill: luma(120), "无"), anchor: "west")
  draw.line(P(18, 154), P(324, 154), stroke: 0.6pt + luma(190))

  // 筛选区
  draw.content(P(18, 178), text(size: 7.4pt, weight: "bold", fill: luma(30), "筛选"), anchor: "west")
  draw.content(P(18, 204), text(size: 6.2pt, fill: luma(50), "按颜色："), anchor: "west")
  draw.rect(P(90, 192), P(300, 216), fill: white, stroke: 0.5pt + luma(180))
  draw.content(P(100, 204), text(size: 6.4pt, fill: luma(120), "无"), anchor: "west")
  // 条件行
  draw.rect(P(18, 230), P(170, 254), fill: white, stroke: 0.6pt + luma(170))
  draw.content(P(28, 242), text(size: 6.6pt, fill: luma(35), "等于"), anchor: "west")
  draw.content(P(156, 242), text(size: 5.6pt, fill: luma(60), "▾"), anchor: "center")
  draw.rect(P(180, 230), P(324, 254), fill: white, stroke: 1pt + rgb("#217346"))
  draw.content(P(190, 242), text(size: 6.6pt, fill: luma(35), "Cameroon"), anchor: "west")
  draw.content(P(310, 242), text(size: 5.6pt, fill: luma(60), "▾"), anchor: "center")
  // 与/或
  draw.circle(P(100, 278), radius: 5 * u, fill: rgb("#217346"), stroke: none)
  draw.circle(P(100, 278), radius: 2 * u, fill: white, stroke: none)
  draw.content(P(112, 278), text(size: 6.4pt, fill: luma(35), "与"), anchor: "west")
  draw.circle(P(154, 278), radius: 5 * u, fill: white, stroke: 0.7pt + luma(150))
  draw.content(P(166, 278), text(size: 6.4pt, fill: luma(35), "或"), anchor: "west")
  // 第二条件
  draw.rect(P(18, 300), P(170, 324), fill: white, stroke: 0.6pt + luma(170))
  draw.content(P(28, 312), text(size: 6.6pt, fill: luma(35), "选择一个"), anchor: "west")
  draw.rect(P(180, 300), P(324, 324), fill: white, stroke: 0.5pt + luma(180))
  draw.content(P(190, 312), text(size: 6.4pt, fill: luma(130), "请输入"), anchor: "west")
  // 搜索框
  draw.rect(P(18, 342), P(324, 366), fill: white, stroke: 0.5pt + luma(180))
  draw.content(P(30, 354), text(size: 6.4pt, fill: luma(130), "搜索"), anchor: "west")
  // 取值列表
  draw.rect(P(18, 378), P(324, 534), fill: white, stroke: 0.5pt + luma(180))
  draw.rect(P(40, 392), P(52, 404), radius: 2 * u, fill: rgb("#217346"), stroke: none)
  draw.line(P(43, 398), P(46, 401), P(50, 394), stroke: 1pt + white)
  draw.content(P(60, 398), text(size: 6.8pt, fill: luma(35), "（全选）"), anchor: "west")
  let vals = ("Afghanistan", "Albania", "Algeria", "American Samoa", "Andorra", "Angola")
  for (i, v) in vals.enumerate() {
    draw.rect(P(40, 414 + i * 20), P(52, 426 + i * 20), fill: white, stroke: 0.7pt + luma(150))
    draw.content(P(60, 420 + i * 20), text(size: 6.8pt, fill: luma(35), v), anchor: "west")
  }
  // 清除筛选按钮
  draw.rect(P(190, 540), P(312, 562), fill: white, stroke: 0.6pt + luma(170))
  draw.content(P(251, 551), text(size: 6.6pt, fill: luma(40), "清除筛选"), anchor: "center")
})
