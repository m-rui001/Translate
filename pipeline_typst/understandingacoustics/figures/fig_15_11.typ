// 图 15.11：一列声源符号及其辐射的基波/二次谐波声压表达式
#set page(width: 14cm, height: 2.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 171
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 声源符号：小方框 + 右侧两条斜向射线
#let src(cx, cy) = {
  draw.rect(P(cx - 11, cy - 11), P(cx + 11, cy + 11), stroke: 2pt + ink)
  draw.line(P(cx + 11, cy - 11), P(cx + 34, cy - 38), stroke: 2pt + ink)
  draw.line(P(cx + 11, cy + 11), P(cx + 34, cy + 36), stroke: 2pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for cx in (40, 240, 430, 640, 830, 1030) {
    src(cx, 86)
  }
  // 下方与上方标注
  draw.content(P(0, 146), anchor: "west", text(size: 15pt, fill: ink)[$p' cos(omega t - k x)$])
  draw.content(P(186, 22), anchor: "west", text(size: 15pt, fill: ink)[$alpha rho'^2 cos (2 omega t - 2 k x)$])
  draw.content(P(384, 146), anchor: "west", text(size: 15pt, fill: ink)[$alpha rho'^2 cos (2 omega t - 2 k x)$])
  draw.content(P(635, 22), anchor: "west", text(size: 15pt, fill: ink)[$alpha rho'^2 cos (2 omega t - 2 k x)$])
  draw.content(P(735, 146), anchor: "west", text(size: 15pt, fill: ink)[$alpha rho'^2 cos (2 omega t - 2 k x)$])
})
