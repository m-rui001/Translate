// ============================================================
// 图 47-14：裁切片段（527×117 像素）
// 上方为斜体残句 "random variable ξ₁."，深绿粗分隔线，
// 底部露出列表区间代码 "light list end - light list begin" 的上沿。
// ============================================================
#set page(width: 527pt, height: 117pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(527, 117), fill: white, stroke: none)
  draw.content(P(8, 32), anchor: "west", [random variable ξ#sub[1].])
  draw.line(P(0, 54), P(527, 54), stroke: 5pt + rgb(0, 71, 49))
  // 底部被裁切的代码行（仅露上半）
  draw.content(P(30, 118), anchor: "west",
    text(font: ("Consolas", "Noto Sans SC"), size: 26pt, style: "normal")[raw("[ light list end-light list begin ]")])
})
