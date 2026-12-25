// =============================================================
// 图 ch06_fig6 —— 各向异性双颞 ECT 模型中沿单条流线的电势及一、二阶空间导数
// 原图：ch06_fig6.jpg（1063×801）
// 说明：示意结构按原图量取；曲线/示意形态为手工编码的矢量近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1063
#let H = 801
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let xr = (0, 70); let xs = (0,5,10,15,20,25,30,35,40,45,50,55,60,65,70)
  // 左上：电势
  let m1 = mapf(80, 35, 600, 245, xr, (-12, 4))
  axes(k, 80, 35, 600, 245, xr, (-12, 4), xticks: (0,10,20,30,40,50,60,70), yticks: (-12,-8,-4,0,4), ylabel: "电位 (mV)", label-size: 9pt, tick-size: 8pt, ylab-pad: 55)
  dline(k, m1, xs, (-2,-2,-2,-2,-2,-2,-2,-4,-6,-7.5,-8.5,-9.2,-9.7,-10,-10.2), col: rgb("#2f5fb3"), t: 1.4pt)
  // 左中：一阶导数
  let m2 = mapf(80, 290, 600, 500, xr, (-2, 2))
  axes(k, 80, 290, 600, 500, xr, (-2, 2), xticks: (0,10,20,30,40,50,60,70), yticks: (-2,-1,0,1,2), ylabel: "一阶导数", label-size: 9pt, tick-size: 8pt, ylab-pad: 55)
  dline(k, m2, xs, (0,0,0,0,0,0,0,-0.2,-0.4,-0.6,-0.8,-0.9,-1.0,-1.05,-1.1), col: rgb("#2f5fb3"), t: 1.4pt)
  // 左下：二阶导数
  let m3 = mapf(80, 545, 600, 755, xr, (-0.5, 0.5))
  axes(k, 80, 545, 600, 755, xr, (-0.5, 0.5), xticks: (0,10,20,30,40,50,60,70), yticks: (-0.5,-0.25,0,0.25,0.5), ylabel: "二阶导数", label-size: 9pt, tick-size: 8pt, ylab-pad: 55)
  dline(k, m3, xs, (0,0,0,0,0,0,0,0,0,-0.05,-0.12,-0.18,-0.22,-0.25,-0.27), col: rgb("#2f5fb3"), t: 1.4pt)
  // 右侧：纤维轨迹与红色流线
  let cx = 820; let cy = 405
  ell(k, cx, cy, 195, 330, fill: rgb("#f2f2f2"), stroke: st(rgb("#bbbbbb"), 0.7pt))
  for i in range(80) {
    let ph = i * 0.57 + 1.0
    let pts = ()
    for j in range(26) {
      let t = j / 25.0
      let yy = cy - 310 + 620 * t
      let xx = cx + 120 * calc.sin(3.5 * t + ph) + 35 * calc.cos(6.2 * t + ph * 0.7)
      pts.push((k.P)(xx, yy))
    }
    draw.line(..pts, stroke: st(rgb("#a8a8a8"), 0.4pt))
  }
  // 红色目标流线
  let rp = ()
  for j in range(40) { let t = j / 39.0; rp.push((k.P)(cx + 145 * calc.sin(3.2 * t + 0.4) - 20, cy - 300 + 600 * t)) }
  draw.line(..rp, stroke: st(rgb("#d62728"), 2.0pt))
})
