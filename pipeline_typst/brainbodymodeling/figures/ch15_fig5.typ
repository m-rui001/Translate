// =============================================================
// 图 ch15_fig5 —— 选定血管路径的切向电场与植入支架位置（五种血管）
// 原图：ch15_fig5.jpg（666×1400）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 666
#let H = 1400
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let reds = (rgb("#d62728"), rgb("#e6550d"), rgb("#c51b8a"), rgb("#7b3294"), rgb("#b2182b"))
  let vals = ((1.52,1.36,1.15,1.06,1.00,1.08,1.26,1.43),(1.32,1.22,1.08,1.02,1.00,1.06,1.18,1.30),(1.22,1.12,1.02,0.98,1.00,1.05,1.15,1.25),(1.16,1.08,1.02,0.98,1.00,1.03,1.10,1.18),(1.10,1.04,1.00,0.98,1.00,1.02,1.06,1.12))
  let labels = ("A", "B", "C", "D", "路径 E")
  let scores = ((0.52,0.42,0.33,0.28,0.25,0.29,0.36,0.44),(0.58,0.48,0.38,0.30,0.27,0.32,0.41,0.50),(0.60,0.52,0.42,0.34,0.30,0.35,0.45,0.54),(0.64,0.55,0.45,0.36,0.32,0.38,0.48,0.57),(0.70,0.58,0.47,0.38,0.34,0.40,0.50,0.62))
  for r in range(5) {
    let oy = 15 + r * 278
    // 左侧条形图
    let bx = 55; let by = oy + 10; let bw = 300; let bh = 230
    let mm = mapf(bx, by, bx+bw, by+bh, (0, 9), (0.90, 1.60))
    axes(k, bx, by, bx+bw, by+bh, (0, 9), (0.90, 1.60), xticks: (), yticks: (0.9,1.1,1.3,1.5), ylabel: "切向电场 (V/m)", tick-size: 9pt, label-size: 10pt, ylab-pad: 38)
    for i in range(8) {
      let xx = bx + 18 + i * 35
      rect(xx, (mm.y)(vals.at(r).at(i)), xx+20, (mm.y)(0.90), fill: reds.at(r), stroke: st(ink, 0.5pt))
    }
    txt(bx+150, by+bh+40, "评分", size: 11pt)
    // 右侧人体/血管示意
    let hx = 520;
    ell(k, hx+90, oy+55, 30, 36, fill: rgb("#e8c8a8"), stroke: st(rgb("#b99b7a"), 0.8pt))
    pl(((hx+45,oy+90),(hx+135,oy+90),(hx+150,oy+430),(hx+35,oy+430)), fill: rgb("#d9d9d9"), stroke: st(rgb("#aaaaaa"), 0.8pt), close: true)
    // 血管路径（红色）
    let ys = (oy+105, oy+150, oy+200, oy+250, oy+300, oy+350, oy+400)
    let cps = ((hx+80,ys.at(0)),(hx+95,ys.at(1)),(hx+110,ys.at(2)),(hx+105,ys.at(3)),(hx+115,ys.at(4)),(hx+100,ys.at(5)),(hx+110,ys.at(6)))
    draw.catmull(..cps.map((p)=>(k.P)(p.at(0),p.at(1))), stroke: st(reds.at(r), 2.2pt))
    // 支架位置标记
    let stent_y = ys.at(2 + calc.rem(r, 2))
    rect(hx+101, stent_y, hx+121, stent_y+10, fill: none, stroke: st(ink, 1.0pt))
    txt(880, oy+45, "支架", size: 12pt)
    arr((875, oy+50), (hx+120, stent_y+5), t: 1.1pt, scale: 0.6)
  }
})
