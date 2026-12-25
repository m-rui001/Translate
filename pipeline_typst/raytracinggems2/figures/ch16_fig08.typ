// ============================================================
// 图 16-8：着色器绑定表（Shader Binding Table）结构
// 顶部保留一行英文残句；表含 4 组 Shader Reference、Shader Data
// 列，以及 Ray Generation/Miss/Hit Group 0/Hit Group 1 记录。
// 坐标沿用原图 884×319 像素。
// ============================================================
#set page(width: 884pt, height: 319pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let olive = rgb(160, 196, 40)
#let dgray = rgb(70, 70, 70)
#let mgray = rgb(160, 160, 160)
#let lgray = rgb(200, 200, 200)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 319), fill: white, stroke: none)
  // 顶部英文残句
  draw.content(P(10, 24), anchor: "west", text(size: 22pt)[……在这里比在其他地方更频繁地出现问题。])

  // 表头（绿色）
  draw.rect(P(55, 128), P(830, 160), fill: olive, stroke: none)
  draw.content(P(442, 144), anchor: "center", text(size: 15pt, fill: white)[着色器绑定表])

  // 4 组，每组 2 列（Shader Reference / Shader Data）
  let cols = 8
  let cw = 95
  let x0 = 55
  // 子表头
  for k in range(cols) {
    let label = if calc.even(k) { "着色器引用" } else { "着色器数据" }
    draw.rect(P(x0 + k * cw, 160), P(x0 + (k + 1) * cw, 190), fill: rgb(235, 240, 220), stroke: 0.8pt + white)
    draw.content(P(x0 + (k + 0.5) * cw, 175), anchor: "center", text(size: 11pt)[#label])
  }
  // 数据行：每两列一组（Reference 空 / Data 记录块）
  let blocks = (
    (dgray, "着色器记录\n（光线生成）"),
    (lgray, "着色器记录\n（未命中）"),
    (dgray, "着色器记录\n（命中组 0）"),
    (mgray, "着色器记录\n（命中组 1）"),
  )
  for g in range(4) {
    let cx = x0 + (g * 2) * cw
    draw.rect(P(cx, 190), P(cx + cw, 240), fill: rgb(240, 240, 240), stroke: 0.8pt + white)
    let (fill, label) = blocks.at(g)
    draw.rect(P(cx + cw, 190), P(cx + 2 * cw, 240), fill: fill, stroke: 0.8pt + white)
    let txtcol = if fill == dgray { white } else { black }
    draw.content(P(cx + 1.5 * cw, 215), anchor: "center", text(size: 10pt, fill: txtcol)[#label])
  }
  draw.line(P(55, 160), P(830, 160), stroke: 1pt + white)
  draw.line(P(55, 190), P(830, 190), stroke: 1pt + white)
  draw.line(P(55, 240), P(830, 240), stroke: 1pt + white)

  draw.line(P(14, 292), P(870, 292), stroke: 4pt + rgb(0, 71, 49))
})
