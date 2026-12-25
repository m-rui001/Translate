// =====================================================================
// 图 15.12 —— 放射性探针与滤膜上变性 DNA 杂交筛选重组子（CeTZ 手工重绘）
// 原图：fig_15.12.png（986×619 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 986
#let H = 619
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01A1A")
#let lyellow = rgb("#F8F0A0")
#let membrane(cx, cy, col) = {
  draw.circle(P(cx, cy), radius: 155 * u, fill: white, stroke: 1.4pt)
  for p in ((cx - 100, cy - 8), (cx - 55, cy - 30), (cx - 10, cy - 20), (cx + 38, cy - 32), (cx + 82, cy - 12),
            (cx - 75, cy + 25), (cx - 30, cy + 38), (cx + 18, cy + 28), (cx + 62, cy + 34), (cx + 100, cy + 14),
            (cx - 40, cy - 55), (cx + 8, cy - 42), (cx + 55, cy - 50), (cx - 80, cy + 58), (cx + 78, cy + 60), (cx + 20, cy + 65)) {
    draw.rect(P(p.at(0) - 12, p.at(1) - 7), P(p.at(0) + 12, p.at(1) + 7), radius: 7 * u, fill: col, stroke: none)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(493, 22), text(size: 8.37pt, weight: "bold", fill: ink)[通过暴露来寻找有意义的重组体], anchor: "center")
  draw.content(P(493, 62), text(size: 8.37pt, weight: "bold", fill: ink)[含有变性DNA的复制滤膜，来自], anchor: "center")
  draw.content(P(493, 102), text(size: 8.37pt, weight: "bold", style: "italic", fill: ink)[In situ #text(style: "normal", weight: "bold")[裂解菌落至放射性] #text(fill: red)[#("*")Probe]], anchor: "center")
  // 上滤膜
  membrane(530, 185, lyellow)
  // 左上文字 + 箭头
  draw.content(P(150, 160), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[裂解，], anchor: "center")
  draw.content(P(140, 203), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[变性], anchor: "center")
  draw.content(P(100, 246), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[DNA的], anchor: "center")
  draw.line(P(280, 200), P(365, 195), stroke: 4pt)
  draw.line(P(350, 186), P(370, 195), P(350, 204), stroke: 4pt)
  // 右上标注
  draw.content(P(850, 140), text(size: 7.81pt, weight: "bold", fill: ink)[单], anchor: "center")
  draw.content(P(850, 178), text(size: 7.81pt, weight: "bold", fill: ink)[链状DNA], anchor: "center")
  draw.content(P(850, 216), text(size: 7.81pt, weight: "bold", fill: ink)[细胞所在位置], anchor: "center")
  draw.content(P(850, 254), text(size: 7.81pt, weight: "bold", fill: ink)[曾经是], anchor: "center")
  // 中间：淡黄色探针溶液中的滤膜
  draw.content(P(300, 320), text(size: 7.81pt, weight: "bold", fill: ink)[将滤器浸泡在……溶液中], anchor: "center")
  draw.content(P(300, 360), text(size: 7.81pt, weight: "bold", fill: ink)[变性放射性], anchor: "center")
  draw.content(P(330, 400), text(size: 7.81pt, weight: "bold", fill: red)[#("*")probe], anchor: "center")
  // 斜向下箭头
  draw.line(P(540, 300), P(495, 430), stroke: 5pt)
  draw.line(P(488, 410), P(494, 434), P(514, 420), stroke: 5pt)
  // 下滤膜 + 红色星号探针结合
  membrane(493, 500, lyellow)
  draw.content(P(485, 500), text(size: 11.16pt, weight: "bold", fill: red)[#("*")], anchor: "center")
  // 底部说明
  draw.content(P(493, 595), text(size: 8.93pt, weight: "bold", fill: ink)[#text(fill: red)[#("*")probe] hybridizes (#text(style: "italic")[结合于]) target cDNA…], anchor: "center")
})
