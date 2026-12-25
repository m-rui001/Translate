// ---------------------------------------------------------------------
// 图 3（表）  各设计模型的过程步骤与阶段归属
// 原图：472420_1_En_3_Tab1_HTML.png（1358×1170）
// 结构：15 行设计模型 × 7 个步骤列，按 5 级灰度区分阶段；底部图例
// ---------------------------------------------------------------------
#import "_kit.typ": *

#let W = 1358
#let H = 1170
#let xs = (1, 323, 464, 614, 754, 904, 1054, 1204, 1355)
#let ys = (2, 46, 105, 165, 271, 331, 391, 474, 533, 593, 676, 736, 796, 855, 914, 974, 1058)
// 灰度映射：0 白、1 浅灰、2 中灰、3 深灰、4 黑（对应五个阶段）
#let shades = (rgb("#ffffff"), rgb("#c8c8c8"), rgb("#5b5b5b"), rgb("#242424"), rgb("#060606"))
#let shades-i = (255, 200, 91, 36, 6)
#let level(g) = {
  if g >= 240 { 0 } else if g >= 150 { 1 } else if g >= 70 { 2 } else if g >= 20 { 3 } else { 4 }
}

// 每行：模型名（粗体 + 副标题）、各步骤（标签与灰度值）
#let rows = (
  ("Human Centred Design Toolkit", "(IDEO, n.d.)", (("Hear", 255), ("Create", 200), ("Deliver", 36))),
  ("Acumen HCD Workshop", "(Acumen Fund, n.d.)", (("Discover", 255), ("Ideate", 200), ("Prototype", 91))),
  ("Design thinking - Business\nInnovation", "(Vianna, Vianna, Adler, Lucena, &\nRusso, 2012)", (("Immersion", 255), ("In-depth\nImmersion", 255), ("Analysis and\nsynthesis", 255), ("Ideation", 200), ("Prototyping", 91))),
  ("Design thinking", "(Cross, 2011)", (("Quantify\nproblem", 255), ("Generate\nconcepts", 200), ("Refine\nconcepts", 200), ("Select a concept", 200), ("Design", 91), ("当前", 36))),
  ("Design thinking for Educators", "(IDEO, 2012)", (("Discover", 255), ("Interpretation", 255), ("Ideation", 200), ("Experimentations", 91), ("Evolution", 6))),
  ("Basics Design 08 Design\nThinking", "(Ambrose, 2010)", (("Define", 255), ("Research", 255), ("Ideate", 200), ("Prototype", 91), ("Select", 91), ("Implement", 36), ("Learn", 6))),
  ("Double Diamond", "(Design Council, 2015)", (("Discover", 255), ("Define", 255), ("Develop", 200), ("Deliver", 36))),
  ("IDEO", "(Myerson, 2001)", (("Observations", 255), ("Brainstorming", 200), ("Rapid\nPrototyping", 91), ("Refining", 91), ("Implementation", 36))),
  ("Leading Public Sector\nInnovation", "(Bason, 2010)", (("Knowing", 255), ("Analysing", 255), ("Synthesising", 255), ("Creating", 91))),
  ("Service Design", "(Stickdorn & Schneider, 2011)", (("Exploration", 255), ("Creation", 91), ("Reflection", 91), ("Implementation", 36))),
  ("Collective Action toolkit", "(Frog, 2013)", (("Seek", 255), ("Imagine", 200), ("Make", 91), ("Plan", 36), ("Build", 36))),
  ("Bootleg Bootcamp", "(dschool, n.d.)", (("Empathise", 255), ("Define", 255), ("Ideate", 200), ("Prototype", 91), ("Test", 36))),
  ("dSchool", "(dSchool, 2009)", (("Understand", 255), ("Observe", 255), ("Point of\nView", 255), ("Ideate", 200), ("Prototype", 91), ("Test", 36))),
  ("Designing for growth", "(Liedtka & Ogilvie, 2011)", (("What is?", 255), ("What if?", 200), ("What wows?", 91), ("What works?", 36))),
  ("Business Model Generation", "(Osterwalder, Pigneur, & Clark,\n2010)", (("Mobilise", 255), ("Understand", 200), ("Design", 91), ("Implement", 36), ("Manage", 6))),
)

#fig(W, H, wcm: 14.5, h => {
  let (P, rect, ln, txt, lines) = (h.P, h.rect, h.ln, h.txt, h.lines)

  // ---- 表头 ----
  txt(10, 24, [模型], size: 9pt, anchor: "west", weight: "bold")
  txt(332, 24, [流程步骤], size: 9pt, anchor: "west", weight: "bold")

  // ---- 数据行 ----
  for (r, row) in rows.enumerate() {
    let (name, sub, steps) = row
    let y0 = ys.at(r + 1)
    let y1 = ys.at(r + 2)
    let ymid = (y0 + y1) / 2
    // 模型名与文献副标题
    let nm = name.split("\n")
    let sb = sub.split("\n")
    for (i, l) in nm.enumerate() {
      txt(8, y0 + 8 + i * 19, l, size: 5.9pt, weight: "bold", anchor: "west")
    }
    for (i, l) in sb.enumerate() {
      txt(8, y0 + 8 + nm.len() * 19 + i * 17, l, size: 5.4pt, anchor: "west")
    }
    // 步骤单元格
    for (c, step) in steps.enumerate() {
      let (label, g) = step
      let lv = level(g)
      let cx0 = xs.at(c + 1)
      let cx1 = xs.at(c + 2)
      rect(cx0, y0, cx1, y1, fill: shades.at(lv), stroke: none)
      let lab = label.split("\n")
      let col = if lv >= 2 { white } else { ink }
      let n = lab.len()
      let cy = ymid - (n - 1) * 8.5
      for (i, l) in lab.enumerate() {
        txt((cx0 + cx1) / 2, cy + i * 17, l, size: 5.6pt, fill: col)
      }
    }
  }

  // ---- 表格线 ----
  for y in ys {
    ln((xs.at(0), y), (xs.at(xs.len() - 1), y), stroke: st(ink, 1.1pt))
  }
  for x in xs {
    if x == 1 or x == 323 or x == 1355 {
      ln((x, ys.at(0)), (x, ys.at(ys.len() - 1)), stroke: st(ink, 1.1pt))
    } else {
      ln((x, ys.at(1)), (x, ys.at(ys.len() - 1)), stroke: st(ink, 1.1pt))
    }
  }

  // ---- 底部图例 ----
  let legend = (
    (65, "Context Framing Phase", 0),
    (349, "Ideation Phase", 1),
    (555, "Prototyping Phase", 2),
    (796, "Implementation Phase", 3),
    (1074, "Reframing Phase", 4),
  )
  let y0 = 1086
  let y1 = 1136
  for (x, label, lv) in legend {
    rect(x, y0, x + 47, y1, fill: shades.at(lv), stroke: st(ink, 2.2pt))
    txt(x + 52, (y0 + y1) / 2, label, size: 6.8pt, anchor: "west")
  }
})
