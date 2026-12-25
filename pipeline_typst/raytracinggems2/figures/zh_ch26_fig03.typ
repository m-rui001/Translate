// ============================================================
// 图 zh-26-3：LOD 网格与层级划分示意（849×609 像素）
// 上方 3×3 蓝色网格（LOD0/LOD1 划分），下方倾斜网格与 V 形箭头。
// ============================================================
#set page(width: 849pt, height: 609pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(150, 190, 225)
#let red = rgb(220, 60, 50)
#let yellow = rgb(250, 220, 120)

#let tilted-cell(cx, cy, w, h, ang, fill, lab) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: 1pt + black)
  if lab != "" {
    draw.content(P(cx, cy), anchor: "center", text(size: 10pt, fill: white)[#lab])
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 609), fill: white, stroke: none)
  // 上方 3×3 网格
  let x0 = 70
  let y0 = 50
  let cw = 120
  let ch = 120
  for r in range(3) {
    for c in range(3) {
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch),
        fill: blue, stroke: 1.2pt + black)
    }
  }
  draw.content(P(590, 150), anchor: "west", text(size: 15pt, fill: red)[LOD 0])
  draw.content(P(590, 190), anchor: "west", text(size: 15pt, fill: red)[LOD 1])
  // 中间绿色分隔线
  draw.line(P(20, 450), P(500, 450), stroke: 3pt + rgb(90, 170, 90))
  // 下方倾斜网格（3×3）
  let ang = 0.12
  for r in range(3) {
    for c in range(3) {
      let cx = 180 + c * 62 + r * 12
      let cy = 520 + r * 28 - c * 7
      tilted-cell(cx, cy, 58, 54, -0.12, blue, if c == 1 and r == 0 { "LOD0" } else { "LOD1" })
    }
  }
  // 右侧 V 形黄色箭头
  draw.line(..(P(560, 470), P(660, 560), P(620, 520), P(760, 520)), close: true, fill: yellow, stroke: 1.4pt + red)
  draw.line(..(P(600, 440), P(700, 560), P(660, 520), P(800, 500)), close: true, fill: yellow, stroke: 1.4pt + red)
  // 底部绿色分隔线
  draw.line(P(14, 588), P(836, 588), stroke: 5pt + rgb(0, 71, 49))
})
