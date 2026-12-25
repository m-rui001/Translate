// ============================================================
// 图 42-7：光谱渲染管线流程（849×353 像素）
// 左侧虚线框为 Emissive Image / Reflective Image（含 Illuminant 与
// 乘法节点），经 S(λ) 进入 Spectral Conversion → Color Conversion →
// Gamma Mapping → Display。
// ============================================================
#set page(width: 849pt, height: 353pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(190, 190, 190)
#let gd = rgb(120, 190, 40)
#let dash = (paint: black, thickness: 1.2pt, dash: (5pt, 4pt))
#let node(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: gray, stroke: 1.2pt + black, radius: 8pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: 15pt, body))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 353), fill: white, stroke: none)
  // 左侧两个虚线圆角框
  draw.rect(P(5, 18), P(215, 92), fill: none, stroke: dash, radius: 10pt)
  draw.rect(P(5, 112), P(215, 240), fill: none, stroke: dash, radius: 10pt)
  draw.content(P(26, 35), anchor: "north-west", text(size: 15pt)[Emissive\ Image])
  draw.content(P(26, 150), anchor: "north-west", text(size: 15pt)[Reflective\ Image])
  draw.content(P(95, 104), anchor: "center", text(size: 15pt)[or])
  // 绿色节点与标注
  draw.circle(P(130, 42), radius: 4, fill: gd, stroke: none)
  draw.circle(P(105, 160), radius: 4, fill: gd, stroke: none)
  draw.circle(P(180, 220), radius: 4, fill: gd, stroke: none)
  draw.circle(P(265, 92), radius: 4, fill: gd, stroke: none)
  draw.circle(P(688, 193), radius: 4, fill: gd, stroke: none)
  draw.content(P(135, 148), anchor: "west", text(size: 15pt)[$R (lambda)$])
  draw.content(P(135, 204), anchor: "west", text(size: 15pt)[$I (lambda)$])
  draw.content(P(150, 238), anchor: "center", text(size: 15pt)[Illuminant])
  draw.content(P(272, 80), anchor: "west", text(size: 15pt)[$S (lambda)$])
  // 乘法节点（绿圈内叉）
  draw.circle(P(165, 170), radius: 11, fill: white, stroke: 1.6pt + gd)
  draw.line(P(158, 163), P(172, 177), stroke: 1.4pt + gd)
  draw.line(P(172, 163), P(158, 177), stroke: 1.4pt + gd)
  draw.line(P(109, 160), P(154, 168), stroke: 1.4pt + gd, mark: (end: "stealth", scale: 0.6, fill: gd))
  draw.line(P(180, 216), P(166, 182), stroke: 1.4pt + gd, mark: (end: "stealth", scale: 0.6, fill: gd))
  // 连接到 S(λ)
  draw.line(P(134, 42), P(230, 42), stroke: 1.6pt + black)
  draw.bezier(P(230, 42), P(265, 90), P(240, 42), P(265, 72), stroke: 1.6pt + black)
  draw.line(P(176, 170), P(230, 170), stroke: 1.6pt + black)
  draw.bezier(P(230, 170), P(265, 94), P(240, 170), P(265, 112), stroke: 1.6pt + black)
  // 处理框与箭头
  node(290, 62, 445, 120, [Spectral\ Conversion])
  draw.line(P(269, 92), P(290, 92), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.line(P(367, 120), P(367, 170), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.content(P(380, 146), anchor: "west", text(size: 14pt)[XYZ])
  node(290, 172, 445, 230, [Color\ Conversion])
  draw.line(P(445, 200), P(465, 200), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.content(P(455, 184), anchor: "center", text(size: 14pt)[RGB])
  node(465, 172, 540, 230, [Gamma\ Mapping])
  draw.line(P(540, 200), P(688, 193), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  draw.content(P(645, 214), anchor: "west", text(size: 15pt)[Display])
  // 底部绿色分隔线
  draw.line(P(16, 315), P(836, 315), stroke: 5pt + rgb(0, 71, 49))
})
