// ============================================================
//  图：味觉编码（FoN_OER_32-8_Taste-Coding，1281x~550）
//  上：标记线编码——三种细胞分别对甜、苦、鲜味放电；
//  下：群体编码——两种细胞对盐（NaCl）与酸（HCl）的组合反应。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 味蕾（小椭圆，内含粉红细胞）
#let tastebud(cx, cy) = {
  draw.circle(P(cx, cy), radius: (40 * u, 55 * u), fill: rgb("#e8a0b8"), stroke: 2pt + black)
  for i in range(5) {
    let a = -60deg + i * 30deg
    draw.line(P(cx + calc.cos(a) * 8, cy - 30), P(cx + calc.cos(a) * 22, cy + 35), stroke: 1.6pt + black)
  }
  // 顶部纤毛
  for i in range(5) {
    draw.line(P(cx - 12 + i * 6, cy - 55), P(cx - 12 + i * 6, cy - 68), stroke: 1.4pt + black)
  }
  // 底部神经
  draw.line(P(cx, cy + 55), P(cx, cy + 80), stroke: 2.2pt + black)
}
// 反应曲线：x0,y0 为基线左端；peaks 为列表 (x比例, 高度)
#let trace(x0, y0, w, peaks) = {
  draw.line(P(x0, y0), P(x0 + w, y0), stroke: 1pt + rgb("#999999"))
  let pts = (P(x0, y0),)
  for (t, h) in peaks {
    let x = x0 + t * w
    pts.push(P(x - 30, y0))
    pts.push(P(x - 12, y0 - h))
    pts.push(P(x, y0 - h))
    pts.push(P(x + 12, y0 - h))
    pts.push(P(x + 30, y0))
  }
  pts.push(P(x0 + w, y0))
  draw.line(..pts, stroke: 2.2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 上：标记线编码 ----------
  T(P(240, 50), [标记线编码], size: 15pt)
  tastebud(240, 130)
  T(P(180, 85), [细胞 1], size: 12pt)
  draw.line(P(170, 95), P(205, 115), stroke: 1.4pt + black)
  T(P(240, 85), [细胞 2], size: 12pt)
  draw.line(P(240, 95), P(240, 110), stroke: 1.4pt + black)
  T(P(300, 85), [细胞 3], size: 12pt)
  draw.line(P(305, 95), P(275, 115), stroke: 1.4pt + black)
  // 右侧曲线
  T(P(560, 50), [糖], size: 13pt)
  T(P(560, 78), [(甜)], size: 13pt)
  T(P(700, 50), [奎宁], size: 13pt)
  T(P(700, 78), [(苦)], size: 13pt)
  T(P(850, 50), [MSG], size: 13pt)
  T(P(850, 78), [(鲜)], size: 13pt)
  draw.content(P(450, 180), stack(dir: ttb, .."膜电位".clusters().map(c => text(size: 10pt, c))))
  T(P(380, 120), [细胞 1], size: 12pt, anchor: "end")
  trace(400, 130, 560, ((0.32, 8), (0.1, 45), (0.92, 4)))
  T(P(380, 200), [细胞 2], size: 12pt, anchor: "end")
  trace(400, 210, 560, ((0.28, 4), (0.12, 50), (0.55, 4), (0.9, 4)))
  T(P(380, 280), [细胞 3], size: 12pt, anchor: "end")
  trace(400, 290, 560, ((0.3, 8), (0.1, 4), (0.92, 48)))

  // ---------- 下：群体编码 ----------
  T(P(240, 360), [群体编码], size: 15pt)
  tastebud(240, 440)
  T(P(190, 395), [细胞 4], size: 12pt)
  draw.line(P(180, 405), P(215, 425), stroke: 1.4pt + black)
  T(P(290, 395), [细胞 5], size: 12pt)
  draw.line(P(295, 405), P(265, 425), stroke: 1.4pt + black)
  T(P(700, 360), [NaCl], size: 13pt)
  T(P(700, 388), [(咸)], size: 13pt)
  T(P(850, 360), [HCl], size: 13pt)
  T(P(850, 388), [(酸)], size: 13pt)
  draw.content(P(450, 460), stack(dir: ttb, .."膜电位".clusters().map(c => text(size: 10pt, c))))
  T(P(380, 420), [细胞 4], size: 12pt, anchor: "end")
  trace(400, 430, 560, ((0.1, 40), (0.55, 14), (0.92, 8)))
  T(P(380, 490), [细胞 5], size: 12pt, anchor: "end")
  trace(400, 500, 560, ((0.1, 8), (0.55, 30), (0.92, 48)))
})
