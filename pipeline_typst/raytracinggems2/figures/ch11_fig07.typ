// ============================================================
// 图 11-7：半透明材质着色中 R/G/B 通道的组合与透明度/可见度
// 两幅面板：红/绿/蓝光线穿过蓝/绿/红条纹面片，右侧标注 0.7、0.1、0.5；
// 下方列出各面片的 Opacity 与 Visibility 三元组。
// 坐标沿用原图 849×311 像素。
// ============================================================
#set page(width: 849pt, height: 311pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let colgreen = rgb(130, 180, 40)
#let colred = rgb(210, 40, 50)
#let colblue = rgb(40, 125, 195)

// 竖直条纹面片：colored 底色 + 白色斜条
#let striped-bar(x, y0, y1, col) = {
  draw.rect(P(x, y0), P(x + 14, y1), fill: col, stroke: none)
  for k in range(5) {
    let y = y0 + 8 + k * 30
    draw.line(P(x, y + 15), P(x + 14, y), stroke: 3pt + white)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 311), fill: white, stroke: none)

  // ---------------- 左面板 ----------------
  let lx = 20
  // 三条带箭头光线（绿 y=44、红 y=100、蓝 y=156）
  let rows = ((56, colgreen, "0.7"), (116, colred, "0.1"), (176, colblue, "0.5"))
  for (y, col, val) in rows {
    draw.line(P(lx + 10, y), P(lx + 340, y), stroke: 2.2pt + col, mark: (end: "stealth", scale: 0.7, fill: col))
    draw.content(P(lx + 350, y), anchor: "west", text(size: 16pt, fill: col)[#val])
  }
  striped-bar(lx + 82, 22, 214, colblue)
  striped-bar(lx + 172, 22, 214, colgreen)
  striped-bar(lx + 262, 22, 214, colred)
  draw.content(P(lx + 8, 246), anchor: "west", text(size: 14.5pt)[Opacity])
  draw.content(P(lx + 98, 246), anchor: "west", text(size: 14.5pt)[(0, 0.3, 0)])
  draw.content(P(lx + 190, 246), anchor: "west", text(size: 14.5pt)[(0, 0, 0.5)])
  draw.content(P(lx + 282, 246), anchor: "west", text(size: 14.5pt)[(0.9, 0, 0)])
  draw.content(P(lx + 8, 278), anchor: "west", text(size: 14.5pt)[Visibility])
  draw.content(P(lx + 98, 278), anchor: "west", text(size: 14.5pt)[(1, 0.7, 1)])
  draw.content(P(lx + 190, 278), anchor: "west", text(size: 14.5pt)[(1, 1, 0.5)])
  draw.content(P(lx + 282, 278), anchor: "west", text(size: 14.5pt)[(0.1, 1, 1)])

  // ---------------- 右面板 ----------------
  let rx = 438
  for (y, col, val) in rows {
    draw.line(P(rx + 10, y), P(rx + 340, y), stroke: 2.2pt + col, mark: (end: "stealth", scale: 0.7, fill: col))
    draw.content(P(rx + 350, y), anchor: "west", text(size: 16pt, fill: col)[#val])
  }
  striped-bar(rx + 72, 22, 214, colblue)
  striped-bar(rx + 150, 22, 214, colred)
  striped-bar(rx + 240, 22, 214, colgreen)
  draw.content(P(rx + 8, 246), anchor: "west", text(size: 14.5pt)[Opacity])
  draw.content(P(rx + 90, 246), anchor: "west", text(size: 14.5pt)[(0, 0.3, 0)])
  draw.content(P(rx + 178, 246), anchor: "west", text(size: 14.5pt)[(0.9, 0, 0)])
  draw.content(P(rx + 270, 246), anchor: "west", text(size: 14.5pt)[(0, 0, 0.5)])
  draw.content(P(rx + 8, 278), anchor: "west", text(size: 14.5pt)[Visibility])
  draw.content(P(rx + 90, 278), anchor: "west", text(size: 14.5pt)[(1, 0.7, 1)])
  draw.content(P(rx + 178, 278), anchor: "west", text(size: 14.5pt)[(0.1, 1, 1)])
  draw.content(P(rx + 270, 278), anchor: "west", text(size: 14.5pt)[(1, 1, 0.5)])

  draw.line(P(14, 298), P(836, 298), stroke: 4pt + rgb(0, 71, 49))
})
