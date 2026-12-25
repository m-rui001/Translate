// =====================================================================
// p406_0 —— 断奶体重（kg）分布柱状图（羔羊百分比）
// 原图：p406_0.jpg（975×591）
// 内容：横轴 断奶体重（kg）22–10（递减排列），纵轴 羔羊百分比 0–18；
//       蓝色柱状：22:9.3、21:15.6、20:15.5、19:13.1、18:3.2、17:12.8、
//       16:12.7、15:10.2、14:2.7、13:1.8、12:1.4、11:0.2、10:0。
// 说明：坐标按原图像素量取（x 轴 0 → 450，每 2% 约 43.5px），柱位/柱高按原图量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 975
#let H = 591
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-blue = rgb("#4a8fe0")
#let c-axis = rgb("#888888")

// 柱中心 x、标签、柱高（%）
#let bars = ((165, "22", 9.3), (228, "21", 15.6), (290, "20", 15.5), (353, "19", 13.1), (415, "18", 3.2), (477, "17", 12.8), (540, "16", 12.7), (602, "15", 10.2), (665, "14", 2.7), (728, "13", 1.8), (790, "12", 1.4), (853, "11", 0.2), (915, "10", 0))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(120, 450), P(945, 450), stroke: st(c-axis, 0.9pt))
  draw.line(P(120, 450), P(120, 30), stroke: st(c-axis, 0.9pt))
  // y 刻度 0–18 每 2（0 在 y=450，每 2% 约 43.5px）
  for i in range(0, 10) {
    let v = i * 2
    let y = 450 - v * 21.75
    draw.line(P(120, y), P(128, y), stroke: st(c-axis, 0.9pt))
    txt(112, y, if v == 0 {[0]} else {str(v)}, size: 8pt, anchor: "east", weight: "bold")
  }
  // 轴标题
  txt(520, 575, [断奶体重（kg）], size: 14pt, weight: "bold")
  txt(30, 300, [每], size: 9pt, weight: "bold", angle: -90deg)
  txt(58, 300, [羔羊百分比], size: 11pt, weight: "bold", angle: -90deg)

  // ---------------- 柱与类别标签 ----------------
  for b in bars {
    let x = b.at(0)
    let h = b.at(2)
    if h > 0 {
      rect(x - 11.5, 450 - h * 21.75, x + 11.5, 450, fill: c-blue, stroke: none)
    }
    draw.line(P(x, 450), P(x, 458), stroke: st(c-axis, 0.9pt))
    txt(x, 476, b.at(1), size: 10pt, weight: "bold")
  }
  // 两端短横线框（原图 22 左侧与 10 右侧的轴端小缺口）
  draw.line(P(130, 444), P(130, 456), stroke: st(c-axis, 0.9pt))
  draw.line(P(935, 444), P(935, 456), stroke: st(c-axis, 0.9pt))
})
