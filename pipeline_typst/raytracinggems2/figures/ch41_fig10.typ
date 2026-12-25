// ============================================================
// 图 41-10：环境光遮蔽的 32 位载荷结构（885×329 像素）
// 上方为正文残句（含蓝色 Figure 41-10），框内为 struct Payload：
// 16 位遮挡计数与 16 位样本计数。
// ============================================================
#set page(width: 885pt, height: 329pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let cw = 10.7
#let code-line(x, y, spans) = {
  let cx = x
  for sp in spans {
    let (txt, sty) = sp
    if sty == "r" {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: 22pt)[#raw(txt)])
    } else if sty == "i" {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: 22pt, style: "italic")[#raw(txt)])
    } else {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: 22pt, weight: "bold")[#raw(txt)])
    }
    cx += cw * txt.len()
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(885, 329), fill: white, stroke: none)
  // 顶部正文残句
  draw.content(P(30, 34), anchor: "west", text(size: 18pt)[samples traced so far and the number of actual occlusions])
  draw.content(P(30, 58), anchor: "west", text(size: 18pt)[found (Figure #text(fill: rgb(40, 90, 190))[41-10]).])
  // 结构框
  draw.rect(P(55, 145), P(860, 300), fill: white, stroke: 1.2pt + black)
  draw.line(P(95, 178), P(95, 270), stroke: 0.8pt + rgb(180, 180, 180))
  code-line(68, 166, (("struct", "b"), (" ", "r"), ("Payload", "i"), (" ", "r"), ("contains", "b")))
  code-line(112, 205, (("uint16_t occlusions;", "r"),))
  code-line(112, 242, (("uint16_t sampleCount;", "r"),))
  code-line(68, 278, (("end", "b"),))
  // 底部绿色分隔线
  draw.line(P(16, 313), P(868, 313), stroke: 4pt + rgb(0, 71, 49))
})
