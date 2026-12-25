// =============================================================
// 图 ch02_fig4 —— 不同占空比下 TTFields 对细胞生长率的抑制
// 原图：ch02_fig4.jpg（1200×897）
// 说明：数值曲线按原图像素位置手工量取；坐标轴/刻度/图例逐项还原。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 897
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let cats = ("连续", "1000 ms", "500 ms", "250 ms", "100 ms", "50 ms", "20 ms", "10 ms")
  let vals = (76.5, 74.8, 62.4, 55.5, 54.0, 51.8, 62.4, 73.2)
  let errs = (9.0, 19.2, 13.2, 13.0, 14.0, 15.0, 19.0, 9.8)
  let m = mapf(180, 35, 1160, 725, (0, 8), (40, 100))
  axes(k, 180, 35, 1160, 725, (0, 8), (40, 100), xticks: (), yticks: (40,50,60,70,80,90,100), ylabel: "生长率（占对照的 %）", label-size: 10.2pt, tick-size: 9.5pt, ylab-pad: 90, yticklabels: ("40%","50%","60%","70%","80%","90%","100%"))
  for i in range(8) {
    let x0 = 260 + i * 112
    let ytop = (m.y)(vals.at(i)); let ybase = (m.y)(40)
    rect(x0, ytop, x0+66, ybase, fill: rgb("#d9d9d9"), stroke: st(ink, 0.8pt))
    // 点状纹理示意
    for yy in range(0, 9) { for xx in range(0, 5) {
      let px = x0 + 8 + xx * 12; let py = ytop + 10 + yy * 28
      if py < ybase - 4 { circle(px + (calc.rem(yy, 2))*5, py, 0.8, fill: rgb("#555555")) }
    }}
    let e = errs.at(i)
    ln((x0+33, ytop), (x0+33, (m.y)(vals.at(i)+e)), stroke: st(ink, 1pt))
    ln((x0+18, (m.y)(vals.at(i)+e)), (x0+48, (m.y)(vals.at(i)+e)), stroke: st(ink, 1pt))
    txt(x0+38, 775, cats.at(i), size: 9.5pt, angle: -45deg)
  }
  txt(600, 865, "占空比（导通时间）", size: 10.9pt, weight: "bold")
})
