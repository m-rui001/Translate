// =====================================================================
// 图 3.19 —— 标准细胞遗传学技术与高级细胞遗传学技术分类树
// 原图：pipeline_typst/radiobiology/figures/fig_3.19.png（1248×444 px）
// 左侧：显带（G/Q/R/C）→ 染色体显带、核型分析、流式细胞术；
// 中间：标准 / 高级细胞遗传学技术的竖排标签与染色体示意；
// 右侧：基于 ISH、CGH、PCR 及 Southern blot 的方法与用途框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 444 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh")
#let P(x, y) = (x * 1.3 * u, -y * u)

#let c-pill = rgb(90, 55, 135)
#let c-pink = rgb(160, 80, 150)
#let c-line = rgb(120, 80, 140)

// 紫色圆角胶囊形按钮
#let pill(x0, y0, x1, y1, txt, fill: c-pill, txtcol: white, size: 6.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: none, radius: 8pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: txtcol, weight: "bold")[#txt], anchor: "center")
}
// 右花括号（竖直大括号简化折线）
#let brace(x, y0, y1) = {
  let ym = (y0 + y1) / 2
  draw.line(P(x - 6, y0), P(x, y0), P(x, y0 + 3), P(x, ym - 3), P(x + 6, ym),
    P(x, ym + 3), P(x, y1 - 3), P(x, y1), P(x - 6, y1), stroke: 1pt + c-pink)
}

#context canvas({
  draw.rect(P(0, 0), P(617, 444), fill: white, stroke: none)

  // ---------- 左侧说明文字 ----------
  draw.line(P(5, 100), P(275, 100), stroke: 0.6pt + c-pink)
  draw.line(P(5, 192), P(275, 192), stroke: 0.6pt + c-pink)
  draw.line(P(5, 100), P(5, 192), stroke: 0.6pt + c-pink)
  draw.content(P(14, 112), text(size: 6.2pt, fill: c-pink)[染色凝聚染色体], anchor: "mid-west")
  draw.content(P(14, 126), text(size: 6.2pt, fill: c-pink)[以制备可见核型], anchor: "mid-west")
  draw.content(P(14, 152), text(size: 6.2pt, fill: c-pink)[显带模式可区分], anchor: "mid-west")
  draw.content(P(14, 166), text(size: 6.2pt, fill: c-pink)[染色体异常或], anchor: "mid-west")
  draw.content(P(14, 180), text(size: 6.2pt, fill: c-pink)[结构重排], anchor: "mid-west")

  // ---------- 四种显带方式 ----------
  for (i, t) in ([G 显带], [Q 显带], [R 显带], [C 显带]).enumerate() {
    draw.content(P(138, 130 + i * 16), text(size: 6.5pt, weight: "bold")[#t], anchor: "mid-west")
  }
  // 花括号连接显带 → Chromosome Banding
  brace(218, 118, 180)
  draw.line(P(224, 149), P(300, 149), stroke: 1pt + c-line)

  // ---------- 左侧三个胶囊 ----------
  pill(300, 137, 478, 165, [染色体显带])
  pill(292, 197, 478, 225, [核型分析])
  pill(292, 252, 478, 280, [流式细胞术])

  // ---------- 中央染色体与竖向技术标签 ----------
  // 背景两条染色体（灰/粉与紫/粉）
  draw.rect(P(408, 45), P(452, 330), fill: rgb(228, 228, 228), stroke: none, radius: 10pt)
  draw.rect(P(488, 45), P(545, 330), fill: rgb(200, 185, 195), stroke: none, radius: 10pt)
  // 竖排标签框
  draw.rect(P(414, 90), P(448, 318), fill: white, stroke: 1pt + rgb(120, 150, 210), radius: 2pt)
  draw.content(P(431, 204), rotate(-90deg, reflow: true, text(size: 7pt, fill: rgb(40, 70, 140), weight: "bold")[标准细胞遗传学技术]), anchor: "center")
  draw.rect(P(510, 85), P(548, 320), fill: white, stroke: 1pt + rgb(120, 150, 210), radius: 2pt)
  draw.content(P(529, 202), rotate(-90deg, reflow: true, text(size: 7pt, fill: rgb(40, 70, 140), weight: "bold")[高级细胞遗传学技术]), anchor: "center")

  // ---------- 右侧四个胶囊 ----------
  pill(580, 90, 724, 118, [基于 ISH])
  pill(580, 152, 724, 180, [基于 CGH])
  pill(580, 212, 724, 240, [基于 PCR])
  pill(580, 275, 724, 303, [Southern 印迹])

  // ---------- 右侧方法列表与花括号 ----------
  for (i, t) in ([FISH], [GISH], [RISH]).enumerate() {
    draw.content(P(736, 96 + i * 14), text(size: 6.5pt, weight: "bold")[#t], anchor: "mid-west")
  }
  brace(730, 86, 132)
  draw.content(P(736, 160), text(size: 6.5pt, weight: "bold")[CGH], anchor: "mid-west")
  draw.content(P(736, 174), text(size: 6.5pt, weight: "bold")[aCGH], anchor: "mid-west")
  brace(730, 154, 184)
  for (i, t) in ([QF-PCR], [Real time], [qPCR], [MAPH], [MLPA]).enumerate() {
    draw.content(P(736, 216 + i * 14), text(size: 6.5pt, weight: "bold")[#t], anchor: "mid-west")
  }
  brace(730, 204, 290)

  // ---------- 顶部右侧说明框（染色体涂染） ----------
  draw.line(P(570, 8), P(850, 8), P(850, 95), P(570, 95), P(570, 8), stroke: 0.8pt + c-pink)
  draw.content(P(578, 16), text(size: 5.8pt, fill: c-pink)[染色体涂染：用荧光标记], anchor: "mid-west")
  draw.content(P(578, 28), text(size: 5.8pt, fill: c-pink)[探针混合物对整条染色体], anchor: "mid-west")
  draw.content(P(578, 40), text(size: 5.8pt, fill: c-pink)[进行染色，以表征染色体], anchor: "mid-west")
  draw.content(P(578, 52), text(size: 5.8pt, fill: c-pink)[结构重排], anchor: "mid-west")

  // ---------- 右下说明框（DNA 含量与畸变检测） ----------
  draw.line(P(755, 155), P(940, 155), P(940, 220), P(755, 220), P(755, 155), stroke: 0.8pt + c-pink)
  draw.content(P(762, 164), text(size: 5.8pt, fill: c-pink)[检测并分析细胞的], anchor: "mid-west")
  draw.content(P(762, 176), text(size: 5.8pt, fill: c-pink)[DNA 含量及], anchor: "mid-west")
  draw.content(P(762, 188), text(size: 5.8pt, fill: c-pink)[详细染色体畸变], anchor: "mid-west")
})
