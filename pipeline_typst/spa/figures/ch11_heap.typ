// =====================================================================
// 图 11.x —— 非平凡堆结构的程序变量示意（原图 ch11_heap.png，735×312 px）
// 三行变量 x、y、z 各指向一条堆单元链：
//   x → ○ → ○
//   y → ○ → ○ → ○ → ○
//   z → ○ → ○ → ○ → ○ → ○（末尾单元带自环）
// 并从 x 链末端斜向指向 y 链首单元。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let PW = 735
#let PH = 312
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 变量方框
#let vbox(x0, y0, x1, y1, name) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.5pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 14pt, weight: "bold", name), anchor: "center")
}

// 堆单元圆圈
#let cell(cx, cy) = draw.circle(P(cx, cy), radius: 20 * u, fill: white, stroke: 1.5pt)

// 带箭头的线
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.3pt,
  mark: (end: "stealth", fill: black, scale: 1.6))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 变量方框 ----
  vbox(89, 14, 130, 55, [x])
  vbox(89, 132, 130, 173, [y])
  vbox(89, 252, 130, 293, [z])

  // ---- 三行堆单元 ----
  let xrow = (228, 348)
  let yrow = (228, 348, 466, 586)
  let zrow = (228, 348, 466, 586, 704)
  for x in xrow { cell(x, 34) }
  for x in yrow { cell(x, 152) }
  for x in zrow { cell(x, 272) }

  // ---- x 行：x → ○ → ○ ----
  arr((130, 34), (208, 34))
  arr((248, 34), (328, 34))

  // ---- y 行：y → ○ → ○ → ○ → ○ ----
  arr((130, 152), (208, 152))
  arr((248, 152), (328, 152))
  arr((368, 152), (446, 152))
  arr((486, 152), (566, 152))

  // ---- z 行：z → ○ → ○ → ○ → ○ → ○ ----
  arr((130, 272), (208, 272))
  arr((248, 272), (328, 272))
  arr((368, 272), (446, 272))
  arr((486, 272), (566, 272))
  arr((606, 272), (684, 272))

  // ---- 从 x 行第二单元斜向下指向 y 行首单元 ----
  arr((343, 51), (226, 137))

  // ---- z 行末尾单元的自环（右侧矩形回路，箭头向下指入单元顶部）----
  draw.line(P(724, 272), P(733, 272), stroke: 1.3pt)
  draw.line(P(733, 272), P(733, 192), stroke: 1.3pt)
  draw.line(P(733, 192), P(704, 192), stroke: 1.3pt)
  draw.line(P(704, 192), P(704, 249), stroke: 1.3pt,
    mark: (end: "stealth", fill: black, scale: 1.6))
})
