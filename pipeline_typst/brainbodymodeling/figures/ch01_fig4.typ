// =============================================================
// 图 ch01_fig4 —— 脑肿瘤电导率箱线图与 GBM 患者实性/坏死周围区电导率
// 原图：ch01_fig4.jpg（985×1400）
// 说明：数值曲线按原图像素位置手工量取；坐标轴/刻度/图例逐项还原。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 985
#let H = 1400
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  // (a) 箱线图
  axes(k, 105, 35, 970, 570, (0.5, 4.5), (0, 0.6), xticks: (), yticks: (0,0.1,0.2,0.3,0.4,0.5,0.6), ylabel: "电导率 (S/m)", label-size: 9.3pt, tick-size: 8.1pt, ylab-pad: 90, yticklabels: ("0,0","0,1","0,2","0,3","0,4","0,5","0,6"))
  txt(150, 55, "(a)", size: 9.3pt, weight: "bold")
  let cats = (("脑膜瘤", 245, 0.13, 0.17, 0.22, 0.31, 0.37, (0.46,0.44,0.39,0.38,0.37,0.14,0.04,0.00)), ("低级别胶质瘤", 450, 0.15, 0.17, 0.25, 0.30, 0.36, (0.41,0.37,0.15,0.04)), ("脑转移瘤", 660, 0.13, 0.24, 0.29, 0.36, 0.45, (0.56,0.53,0.50,0.49,0.45,0.15,0.13,0.12,0.02)), ("胶质母细胞瘤", 875, 0.18, 0.23, 0.30, 0.39, 0.51, (0.56,0.52,0.51,0.18,0.17,0.11)))
  let mapy = mapf(105, 35, 970, 570, (0.5, 4.5), (0, 0.6))
  for (name, cx, wlo, q1, med, q3, whi, outs) in cats {
    let x0 = cx - 65; let x1 = cx + 65
    rect(x0, (mapy.y)(q3), x1, (mapy.y)(q1), fill: rgb("#c7c7c7"), stroke: st(ink, 1pt))
    ln((x0, (mapy.y)(med)), (x1, (mapy.y)(med)), stroke: st(ink, 1.3pt))
    ln((cx, (mapy.y)(q3)), (cx, (mapy.y)(whi)), stroke: st(ink, 1pt)); ln((x0+12, (mapy.y)(whi)), (x1 - 12, (mapy.y)(whi)), stroke: st(ink, 1pt))
    ln((cx, (mapy.y)(q1)), (cx, (mapy.y)(wlo)), stroke: st(ink, 1pt)); ln((x0+12, (mapy.y)(wlo)), (x1 - 12, (mapy.y)(wlo)), stroke: st(ink, 1pt))
    for o in outs { circle(cx, (mapy.y)(o), 6, fill: ink) }
    txt(cx, 605, name, size: 9.3pt, weight: "bold")
  }
  // (b) 配对柱状图
  let mb = mapf(115, 720, 970, 1295, (0, 55), (0, 0.7))
  axes(k, 115, 720, 970, 1295, (0, 55), (0, 0.7), xticks: (0,10,20,30,40,50), yticks: (0,0.1,0.2,0.3,0.4,0.5,0.6,0.7), xlabel: "GBM 患者", ylabel: "电导率 (S/m)", label-size: 9.3pt, tick-size: 8.1pt, ylab-pad: 90, yticklabels: ("0,0","0,1","0,2","0,3","0,4","0,5","0,6","0,7"), xlab-pad: 50)
  txt(145, 745, "(b)", size: 9.3pt, weight: "bold")
  txt(150, 195+570, "*：p < 0.05", size: 7.4pt)
  let solid = (0.43,0.42,0.245,0.292,0.282,0.268,0.478,0.385,0.465,0.268,0.36,0.278,0.518,0.368,0.322,0.542,0.308)
  let peri = (0.338,0.115,0.165,0.298,0.245,0.193,0.225,0.112,0.395,0.28,0.218,0.345,0.36,0.342,0.178,0.348,0.262)
  let es = (0.11,0.16,0.09,0.045,0.045,0.05,0.035,0.06,0.075,0.04,0.04,0.07,0.085,0.09,0.055,0.06,0.085)
  let ep = (0.06,0.17,0.03,0.04,0.03,0.03,0.02,0.02,0.06,0.08,0.03,0.03,0.04,0.06,0.06,0.04,0.08)
  for i in range(solid.len()) {
    let cx = 4.3 + i * 3.1
    let x = (mb.x)(cx)
    let yS = (mb.y)(solid.at(i)); let yP = (mb.y)(peri.at(i))
    rect(x - 10, yS, x - 1, (mb.y)(0), fill: ink, stroke: none)
    rect(x+1, yP, x+10, (mb.y)(0), fill: white, stroke: st(ink, 1pt))
    ln((x - 5, yS), (x - 5, (mb.y)(solid.at(i)+es.at(i))), stroke: st(ink, 0.8pt)); ln((x - 10, (mb.y)(solid.at(i)+es.at(i))), (x, (mb.y)(solid.at(i)+es.at(i))), stroke: st(ink, 0.8pt))
    ln((x+5, yP), (x+5, (mb.y)(peri.at(i)+ep.at(i))), stroke: st(ink, 0.8pt)); ln((x, (mb.y)(peri.at(i)+ep.at(i))), (x+10, (mb.y)(peri.at(i)+ep.at(i))), stroke: st(ink, 0.8pt))
  }
  rect(760, 620, 1000, 680, fill: white, stroke: st(ink, 0.8pt))
  rect(775, 635, 840, 652, fill: ink, stroke: none); txt(860, 644, "实性区", size: 8.1pt, anchor: "west")
  rect(775, 660, 840, 677, fill: white, stroke: st(ink, 0.8pt)); txt(860, 669, "坏死周区", size: 8.1pt, anchor: "west")
})
