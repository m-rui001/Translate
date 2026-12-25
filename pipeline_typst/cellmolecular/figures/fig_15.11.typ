// =====================================================================
// 图 15.11 —— 原位裂解把细胞内容物留在影印滤膜上（CeTZ 手工重绘）
// 原图：fig_15.11.png（762×449 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 762
#let H = 449
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let yellow = rgb("#F0D000")
#let lyellow = rgb("#F8F0A0")
#let gray = rgb("#B0B0B0")
// 滤膜椭圆 + 菌落
#let membrane(cx, cy, col) = {
  draw.circle(P(cx, cy), radius: 145 * u, fill: white, stroke: 1.8pt)
  for p in ((cx - 85, cy - 5), (cx - 45, cy - 20), (cx - 5, cy - 10), (cx + 35, cy - 22), (cx + 75, cy - 5),
            (cx - 65, cy + 25), (cx - 25, cy + 35), (cx + 15, cy + 25), (cx + 55, cy + 30), (cx + 90, cy + 15),
            (cx - 35, cy - 50), (cx + 5, cy - 35), (cx + 50, cy - 45), (cx - 75, cy + 55), (cx + 70, cy + 55)) {
    draw.rect(P(p.at(0) - 12, p.at(1) - 7), P(p.at(0) + 12, p.at(1) + 7), radius: 7 * u, fill: col, stroke: none)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(381, 30), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[原位裂解留下细胞], anchor: "center")
  draw.content(P(381, 78), text(size: 7.81pt, weight: "bold", fill: ink)[留在影印滤膜上], anchor: "center")
  // 左：未裂解的滤膜
  membrane(165, 210, yellow)
  // 箭头
  draw.line(P(330, 200), P(470, 200), stroke: 5pt)
  draw.line(P(452, 184), P(474, 200), P(452, 216), stroke: 5pt)
  draw.content(P(405, 170), text(size: 5.98pt, weight: "bold", style: "italic", fill: ink)[裂解，], anchor: "center")
  draw.content(P(400, 228), text(size: 5.98pt, weight: "bold", style: "italic", fill: ink)[变性], anchor: "center")
  // 右：裂解后的滤膜（淡黄色残迹）
  membrane(600, 200, lyellow)
  draw.content(P(620, 305), text(size: 5.98pt, weight: "bold", style: "italic", fill: ink)[DNA是细胞的所在], anchor: "center")
  draw.content(P(620, 335), text(size: 5.98pt, weight: "bold", style: "italic", fill: ink)[曾经是], anchor: "center")
  // 底部说明
  draw.content(P(381, 390), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[所有DNA均已变性], anchor: "center")
  draw.content(P(381, 435), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[并结合到滤膜上……], anchor: "center")
})
