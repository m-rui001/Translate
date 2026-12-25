// 原图：figures/ch18_13.png（930×255px）。RStudio 数据查看器 `view()` 结果截图：
// 显示 SecondGame 学生在诗句窗口（ActivityNumber=5）内的行；橙色高亮行表示处于同一诗节窗口。
// 列：QEID / Condition / UserName / GroupName / ActivityNumber / text / Performance.Parameters / Design.Reasoning。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 930
#let H = 255
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 255 / 930 * 1cm, margin: 0pt, fill: white)

#let MONO = "Consolas"
#let INK = rgb("#1a1a1a")
#let fpx = 9.2 * 14.0 / W * 28.35 * 1pt

// 21 行数据（QEID 2464–2484）
#let rows = (
  ("2464", "SecondGame", "jackson p", "Hydraulic", "5", "I would look at the numbers and see how good each power source or control sensor was at each", "1", "1"),
  ("2465", "SecondGame", "samuel o", "Hydraulic", "5", "I had to weigh the pros and cons of each power source and sensor", "0", "0"),
  ("2466", "SecondGame", "shane t", "Hydraulic", "5", "So what did you guys choose as the best battery and sensor?", "0", "1"),
  ("2467", "SecondGame", "brandon f", "Hydraulic", "5", "The area covered by the NICA graph really stood out to me as the clear front runner", "0", "0"),
  ("2468", "SecondGame", "brandon f", "Hydraulic", "5", "The area covered by the NICA graph really stood out to me as the clear front runner", "0", "0"),
  ("2469", "SecondGame", "jackson p", "Hydraulic", "5", "The graphs gave us an approximation by showing the area that each individual battery type took.", "0", "0"),
  ("2470", "SecondGame", "samuel o", "Hydraulic", "5", "The helped illustrate which devices were good and bad with different attributes", "1", "1"),
  ("2471", "SecondGame", "shane t", "Hydraulic", "5", "They gave us a visual of the data, made it easier to compare them and see the best choice", "0", "0"),
  ("2472", "SecondGame", "casey f", "Hydraulic", "5", "@Brandon: I agree. It covers the most area on the graph.", "0", "0"),
  ("2473", "SecondGame", "jackson p", "Hydraulic", "5", "I agree with NICA too", "0", "0"),
  ("2474", "SecondGame", "samuel o", "Hydraulic", "5", "@Brandon: I agree, I like the NICA also", "0", "0"),
  ("2475", "SecondGame", "jackson p", "Hydraulic", "5", "when it came to the different attributes, i think that all were important in their own way but i think", "1", "0"),
  ("2476", "SecondGame", "casey f", "Hydraulic", "5", "Well not one sensor/sensor can be the best in every area so we had to sacrifice certain attributes.", "1", "1"),
  ("2477", "SecondGame", "samuel o", "Hydraulic", "5", "No, I just was mindful of the how one device scores relative to other ones", "0", "1"),
  ("2478", "SecondGame", "shane t", "Hydraulic", "5", "I also chose the NICA battery", "0", "1"),
  ("2479", "SecondGame", "brandon f", "Hydraulic", "5", "to agree on which power source and control sensor we should use", "0", "0"),
  ("2480", "SecondGame", "brandon f", "Hydraulic", "5", "to agree on which power source and control sensor we should use", "0", "0"),
  ("2481", "SecondGame", "jackson p", "Hydraulic", "5", "Test the battery out with an actual prototype", "0", "0"),
  ("2482", "SecondGame", "casey f", "Hydraulic", "5", "@Shane: I agree", "0", "0"),
  ("2483", "SecondGame", "jackson p", "Hydraulic", "5", "do more research on the nickel cadmium battery and see how we can optimize it", "0", "1"),
  ("2484", "SecondGame", "samuel o", "Hydraulic", "5", "design prototype", "0", "1"),
)

#context canvas({
  BG(P, W, H)
  // 表头
  let hd = ((10, "QEID", "west"), (62, "Condition", "west"), (132, "UserName", "west"), (212, "GroupName", "west"),
    (262, "ActivityNumber", "west"), (340, "text", "west"), (770, "Performance.Parameters", "west"), (842, "Design.Reasoning", "west"))
  for h in hd {
    let (x, s, a) = h
    draw.content(P(x, 8), text(font: MONO, size: fpx, fill: INK, weight: "bold")[#s], anchor: a, padding: 0pt)
  }
  // 行背景：2470 深橙，2471–2477 浅橙（同一诗句窗口）
  for i in range(21) {
    let y0 = 16 + i * 10.9
    if i == 6 {
      draw.rect(P(0, y0 + 10.9), P(W, y0), fill: rgb("#f8d5a8"), stroke: none)
    } else if i >= 7 and i <= 13 {
      draw.rect(P(0, y0 + 10.9), P(W, y0), fill: rgb("#fbe6cc"), stroke: none)
    }
  }
  // 数据行
  for (i, r) in rows.enumerate() {
    let y = 24 + i * 10.9
    draw.content(P(28, y), text(font: MONO, size: fpx, fill: INK)[#r.at(0)], anchor: "east", padding: 0pt)
    draw.content(P(40, y), text(font: MONO, size: fpx, fill: INK)[#r.at(1)], anchor: "west", padding: 0pt)
    draw.content(P(132, y), text(font: MONO, size: fpx, fill: INK)[#r.at(2)], anchor: "west", padding: 0pt)
    draw.content(P(212, y), text(font: MONO, size: fpx, fill: INK)[#r.at(3)], anchor: "west", padding: 0pt)
    draw.content(P(300, y), text(font: MONO, size: fpx, fill: INK)[#r.at(4)], anchor: "east", padding: 0pt)
    draw.content(P(340, y), text(font: MONO, size: fpx, fill: INK)[#r.at(5)], anchor: "west", padding: 0pt)
    draw.content(P(792, y), text(font: MONO, size: fpx, fill: INK)[#r.at(6)], anchor: "east", padding: 0pt)
    draw.content(P(868, y), text(font: MONO, size: fpx, fill: INK)[#r.at(7)], anchor: "east", padding: 0pt)
  }
  // 列分隔细线
  for x in (0, 30, 54, 126, 206, 258, 336, 700, 832) {
    draw.line(P(x, 14), P(x, H), stroke: 0.4pt + rgb("#d8d8d8"))
  }
})
