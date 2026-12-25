// =====================================================================
// 图 10.3 —— mRNA（信使 RNA）编码蛋白质（CeTZ 手工重绘）
// 原图：fig_10.3.jpeg（1098×504 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1098
#let H = 504
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gold = rgb("#D1A21A")
#let red = rgb("#E3241E")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(550, 65), text(size: 7.81pt, weight: "bold", fill: ink)[mRNA（信使RNA）], anchor: "center")
  draw.content(P(550, 135), text(size: 7.46pt, weight: "bold", style: "italic", fill: ink)[……编码蛋白质], anchor: "center")
  // mRNA 链
  draw.bezier(P(82, 280), P(200, 268), P(300, 262), P(400, 270), stroke: 3pt)
  draw.bezier(P(400, 270), P(560, 288), P(760, 296), P(950, 300), stroke: 3pt)
  draw.bezier(P(950, 300), P(980, 300), P(1010, 280), P(1035, 262), stroke: 3pt)
  draw.content(P(45, 290), text(size: 6.75pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(1060, 275), text(size: 6.75pt, weight: "bold", fill: ink)[3’], anchor: "center")
  draw.content(P(880, 390), text(size: 7.81pt, weight: "bold", fill: ink)[mRNA], anchor: "center")
  // 四个核糖体 + 新生肽链
  for (i, cx) in (258, 366, 470, 590).enumerate() {
    let cy = 290 + i * 8
    // 大亚基、小亚基（扁球）
    draw.rect(P(cx - 46, cy - 12), P(cx + 46, cy + 46), radius: 22 * u, fill: gold, stroke: 2pt)
    draw.rect(P(cx - 44, cy - 32), P(cx + 42, cy - 12), radius: 9 * u, fill: gold, stroke: 2pt)
    // 红色新生肽链：随核糖体位置越来越长、越折叠
    let y0 = cy + 48
    if i == 0 {
      draw.bezier(P(cx - 10, y0), P(cx - 50, y0 + 30), P(cx - 8, y0 + 60), P(cx - 32, y0 + 88), stroke: stroke(paint: red, thickness: 3.6pt))
      draw.bezier(P(cx - 32, y0 + 88), P(cx - 48, y0 + 100), P(cx - 12, y0 + 102), P(cx - 40, y0 + 116), stroke: stroke(paint: red, thickness: 3.6pt))
    } else if i == 1 {
      draw.bezier(P(cx - 6, y0), P(cx - 40, y0 + 26), P(cx, y0 + 42), P(cx - 30, y0 + 62), stroke: stroke(paint: red, thickness: 3.6pt))
      draw.bezier(P(cx - 30, y0 + 62), P(cx - 55, y0 + 75), P(cx - 5, y0 + 85), P(cx - 35, y0 + 95), stroke: stroke(paint: red, thickness: 3.6pt))
      draw.bezier(P(cx - 35, y0 + 95), P(cx - 50, y0 + 110), P(cx + 10, y0 + 108), P(cx - 20, y0 + 120), stroke: stroke(paint: red, thickness: 3.6pt))
    } else if i == 2 {
      // 团状折叠
      draw.bezier(P(cx - 4, y0), P(cx - 55, y0 + 30), P(cx + 15, y0 + 55), P(cx - 20, y0 + 80), stroke: stroke(paint: red, thickness: 3.6pt))
      draw.bezier(P(cx - 20, y0 + 80), P(cx - 65, y0 + 100), P(cx + 30, y0 + 105), P(cx - 10, y0 + 135), stroke: stroke(paint: red, thickness: 3.6pt))
      draw.bezier(P(cx - 10, y0 + 135), P(cx - 70, y0 + 150), P(cx + 20, y0 + 165), P(cx - 30, y0 + 185), stroke: stroke(paint: red, thickness: 3.6pt))
      draw.bezier(P(cx - 30, y0 + 185), P(cx + 10, y0 + 195), P(cx - 60, y0 + 175), P(cx - 15, y0 + 160), stroke: stroke(paint: red, thickness: 3.6pt))
    } else {
      draw.bezier(P(cx, y0), P(cx - 50, y0 + 30), P(cx + 20, y0 + 50), P(cx - 20, y0 + 80), stroke: stroke(paint: red, thickness: 3.6pt))
      for k in range(4) {
        draw.bezier(P(cx - 20 + k * 5, y0 + 90 + k * 22), P(cx + 25 - k * 8, y0 + 80 + k * 22), P(cx + 30 - k * 6, y0 + 115 + k * 22), P(cx - 15 + k * 7, y0 + 100 + k * 22), stroke: stroke(paint: red, thickness: 3.6pt))
      }
      draw.bezier(P(cx - 15, y0 + 170), P(cx + 15, y0 + 190), P(cx - 25, y0 + 205), P(cx - 5, y0 + 220), stroke: stroke(paint: red, thickness: 3.6pt))
    }
  }
})
