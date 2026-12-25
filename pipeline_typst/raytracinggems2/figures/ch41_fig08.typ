// ============================================================
// 图 41-8：变更请求的生成（849×423 像素）
// 灰色边框内伪代码：为每条光线保留变更请求槽，atomicExch 写入
// lastChange，首个请求时把条目加入 TouchedList，最后写入 ChangeList。
// ============================================================
#set page(width: 849pt, height: 423pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let cw = 10.7
#let code-line(x, y, spans, size: 22pt) = {
  let cx = x
  for sp in spans {
    let (txt, sty) = sp
    let adv = cw * txt.len()
    if sty == "r" {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: size)[#raw(txt)])
    } else if sty == "i" {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: size, style: "italic")[#raw(txt)])
    } else {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: size, weight: "bold")[#raw(txt)])
    }
    cx += adv
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 423), fill: white, stroke: none)
  draw.rect(P(15, 15), P(833, 400), fill: white, stroke: 1.2pt + black)
  // 缩进导引线
  draw.line(P(115, 125), P(115, 390), stroke: 0.8pt + rgb(180, 180, 180))
  draw.line(P(254, 246), P(254, 330), stroke: 0.8pt + rgb(180, 180, 180))

  draw.content(P(54, 45), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("/* Change generation, typically included in the ray tracing")])
  draw.content(P(98, 82), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("kernel")])
  draw.content(P(790, 78), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("*/")])
  code-line(54, 120, (("foreach", "b"), (" ", "r"), ("Change request r in parallel", "i"), (" ", "r"), ("do", "b")))
  code-line(128, 160, (("requestIndex", "i"), (" = reserveChangeRequestSlot();", "r")))
  code-line(128, 195, (("r.previous", "i"), (" = atomicExch(", "r"), ("Headers", "i"), ("[", "r"), ("r.hashEntry", "i"), ("].lastChange,", "r")))
  code-line(150, 230, (("requestIndex", "i"), (");", "r")))
  code-line(128, 265, (("if", "b"), (" ", "r"), ("r.previous", "i"), (" == ", "r"), ("NO_PRECEDENT", "i"), (" ", "r"), ("then", "b")))
  code-line(268, 303, (("TouchedList.enqueue(", "r"), ("r.hashEntry", "i"), (");", "r")))
  code-line(128, 338, (("end", "b"),))
  code-line(128, 373, (("ChangeList", "i"), ("[", "r"), ("requestIndex", "i"), ("] = ", "r"), ("r", "i"), (";", "r")))
  code-line(54, 385, (("end", "b"),))
  // 底部绿色分隔线
  draw.line(P(16, 411), P(832, 411), stroke: 4pt + rgb(0, 71, 49))
})
