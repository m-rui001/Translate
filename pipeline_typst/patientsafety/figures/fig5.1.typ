// =====================================================================
// 图 5.1 —— 事故与事件因果关系的瑞士奶酪模型（James Reason）
// 原图：fig5.1.png（1243×668 px）
// 四片立体奶酪依次排列（Successive layers of defenses）；红色 Hazard
// 箭头穿过各层孔洞，最终指向左下 ACCIDENT；上方与两侧为文字标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1243
#let PH = 668
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-face = rgb("#f6efb5")
#let c-side = rgb("#d4af28")
#let c-edge = rgb("#3d3d1a")
#let c-red = rgb("#d81e4a")

// 一片奶酪：前表面 + 右侧面 + 孔洞
#let slice(x1, y1, x2, y2, bx, by, sx, sy, holes) = {
  // 右侧面
  draw.line(P(x2, y2), P(x2 + sx, y2 + sy), P(bx + sx, by + sy), P(bx, by),
    close: true, fill: c-side, stroke: (paint: c-edge, thickness: 1.5pt))
  // 前表面
  draw.line(P(x1, y1), P(x2, y2), P(bx, by), P(x1 + (bx - x2), y1 + (by - y2)),
    close: true, fill: c-face, stroke: (paint: c-edge, thickness: 1.5pt))
  // 孔洞（椭圆：深色边 + 浅色内芯 + 金色内壁）
  for (hx, hy, rx, ry) in holes {
    draw.circle(P(hx, hy), radius: (rx * u, ry * u), fill: c-side, stroke: (paint: c-edge, thickness: 1.4pt))
    draw.circle(P(hx + 4, hy), radius: (rx * 0.72 * u, ry * 0.92 * u), fill: rgb("#fbf7d8"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 中央浅灰背景区
  draw.rect(P(140, 0), P(1105, PH), fill: rgb("#efefef"), stroke: none)

  // ---------- 四片奶酪（从右后到左前） ----------
  // 第 4 片（最右后）
  slice(835, 55, 965, 5, 995, 300, 30, -16, ((900, 90, 11, 14), (945, 100, 12, 16), (955, 180, 11, 15)))
  // 第 3 片
  slice(630, 120, 790, 70, 820, 385, 38, -18, ((680, 185, 18, 22), (735, 165, 16, 20), (770, 250, 17, 21), (700, 310, 16, 20)))
  // 第 2 片
  slice(425, 190, 595, 135, 625, 470, 40, -18, ((480, 250, 20, 25), (545, 230, 18, 22), (575, 320, 19, 23), (505, 390, 18, 22), (460, 390, 14, 18)))
  // 第 1 片（最左前）
  slice(215, 245, 400, 185, 430, 610, 42, -20, ((270, 300, 20, 26), (335, 270, 17, 22), (380, 380, 20, 24), (300, 465, 19, 24), (370, 520, 16, 20)))

  // ---------- 红色 Hazard 箭头 ----------
  draw.line(P(1128, 132), P(190, 530), stroke: (paint: c-red, thickness: 5.5pt))
  draw.line(P(155, 548), P(192, 506), P(222, 548), fill: c-red, stroke: none, close: true)
  draw.content(P(1160, 92), text(fill: c-red, size: 11.4pt)[HAZARDS], anchor: "center")
  draw.content(P(48, 590), text(fill: c-red, size: 11.4pt)[ACCIDENT], anchor: "center")

  // ---------- 说明文字 ----------
  draw.content(P(300, 148), text(size: 10.4pt)[Some holes due to], anchor: "center")
  draw.content(P(300, 174), text(size: 10.4pt)[active failures], anchor: "center")
  draw.content(P(630, 54), text(size: 10.4pt)[Other holes due to], anchor: "center")
  draw.content(P(630, 80), text(size: 10.4pt)[latent conditions], anchor: "center")
  draw.content(P(820, 476), rotate(-21deg, reflow: true, text(fill: c-red, size: 12pt)[SUCCESSIVE LAYERS OF DEFENSES]), anchor: "center")
})
