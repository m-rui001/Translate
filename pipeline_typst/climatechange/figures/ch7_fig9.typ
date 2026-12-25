// =====================================================================
// 图 7-9 —— 生物增强对硅酸盐风化平衡态的影响（五个情景 a–e）
// 原图：figures/ch7_fig9.png（1200×1002）
// 每幅子图：蓝色坐标轴、绿色“火山 CO₂ 释放速率”水平线、
// 红色实线风化率—温度曲线、红色虚线生物增强弧、蓝色平衡点 ES1/ES2/ES3
// 及表示平衡态漂移的黑色箭头。五图共用同一底图结构。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 1002
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, curve, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve, kit.circle)
#let u = kit.u

#set page(width: 15.53cm, height: 12.60cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.4pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2c5fa8")
#let c-red = rgb("#d92b2b")
#let c-green = rgb("#2f7a3a")

// 画一个子图（x0,y0 为面板左上角基准）
#let panel(x0, y0, tag, mode: "none", ox: 0) = {
  // 坐标轴
  draw.line(P(x0 + 20, y0 + 6), P(x0 + 20, y0 + 262), stroke: st(c-blue, 0.8pt))
  draw.line(P(x0 + 20, y0 + 262), P(x0 + 460, y0 + 262), stroke: st(c-blue, 0.8pt))
  // 绿色火山 CO2 释放速率线
  draw.line(P(x0 + 24, y0 + 122), P(x0 + 360, y0 + 122), stroke: st(c-green, 0.8pt))
  // 红色实线：低温线性段 + 高温陡升段
  curve(((x0 + 25, y0 + 250), (x0 + 70, y0 + 240), (x0 + 130, y0 + 228), (x0 + 200, y0 + 212)), stroke: st(c-red, 0.9pt))
  let join = (x0 + 285, y0 + 160)
  curve(((x0 + 200, y0 + 212), (x0 + 240, y0 + 190), join, (x0 + 330, y0 + 100), (x0 + 380, y0 + 45), (x0 + 420, y0 + 18)), stroke: st(c-red, 0.9pt))
  // 红色虚线生物增强弧
  let peak = (x0 + 190, y0 + 82)
  curve(((x0 + 108, y0 + 222), (x0 + 116, y0 + 170), (x0 + 130, y0 + 130), (x0 + 150, y0 + 100), peak, (x0 + 225, y0 + 100), (x0 + 245, y0 + 130), (x0 + 270, y0 + 152), join), stroke: st(c-red, 0.9pt, dash: "dashed"))
  // 平衡点：ES1 在虚线上升支与绿线交点；ES2 在下降支与绿线交点；ES3 在实线与绿线交点
  let es1 = (x0 + 122, y0 + 122)
  let es2 = (x0 + 252, y0 + 122)
  let es3 = (x0 + 305, y0 + 122)
  for p in (es1, es2, es3) { circle(p.at(0), p.at(1), 5, fill: c-blue, stroke: none) }
  txt(es1.at(0) - 8, es1.at(1) - 12, [ES 1], size: 5.0pt, anchor: "east")
  txt(es2.at(0) + 2, es2.at(1) - 12, [ES 2], size: 5.0pt, anchor: "west")
  txt(es3.at(0) + 6, es3.at(1) - 12, [ES 3], size: 5.0pt, anchor: "west")

  // 黑色平衡态移动箭头（按情景）
  let a(x1, y1, x2, y2) = {
    draw.line(P(x0 + x1, y0 + y1), P(x0 + x2, y0 + y2), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  }
  if mode == "a" {
    a(122, 122, 178, 122); a(178, 122, 178, 96); a(230, 122, 205, 122); a(260, 122, 300, 122); a(300, 122, 300, 96)
  } else if mode == "b" {
    a(122, 122, 185, 122); a(185, 122, 185, 94); a(235, 122, 210, 122); a(255, 122, 298, 122); a(298, 122, 298, 94)
  } else if mode == "c" {
    a(122, 122, 180, 122); a(180, 122, 180, 96); a(235, 122, 275, 122); a(275, 122, 275, 96); a(310, 122, 270, 122)
  } else if mode == "d" {
    a(122, 122, 190, 122); a(190, 122, 190, 94); a(225, 122, 200, 122); a(260, 122, 300, 122); a(300, 122, 300, 94); a(330, 122, 285, 122)
  } else if mode == "e" {
    a(122, 122, 185, 122); a(185, 122, 185, 94); a(230, 122, 205, 122); a(320, 122, 365, 122); a(365, 122, 365, 94)
  }

  // 标注（小字）
  txt(x0 + 195, y0 + 55, [最佳生物增强], size: 5.2pt)
  ln((x0 + 185, y0 + 64), (x0 + 185, y0 + 82), stroke: st(c-blue, 0.6pt), mark: (end: "stealth", scale: 0.45, fill: c-blue))
  txt(x0 + 140, y0 + 243, [最低温度], size: 5.2pt)
  txt(x0 + 140, y0 + 258, [生物增强], size: 5.2pt)
  ln((x0 + 140, y0 + 236), (x0 + 112, y0 + 220), stroke: st(c-blue, 0.6pt), mark: (end: "stealth", scale: 0.45, fill: c-blue))
  txt(x0 + 372, y0 + 178, [最高温度], size: 5.2pt)
  txt(x0 + 372, y0 + 193, [生物增强], size: 5.2pt)
  ln((x0 + 365, y0 + 172), (x0 + 288, y0 + 160), stroke: st(c-blue, 0.6pt), mark: (end: "stealth", scale: 0.45, fill: c-blue))
  txt(x0 + 366, y0 + 120, [火山 CO₂ 释放速率], size: 5.6pt, anchor: "west")
  // 平衡态图例框
  ln((x0 + 360, y0 + 155), (x0 + 360, y0 + 230), stroke: st(c-blue, 0.5pt, dash: "dashed"))
  ln((x0 + 360, y0 + 155), (x0 + 470, y0 + 155), stroke: st(c-blue, 0.5pt, dash: "dashed"))
  ln((x0 + 360, y0 + 230), (x0 + 470, y0 + 230), stroke: st(c-blue, 0.5pt, dash: "dashed"))
  ln((x0 + 470, y0 + 155), (x0 + 470, y0 + 230), stroke: st(c-blue, 0.5pt, dash: "dashed"))
  circle(x0 + 374, y0 + 168, 4, fill: c-blue, stroke: none)
  txt(x0 + 386, y0 + 168, [平衡状态], size: 5.4pt, anchor: "west")

  // 轴标签
  txt(x0 + 6, y0 + 150, [硅酸盐风化速率], size: 6.0pt, angle: 90deg)
  txt(x0 + 88, y0 + 135, [↑], size: 8pt)
  txt(x0 + 240, y0 + 296, [全球温度 →], size: 6.4pt)
  // 子图编号
  txt(x0 - 18, y0 + 16, tag, size: 10pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(38, 6, [a], mode: "a")
  panel(38, 352, [b], mode: "b")
  panel(676, 6, [c], mode: "c")
  panel(676, 352, [d], mode: "d")
  panel(360, 660, [e], mode: "e")
})
