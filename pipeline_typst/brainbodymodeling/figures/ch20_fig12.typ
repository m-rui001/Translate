// =============================================================
// 图 ch20_fig12 —— 仿真测试所采用的两组圆形螺旋线圈模型
// 原图：ch20_fig12.jpg（1200×283）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 283
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let copper = rgb("#b07a5a"); let darkcopper = rgb("#8d5c44")
  // 两组同轴圆环（透视椭圆）
  for (cx, rbase) in ((360, 250), (855, 250)) {
    for z in range(7) {
      let rx = rbase - z * 8
      let ry = 92 - z * 3
      ell(k, cx, 195 + z * 4, rx, ry, stroke: st(if calc.rem(z,2)==0 { copper } else { darkcopper }, 4.2pt))
    }
  }
  // 坐标轴
  arr((130, 310), (130, 30), scale: 0.7); txt(105, 30, "z, m", size: 10pt)
  arr((130, 310), (40, 350), scale: 0.7); txt(18, 365, "y, m", size: 10pt)
  arr((130, 310), (1120, 285), scale: 0.7); txt(1100, 330, "x, m", size: 10pt)
  for (xx, lab) in ((40,"-0.15"),(160,"-0.1"),(300,"-0.05"),(430,"0"),(590,"0.05"),(740,"0.1"),(920,"0.15")) {
    ln((xx, 305), (xx, 320), stroke: st(ink, 0.6pt)); txt(xx, 345, lab, size: 8pt)
  }
  txt(500, 280, "x, m", size: 10pt)
})
