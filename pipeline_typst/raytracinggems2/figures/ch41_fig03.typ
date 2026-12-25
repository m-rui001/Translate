// ============================================================
// 图 41-3：空间哈希条目分配伪代码（849×686 像素）
// 灰色边框内 19 行代码：hashIndex/checksum 计算、原子 CAS 占坑、
// 有限搜索步数与冲突再哈希；关键字加粗、变量斜体、注释正体。
// ============================================================
#set page(width: 849pt, height: 686pt, margin: 0pt)
#set text(font: ("Consolas", "DejaVu Sans Mono"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 代码行绘制：逐 span 按等宽字宽前进。
// span 样式：r 正体、i 斜体、b 粗体、s 下标斜体（12pt）
#let cw = 10.71
#let cw-s = 6.9
#let code-line(x, y, spans, size: 22pt) = {
  let cx = x
  for sp in spans {
    let (txt, sty) = sp
    let adv = if sty == "s" { cw-s * txt.len() } else { cw * txt.len() }
    if sty == "r" {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: size)[#raw(txt)])
    } else if sty == "i" {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: size, style: "italic")[#raw(txt)])
    } else if sty == "b" {
      draw.content(P(cx, y), anchor: "west", text(font: "Consolas", size: size, weight: "bold")[#raw(txt)])
    } else {
      draw.content(P(cx, y + 2), anchor: "west", text(font: "Consolas", size: 14pt, style: "italic")[#raw(txt)])
    }
    cx += adv
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 686), fill: white, stroke: none)
  draw.rect(P(15, 15), P(833, 658), fill: white, stroke: 1.2pt + black)
  // 缩进导引竖线
  draw.line(P(65, 190), P(65, 615), stroke: 0.8pt + rgb(180, 180, 180))

  // 注释行（左侧注记 + 右侧闭合 */）
  let comment(y, x, s) = {
    draw.content(P(x, y), anchor: "west", text(font: "Consolas", size: 22pt)[#raw(s)])
    draw.content(P(790, y), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("*/")])
  }
  comment(41, 54, "/* Entry allocation")
  code-line(54, 75, (("hashIndex", "i"), (" = ", "r"), ("H", "i"), ("Wang", "s"), ("(", "r"), ("P", "i"), (")  mod hashMapEntryCount;", "r")))
  code-line(54, 106, (("checksum", "i"), (" = ", "r"), ("H", "i"), ("XORShift", "s"), ("(", "r"), ("P", "i"), (");", "r")))
  code-line(54, 138, (("searchSteps", "i"), (" = 0;", "r")))
  comment(170, 54, "/* Allow a limited number of searches to avoid deadlocks")

  // while 循环
  code-line(54, 204, (("while", "b"), (" ", "r"), ("searchSteps", "i"), (" < ", "r"), ("MAX_SEARCH_STEPS", "i"), (" ", "r"), ("do", "b")))
  code-line(92, 231, (("storedChecksum", "i"), (" = atomicCAS[", "r"), ("Headers", "i"), ("[", "r"), ("hashIndex", "i"), ("], ", "r"), ("checksum", "i"), (",", "r")))
  code-line(92, 265, (("EMPTY]);", "r"),))

  // 第一个 if
  code-line(92, 297, (("if", "b"), (" ", "r"), ("storedChecksum", "i"), (" == ", "r"), ("EMPTY OR ", "r"), ("storedChecksum", "i"), (" == ", "r"), ("checksum", "i"), (" ", "r"), ("then", "b")))
  draw.content(P(103, 332), anchor: "west", text(font: "Consolas", size: 22pt)[#raw("/* The entry at that index was empty or already exists */")])
  code-line(131, 364, (("return", "b"), (" ", "r"), ("hashIndex", "i"), (";", "r")))
  code-line(92, 398, (("end", "b"),))

  // 第二个 if
  code-line(92, 430, (("if", "b"), (" ", "r"), ("storedChecksum", "i"), (" != ", "r"), ("checksum", "i"), (" ", "r"), ("then", "b")))
  comment(466, 103, "/* Collision found, compute another index")
  code-line(131, 498, (("hashIndex", "i"), (" = ", "r"), ("h", "i"), ("(", "r"), ("hashIndex", "i"), (") mod hashMapEntryCount;", "r")))
  code-line(131, 530, (("searchSteps", "i"), ("++;", "r")))
  code-line(92, 565, (("end", "b"),))

  code-line(54, 601, (("end", "b"),))
  code-line(54, 635, (("return", "b"), (" ", "r"), ("NOT_FOUND", "i"), (";", "r")))

  // 底部绿色分隔线
  draw.line(P(16, 671), P(832, 671), stroke: 4pt + rgb(0, 71, 49))
})
