// =====================================================================
// 图 7.49 —— 代码片段示例（上）与空指针检查数对条件语句数的对数图（下）
// 原图：figures/7.49.png（761×1643 px）
// 上部为 C 语言 if/goto 代码片段；下部小图为 空指针检查 vs 条件语句 散点 + 红色拟合线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 761
#set page(width: W*1cm, height: 1643 * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let CY = rgb("#20C0C0")
#let RD = rgb("#D02020")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 1.1) * 43758.5453; v - calc.floor(v) }

#let code(x, y, lines) = {
  for (i, l) in lines.enumerate() {
    draw.content(P(x, y + i * 46), text(size: 11pt, font: "Courier New")[#l], anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(761, 1643), fill: white, stroke: none)
  code(40, 40, (
    "if (a != 1)",
    "    goto 100;",
    "b=1;",
    "c=2;",
    "100:",
    "d=3;",
  ))
  code(330, 40, (
    "if (a == 1)",
    "{",
    "    b=1;",
    "    c=2;",
    "}",
    "d=3;",
  ))
  code(40, 390, (
    "if ((c = *sp++) == 0)",
    "    goto error;",
    "if (c == '{') { ... }",
    "if (c == '}') { ... }",
    "if (c == '[') { ... }",
    "if (c == ']') { ... }",
    "if (c >= '1' && c <= '9') { ... }",
  ))
  // 下部散点图（按原图位置：左下大图，约 y=950–1520）
  let (x0, y0, x1, y1) = (230, 950, 700, 1520)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1pt + K)
  for (i, t) in ("1", "100", "10000").enumerate() {
    let x = x0 + i * (x1 - x0) / 2
    draw.line(P(x, y1), P(x, y1 + 8), stroke: 0.9pt + K)
    draw.content(P(x, y1 + 30), text(size: 9pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "100", "10000").enumerate() {
    let y = y1 - i * (y1 - y0) / 2
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 0.9pt + K)
    draw.content(P(x0 - 12, y), text(size: 9pt)[#t], anchor: "east")
  }
  draw.content(P(465, 1585), [条件语句], anchor: "center")
  draw.content(P(195, 1235), text(rotate(-90deg, reflow: true)[空指针检查], size: 9pt), anchor: "center")
  draw.line(P(x0, y1), P(x1, y0), stroke: 1.4pt + RD)
  for i in range(120) {
    let t = 0.02 + 0.96 * rnd(i + 1)
    let lx = t * 4
    let ly = calc.max(0, calc.min(4, lx + (rnd(i + 80) - 0.5) * 0.9 * (1 - 0.4 * t)))
    let px = x0 + lx / 4 * (x1 - x0)
    let py = y1 - ly / 4 * (y1 - y0)
    draw.line(P(px - 4, py), P(px + 4, py), stroke: 0.9pt + CY)
    draw.line(P(px, py - 4), P(px, py + 4), stroke: 0.9pt + CY)
  }
})
