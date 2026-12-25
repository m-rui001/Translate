// 层次聚类树状图（4 个患者样本，complete 链接）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

// 叶节点 x 坐标与合并高度（取自原图）
#let x-p3 = 186
#let x-p4 = 405
#let x-p1 = 630
#let x-p2 = 850
// 高度映射：0..16 映射到 y 788..120
#let py(h) = 788 - h / 16.5 * (788 - 120)
#let leaf = 160

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(480, 66), text(size: 13.5pt, weight: "bold")[聚类树状图], anchor: "center")
  // 纵轴
  draw.line(P(152, py(0)), P(152, py(16.5) - 14), stroke: 2pt + black)
  for h in (0, 5, 10, 15) {
    draw.line(P(134, py(h)), P(152, py(h)), stroke: 2pt + black)
    draw.content(P(86, py(h)), text(size: 12.0pt, rot(-90deg, reflow: true)[#h]), anchor: "center")
  }
  draw.content(P(32, 450), text(size: 12.8pt, rot(-90deg, reflow: true)[Height]), anchor: "center")
  // 底部叶刻度
  for (x, lab) in ((x-p3, "patient3"), (x-p4, "patient4"), (x-p1, "patient1"), (x-p2, "patient2")) {
    draw.line(P(x, 788), P(x, 800), stroke: 2pt + black)
    draw.content(P(x - 4, 818), text(size: 12.0pt, rot(-90deg, reflow: true)[#lab]), anchor: "west")
  }
  // patient3 与 patient4 在高度约 1.8 合并
  let h34 = 1.8
  draw.line(P(x-p3, py(0)), P(x-p3, py(h34)), P(x-p4, py(h34)), P(x-p4, py(0)), stroke: 2pt + black)
  // patient1 与 patient2 在高度约 3.9 合并
  let h12 = 3.9
  draw.line(P(x-p1, py(0)), P(x-p1, py(h12)), P(x-p2, py(h12)), P(x-p2, py(0)), stroke: 2pt + black)
  // 两大支在高度约 16.5 合并
  let mid34 = (x-p3 + x-p4) / 2
  let mid12 = (x-p1 + x-p2) / 2
  let htop = 16.5
  draw.line(P(mid34, py(h34)), P(mid34, py(htop)), P(mid12, py(htop)), P(mid12, py(h12)), stroke: 2pt + black)
  // 底部说明
  draw.content(P(560, 906), text(size: 12.8pt)[d], anchor: "center")
  draw.content(P(560, 946), text(size: 12.0pt)[hclust (\*, "complete")], anchor: "center")
})
