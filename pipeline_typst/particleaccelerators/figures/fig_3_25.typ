// 图 3.25  场映射程序与 ZGOUBI 关键字/段的调用关系图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 11.43cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.5pt)
#let W = 256
#let H = 252
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let box(x1, y1, x2, y2, t, sz: 5.5pt) = {
    draw.rect(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#333"), thickness: 0.45pt, dash: "dashed"), fill: white)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), anchor: "center", text(sz)[#t])
  }
  // 顶部注释文本
  draw.content(P(128, 14), anchor: "center", text(5pt)[S_60degSectorUnifB  E_60degSectorUnifB])
  draw.content(P(150, 42), anchor: "center", text(5.5pt)[标签1 = \S_60degSectorUnifB])
  draw.content(P(170, 54), anchor: "center", text(5.5pt)[标签2 = \E_60degSectorUnifB])
  // 主框与子框
  box(62, 30, 130, 58, [Y(MP) ...])
  box(70, 92, 150, 120, [ZGOUBI.H])
  box(90, 154, 150, 180, [MAP2])
  box(20, 190, 86, 220, [映射])
  box(30, 226, 180, 246, [MAP2 带场图])
  // 连接线
  draw.line(P(90, 58), P(90, 92), stroke: 0.5pt)
  draw.line(P(150, 106), P(178, 106), P(178, 160), stroke: 0.5pt)
  draw.line(P(120, 120), P(120, 154), stroke: (paint: rgb("#333"), thickness: 0.45pt, dash: "dashed"))
  draw.line(P(120, 180), P(120, 200), P(86, 200), stroke: 0.5pt)
  draw.line(P(53, 220), P(53, 236), stroke: 0.5pt)
  // 各处标注
  draw.content(P(148, 74), anchor: "west", text(5pt)[call])
  draw.content(P(190, 140), anchor: "west", text(5pt)[call])
  draw.content(P(56, 196), anchor: "east", text(5pt)[call])
  draw.content(P(128, 84), anchor: "center", text(4.5pt)[CALL])
  draw.content(P(118, 142), anchor: "center", text(4.5pt)[CALL])
  draw.content(P(120, 224), anchor: "center", text(4.5pt)[CALL])
  draw.content(P(180, 130), anchor: "west", text(5pt)[define])
  draw.content(P(240, 60), anchor: "east", text(5pt)[call])
  draw.content(P(50, 150), anchor: "center", text(4.5pt)[S_60deg...])
  draw.content(P(60, 238), anchor: "center", text(4.5pt)[E_60deg...])
  // 右上方块
  box(180, 100, 224, 130, [扇形 60deg])
  draw.line(P(224, 115), P(246, 115), stroke: 0.5pt)
  draw.content(P(246, 115), anchor: "west", text(5pt)[...])
  // 右下标签
  box(140, 224, 204, 246, [map ...])
})
