// =====================================================================
// p595_1 —— 成年母羊群 CLA 病变患病率分布柱状图
// 原图：p595_1.jpg（891×521）
// 内容：横轴 CLA lesion prevalence in adult ewes（10 个 10% 区间），
//       纵轴 Percentage of flocks 0–25；
//       柱高：0-10:4.1、11-20:4.2、21-30:7.8、31-40:14.7、41-50:20.2、
//       51-60:18.6、61-70:16.2、71-80:9.2、81-90:1.0、91-100:1.1。
// 说明：坐标按原图像素量取（y 轴 0→385，每 5 为 64px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 891
#let H = 521
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-bar = rgb("#3f8fe0")
#let c-axis = rgb("#c8c8c8")

// (中心 x, 标签, 百分比)
#let bars = ((220, "0-10", 4.1), (265, "11-20", 4.2), (345, "21-30", 7.8), (405, "31-40", 14.7), (480, "41-50", 20.2), (543, "51-60", 18.6), (605, "61-70", 16.2), (655, "71-80", 9.2), (740, "81-90", 1.0), (795, "91-100", 1.1))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(170, 385), P(835, 385), stroke: st(c-axis, 1pt))
  draw.line(P(170, 385), P(170, 55), stroke: st(c-axis, 1pt))
  // y 刻度 0–25 每 5
  for i in range(0, 6) {
    let v = i * 5
    let y = 385 - v * 12.8
    txt(160, y, if v == 0 {[0]} else {str(v)}, size: 8pt, weight: "bold", anchor: "east")
    draw.line(P(170, y), P(178, y), stroke: st(c-axis, 0.8pt))
  }
  txt(48, 230, [羊群比例], size: 10pt, weight: "bold", angle: -90deg)

  for b in bars {
    let x = b.at(0)
    let h = b.at(2)
    rect(x - 10, 380 - h * 12.8, x + 10, 380, fill: c-bar, stroke: none)
    txt(x, 408, b.at(1), size: 7.8pt)
  }
  txt(500, 458, [成年母羊 CLA 病变患病率], size: 11.5pt, weight: "bold")
})
