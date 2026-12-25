// 图 9.22  两个同号偶极子的几何：L、d、入射角 α、观察方向 φ 与粒子轨迹
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 3.20cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)
#let W = 886
#let H = 218
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两块黑色偶极子
  draw.rect(P(182, 108), P(288, 218), fill: black, stroke: none)
  draw.rect(P(430, 112), P(536, 218), fill: black, stroke: none)
  // 水平虚线基准
  draw.line(P(78, 156), P(182, 156), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(536, 160), P(768, 160), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  // 穿过两磁铁的轨迹（黑色实线）
  draw.line(P(150, 158), P(450, 164), stroke: (paint: black, thickness: 0.9pt))
  // 入射轨迹（带箭头）
  draw.line(P(4, 68), P(70, 88), P(182, 112), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.7))
  // 出射虚线（指向观察者）
  draw.line(P(536, 142), P(886, 32), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(590, 122), P(650, 102), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.7))
  // 距离标注 L 与 d
  let dim(xa, xb, lab) = {
    draw.line(P(xa, 70), P(xb, 70), stroke: 0.6pt, mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
    draw.line(P(xa, 70), P(xa, 104), stroke: 0.4pt)
    draw.line(P(xb, 70), P(xb, 104), stroke: 0.4pt)
    draw.content(P((xa + xb) / 2, 48), anchor: "center", text(11pt)[#lab])
  }
  dim(150, 288, [L])
  dim(288, 430, [d])
  // 入射角 α
  draw.line(P(100, 156), P(100, 94), stroke: 0.4pt)
  draw.line(P(100, 150), P(112, 130), stroke: 0.4pt)
  draw.content(P(72, 122), anchor: "east", text(11pt)[$α$])
  // 观察角 φ
  draw.line(P(700, 160), P(700, 82), stroke: 0.4pt)
  draw.line(P(700, 152), P(688, 132), stroke: 0.4pt)
  draw.content(P(736, 132), anchor: "west", text(11pt)[$φ$])
  // 文字
  draw.content(P(0, 32), anchor: "west", text(12pt)[粒子\
    轨迹])
  draw.content(P(884, 6), anchor: "north", text(12pt)[朝向\
    observer])
})
