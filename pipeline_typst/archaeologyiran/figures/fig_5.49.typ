// =====================================================================
// 图 5.49 —— 彩陶残片与纹样带（a–i）
// 原图：figures/fig_5.49.jpg（233×382）
// 说明：上、中部为带字母 a–i 的陶罐/残片线图，纹样以竖线、人字纹、
//       折线与斜线带表示；底部为整幅三角折线纹样带（e），附 5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 233
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.6pt)
#let ln2 = (paint: ink, thickness: 0.45pt)
#let bold = (paint: ink, thickness: 1.2pt)

// 残片外轮廓
#let frag(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)

// 字母标注（斜体小写）
#let lab(x, y, s) = draw.content(P(x, y), text(size: 6pt, style: "italic")[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左列 ----------
  // a：口沿残片
  draw.line(P(14, 6), P(70, 4), stroke: bold)
  draw.line(P(14, 6), P(16, 24), stroke: bold)
  draw.line(P(70, 4), P(68, 24), stroke: ln)
  draw.line(P(16, 24), P(52, 22), stroke: ln2)
  draw.line(P(46, 6), P(56, 22), stroke: ln2)
  lab(80, 22, "a")

  // b：带斜线纹的罐体残片
  draw.line(P(8, 56), P(74, 50), stroke: bold)
  draw.line(P(8, 56), P(14, 96), P(46, 102), P(66, 96), stroke: bold)
  draw.line(P(74, 50), P(66, 96), stroke: ln)
  for k in range(6) { draw.line(P(22 + k * 7, 60), P(28 + k * 7, 98), stroke: ln2) }
  draw.line(P(20, 62), P(64, 58), stroke: ln2)
  draw.line(P(18, 84), P(60, 78), stroke: ln2)
  lab(84, 94, "b")

  // c：人字纹残片
  draw.line(P(18, 126), P(68, 120), stroke: bold)
  draw.line(P(18, 126), P(20, 176), stroke: bold)
  draw.line(P(68, 120), P(66, 176), stroke: ln)
  for k in range(4) { draw.line(P(28 + k * 8, 132), P(44 + k * 8, 170), stroke: ln2) }
  draw.line(P(26, 140), P(52, 172), stroke: ln2)
  lab(84, 170, "c")

  // d：大罐（条纹沿脊线放射）
  let jar = ((10, 186), (58, 184), (74, 210), (92, 240), (96, 268), (70, 284), (22, 282), (4, 250), (0, 220), (4, 200))
  draw.line(..jar.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: bold)
  draw.line(P(10, 186), P(58, 184), stroke: bold)
  draw.line(P(6, 196), P(62, 193), stroke: ln2)
  // 斜线带（向中央汇聚）
  for k in range(5) { draw.line(P(70 + k * 4, 198), P(90 + k, 262 - k * 6), stroke: ln2) }
  for k in range(4) { draw.line(P(64 + k * 5, 196), P(58 - k * 2, 270 - k * 8), stroke: ln2) }
  for k in range(3) { draw.line(P(40 + k * 6, 200), P(12 + k * 5, 268 - k * 10), stroke: ln2) }
  lab(84, 282, "d")

  // ---------- 右列 ----------
  // f
  draw.line(P(126, 8), P(200, 6), stroke: bold)
  draw.line(P(126, 8), P(128, 62), P(170, 68), P(196, 58), stroke: ln)
  for k in range(6) { draw.line(P(150 + k * 7, 14), P(154 + k * 7, 64), stroke: ln2) }
  draw.line(P(148, 12), P(190, 64), stroke: ln2)
  lab(208, 66, "f")

  // g
  draw.line(P(130, 82), P(196, 78), stroke: bold)
  draw.line(P(130, 82), P(132, 128), P(170, 132), P(194, 122), stroke: ln)
  for k in range(5) { draw.line(P(146 + k * 8, 86), P(150 + k * 8, 128), stroke: ln2) }
  draw.line(P(140, 90), P(184, 124), stroke: ln2)
  lab(204, 124, "g")

  // h：小块人字纹残片
  frag(((172, 150), (206, 140), (214, 176), (186, 186)))
  draw.line(P(178, 152), P(196, 166), P(182, 178), stroke: ln2)
  draw.line(P(190, 148), P(208, 162), stroke: ln2)
  lab(168, 178, "h")

  // i：小残片
  draw.line(P(150, 212), P(178, 206), stroke: bold)
  draw.line(P(150, 212), P(152, 248), stroke: ln)
  frag(((176, 216), (196, 212), (200, 262), (168, 266), (160, 240)))
  for k in range(4) { draw.line(P(166 + k * 6, 222), P(168 + k * 6, 262), stroke: ln2) }
  lab(208, 266, "i")

  // 比例尺 5 cm
  let sx = 168
  let sy = 268
  draw.line(P(sx, sy), P(sx + 44, sy), stroke: ln)
  for k in range(4) { draw.line(P(sx + k * 11, sy), P(sx + k * 11, sy + 5), stroke: ln2) }
  draw.line(P(sx + 44, sy), P(sx + 44, sy + 5), stroke: ln2)
  draw.content(P(sx + 52, sy + 2), text(size: 5.6pt)[5cm], anchor: "west")

  // ---------- 底部：纹样带 e ----------
  // 上下平行边带
  draw.line(P(2, 292), P(232, 292), stroke: ln)
  draw.line(P(2, 298), P(232, 298), stroke: ln)
  draw.line(P(2, 348), P(232, 348), stroke: ln)
  draw.line(P(2, 354), P(232, 354), stroke: ln)
  // 三角折线主纹：交替的大三角与内部斜线
  let peaks = (10, 52, 98, 146, 190, 228)
  for k in range(0, peaks.len() - 1) {
    let x0 = peaks.at(k)
    let x1 = peaks.at(k + 1)
    let xm = (x0 + x1) / 2
    draw.line(P(x0, 348), P(xm, 300), P(x1, 348), stroke: bold)
    // 内部平行斜线（填充三角）
    for j in range(1, 5) {
      let t = j / 5
      draw.line(P(x0 + (xm - x0) * t, 348 - 48 * t), P(x1 - (x1 - xm) * t * 0.6, 348 - 48 * t * 0.6), stroke: ln2)
    }
    // 相邻倒三角中的竖/斜条
    for j in range(1, 3) {
      let xx = x0 + (x1 - x0) * j / 3
      draw.line(P(xx, 300), P(xx + 6, 348), stroke: ln2)
    }
  }
  lab(116, 366, "e")
})
