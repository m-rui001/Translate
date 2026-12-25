// =====================================================================
// p067_0 —— 不同细度类型羊毛的折价与毛丛长度关系图
// 原图：p067_0.jpg（978×553）
// 内容：横轴 Staple length (mm) 七个区间（50-60 … >120），
//       纵轴 Discount applied (cents per kg clean) 0–200；
//       三条折线：Superfine（蓝实线）、Fine（深红虚线）、Medium（绿虚线）。
// 说明：坐标按原图像素量取（框：x 143–893，y 47–447，0 基线 y=447，2px/单位）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 978
#let H = 553
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-blue = rgb("#1f5fd0")
#let c-red = rgb("#a02020")
#let c-green = rgb("#4aa83a")
#let axis-col = rgb("#555555")

// 折线顶点（像素坐标）
#let blue = ((177, 103), (294, 253), (386, 400), (415, 447), (610, 447), (684, 434), (760, 357), (848, 123))
#let red = ((177, 227), (294, 336), (386, 420), (412, 447), (620, 447), (684, 439), (760, 396), (848, 265))
#let green = ((177, 215), (294, 350), (386, 426), (430, 445), (450, 447), (620, 447), (684, 445), (760, 409), (848, 295))

#let dash = (array: (5pt, 3pt))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 绘图框与刻度 ----------------
  rect(143, 47, 893, 447, fill: none, stroke: st(axis-col, 0.7pt))
  // y 轴刻度：0,40,80,120,160,200
  for i in range(0, 6) {
    let v = i * 40
    let y = 447 - v * 2
    draw.line(P(143, y), P(153, y), stroke: st(axis-col, 0.7pt))
    txt(135, y, str(v), size: 9.5pt, anchor: "east")
  }
  txt(68, 247, [折扣（美分/千克净毛）], size: 10pt, angle: -90deg)
  // x 轴类别刻度与标签
  let cats = ((192, "50-60"), (294, "60-70"), (386, "70-80"), (480, "80-90"), (573, "90-100"), (684, "100-120"), (840, ">120"))
  for c in cats {
    draw.line(P(c.at(0), 447), P(c.at(0), 437), stroke: st(axis-col, 0.7pt))
    txt(c.at(0), 470, c.at(1), size: 9.5pt)
  }
  txt(518, 508, [毛丛长度（mm）], size: 10.5pt)

  // ---------------- 三条折线 ----------------
  pl(blue, stroke: st(c-blue, 2.2pt))
  pl(red, stroke: st(c-red, 1.8pt, dash: dash))
  pl(green, stroke: st(c-green, 1.8pt, dash: dash))

  // ---------------- 图例（顶部居中） ----------------
  let ly = 116
  draw.line(P(332, ly), P(392, ly), stroke: st(c-blue, 2.2pt))
  txt(400, ly, [超细型], size: 9pt, anchor: "west")
  draw.line(P(525, ly), P(580, ly), stroke: st(c-red, 1.8pt, dash: dash))
  txt(588, ly, [细型], size: 9pt, anchor: "west")
  draw.line(P(662, ly), P(715, ly), stroke: st(c-green, 1.8pt, dash: dash))
  txt(723, ly, [中型], size: 9pt, anchor: "west")
})
