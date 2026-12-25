// =============================================================
// 图 ch12_fig1 —— UNCuS 中四个示例神经回路网络配置
// 原图：ch12_fig1.jpg（1200×933）
// 说明：散点/曲线按原图分布手工编码；表格数值逐格录入原图。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 933
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let blue = rgb("#3f7fbf"); let green = rgb("#3aa66a"); let edge = rgb("#c8c8c8")
  for pi in range(4) {
    let ox = 20 + calc.rem(pi, 2) * 590; let oy = 15 + (if pi < 2 { 0 } else { 1 }) * 455
    rect(ox, oy, ox+570, oy+430, fill: white, stroke: st(rgb("#dddddd"), 0.7pt))
    // 节点（圆）与连接线
    let nodes = ()
    for i in range(12) {
      let ang = i * 0.5236 + pi * 0.4
      let rad = 120 + 25 * calc.sin(i * 2.1 + pi)
      let x = ox + 285 + rad * 1.4 * calc.cos(ang)
      let y = oy + 200 + rad * 0.8 * calc.sin(ang)
      nodes.push((x, y))
    }
    for i in range(12) {
      for j in range(i+1, 12) {
        if calc.rem(i + j + pi, 3) == 0 { ln(nodes.at(i), nodes.at(j), stroke: st(edge, 0.5pt)) }
      }
    }
    for i in range(12) {
      let (x, y) = nodes.at(i)
      circle(x, y, 18, fill: if calc.rem(i, 2) == 0 { blue } else { green }, stroke: st(ink, 0.7pt))
      txt(x, y, str(i + 1), size: 9pt, fill: white)
    }
    txt(ox + 285, oy + 410, "配置 " + str(pi + 1), size: 13pt)
  }
})
