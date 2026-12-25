// ============================================================
// 图 41-9：把变更列表最终写入哈希映射并传播到更粗 LOD（849×626 像素）
// 灰色边框内伪代码：foreach 提交循环、while 合并链、if 父 LOD 传播。
// ============================================================
#set page(width: 849pt, height: 626pt, margin: 0pt)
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
  draw.rect(P(0, 0), P(849, 626), fill: white, stroke: none)
  draw.rect(P(22, 15), P(845, 600), fill: white, stroke: 1.2pt + black)
  // 缩进导引竖线
  draw.line(P(95, 95), P(95, 570), stroke: 0.8pt + rgb(180, 180, 180))
  draw.line(P(165, 210), P(165, 310), stroke: 0.8pt + rgb(180, 180, 180))
  draw.line(P(235, 435), P(235, 560), stroke: 0.8pt + rgb(180, 180, 180))

  draw.content(P(54, 45), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("/* Commit the changes to the hash map")])
  draw.content(P(760, 45), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("*/")])
  code-line(54, 80, (("foreach", "b"), (" Entry index c in TouchedList in parallel ", "i"), ("do", "b")))
  code-line(116, 115, (("clIndex", "i"), (" = ", "r"), ("Headers", "i"), ("[", "r"), ("c", "i"), ("].lastChange;", "r")))
  code-line(116, 150, (("totalChange", "i"), (" = emptyContribution();", "r")))
  code-line(116, 185, (("while", "b"), (" ", "r"), ("clIndex", "i"), (" != ", "r"), ("NO_PRECEDENT", "i"), (" ", "r"), ("do", "b")))
  code-line(186, 220, (("totalChange", "i"), (" = merge(", "r"), ("totalChange", "i"), (", ", "r"), ("ChangeList", "i"), ("[", "r"), ("clIndex", "i"), ("]);", "r")))
  code-line(186, 255, (("clIndex", "i"), (" = ", "r"), ("Headers", "i"), ("[", "r"), ("c", "i"), ("].lastChange;", "r")))
  code-line(116, 290, (("end", "b"),))
  code-line(116, 325, (("Payloads", "i"), ("[", "r"), ("c", "i"), ("] = merge(", "r"), ("Payloads", "i"), ("[", "r"), ("c", "i"), ("], ", "r"), ("totalChange", "i"), (");", "r")))
  draw.content(P(116, 360), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("/* Propagate the combined change to the next coarser LOD")])
  draw.content(P(745, 360), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("*/")])
  code-line(116, 395, (("if", "b"), (" ", "r"), ("hasParentLOD", "i"), ("(", "r"), ("c", "i"), (") ", "r"), ("then", "b")))
  code-line(186, 430, (("parentLODEntry", "i"), (" = getParentLODEntryIndex(", "r"), ("c", "i"), (");", "r")))
  code-line(186, 465, (("parentChangeRequest", "i"), (" = createChangeRequest(", "r"), ("parentLODEntry", "i"), (",", "r")))
  code-line(210, 500, (("totalChange", "i"), (");", "r")))
  code-line(186, 535, (("Reapply", "i"), (" algorithm with ", "r"), ("parentChangeRequest", "i"), (";", "r")))
  code-line(116, 570, (("end", "b"),))
  code-line(54, 600, (("end", "b"),))
  // 底部绿色分隔线
  draw.line(P(16, 617), P(832, 617), stroke: 4pt + rgb(0, 71, 49))
})
