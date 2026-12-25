// 原图 fig5-6.png：更改数据透视表的汇总函数（字段设置对话框）
#set page(width: 10cm, height: 10 * 362 / 345 * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.4pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 345
#let H = 362
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f3f3f3"), stroke: 0.6pt + luma(170))
  draw.content(P(172, 18), text(size: 7.6pt, weight: "bold", fill: luma(35), "数据透视表字段"), anchor: "center")
  draw.content(P(20, 50), text(size: 6.4pt, fill: luma(45), "源字段：  PPP2005_40"), anchor: "west")
  draw.content(P(20, 76), text(size: 6.4pt, fill: luma(45), "字段名称："), anchor: "west")
  draw.rect(P(88, 62), P(326, 88), fill: white, stroke: 1.1pt + rgb("#217346"))
  draw.content(P(96, 75), text(size: 6.6pt, fill: luma(35), "PPP2005_40 计数"), anchor: "west")

  // 标签页
  draw.rect(P(56, 102), P(172, 122), fill: white, stroke: 0.5pt + luma(170))
  draw.rect(P(172, 102), P(286, 122), fill: white, stroke: 0.5pt + luma(170))
  draw.content(P(114, 112), text(size: 6.2pt, fill: luma(35), "汇总方式"), anchor: "center")
  draw.content(P(229, 112), text(size: 6.2pt, fill: luma(35), "显示方式"), anchor: "center")

  // 汇总函数列表
  draw.rect(P(26, 122), P(316, 298), fill: white, stroke: 0.5pt + luma(170))
  let funcs = ("求和", "计数", "平均值", "最大值", "最小值", "乘积", "数值计数", "标准偏差")
  for (i, f) in funcs.enumerate() {
    let y = 140 + i * 19
    if i == 1 { draw.rect(P(28, y - 9), P(314, y + 9), fill: rgb("#cde8d6"), stroke: none) }
    draw.content(P(40, y), text(size: 6.6pt, fill: luma(35), f), anchor: "west")
  }

  // 底部按钮
  draw.rect(P(20, 318), P(90, 342), fill: white, stroke: 0.6pt + luma(160))
  draw.content(P(55, 330), text(size: 6.4pt, fill: luma(40), "数字格式..."), anchor: "center")
  draw.rect(P(194, 318), P(250, 342), fill: white, stroke: 0.6pt + luma(160))
  draw.content(P(222, 330), text(size: 6.4pt, fill: luma(40), "取消"), anchor: "center")
  draw.rect(P(260, 318), P(326, 342), fill: rgb("#217346"), stroke: none)
  draw.content(P(293, 330), text(size: 6.4pt, fill: white, "确定"), anchor: "center")
})
