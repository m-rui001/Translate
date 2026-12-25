// ============================================================
// 图 48-3：光线追踪流程文字链（Trace Rays → Sort Hits ... → Lighting）
// 原图为 849×79 像素的单行流程文字 + 底部深绿色分隔线。
// 坐标沿用原图像素（1pt = 1px），页面尺寸与原图一致。
// ============================================================
#set page(width: 849pt, height: 79pt, margin: 0pt)
#set text(font: ("Arial",), size: 25pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

// 像素坐标 → CeTZ 坐标（y 向下）
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(849, 79), fill: white, stroke: none)
  // 流程文字链（四段粗体文字，中间用右箭头连接）
  draw.content(P(423, 27), anchor: "center", {
    set text(weight: "bold", size: 20.8pt)
    [Trace Rays #h(0.42em)#text(weight: "regular", size: 18pt)[→]#h(0.42em) Sort Hits by Material #h(0.42em)#text(weight: "regular", size: 18pt)[→]#h(0.42em) Evaluate Materials #h(0.42em)#text(weight: "regular", size: 18pt)[→]#h(0.42em) Lighting]
  })
  // 底部深绿色分隔线
  draw.line(P(14, 65), P(836, 65), stroke: 5pt + rgb(0, 71, 49))
})
