// 图 2.14 —— 四状态（A/C/G/T）马尔可夫链网络图（原图 640×560）
// 四个橙色节点代表当前碱基，灰色有向边与蓝色数字表示下一碱基的转移概率。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 560
#let u = 7.8 / W
#let orange = rgb("#E8A21C")
#let blue = rgb("#2B3CC4")
#let ec = rgb("#9A9A9A")

// 画一条带箭头的灰色有向边（自动缩短两端以避开节点圆）
#let edge(P, a, b, r: 42, sw: 2pt) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let p0 = (a.at(0) + ux * (r + 3), a.at(1) + uy * (r + 3))
  let p1 = (b.at(0) - ux * (r + 8), b.at(1) - uy * (r + 8))
  arrow(P, p0.at(0), p0.at(1), p1.at(0), p1.at(1), paint: ec, sw: sw, hs: 18)
}

#fig(W, H, u, P => {
  let C = (95, 105)
  let G = (455, 70)
  let A = (105, 500)
  let T = (505, 455)
  // 节点（橙色圆 + 黑色描边 + 黑色字母）
  for (pt, lab) in ((C, "C"), (G, "G"), (A, "A"), (T, "T")) {
    cr(P, pt.at(0), pt.at(1), 44 * u, fill: orange, paint: black, sw: 2pt)
    draw.content(P(pt.at(0), pt.at(1)), anchor: "center", text(size: 17pt, fill: black, font: ("Arial", "Noto Sans SC"), lab))
  }
  // 四条横向/纵向双向边
  edge(P, C, G)
  edge(P, G, C, r: 44)
  edge(P, C, A)
  edge(P, A, C, r: 44)
  edge(P, G, T)
  edge(P, T, G, r: 44)
  edge(P, A, T)
  edge(P, T, A, r: 44)
  // 对角线：A↔G 与 C↔T（交叉，带箭头）
  edge(P, A, G, r: 46, sw: 1.8pt)
  edge(P, G, A, r: 46, sw: 1.8pt)
  edge(P, C, T, r: 46, sw: 1.8pt)
  edge(P, T, C, r: 46, sw: 1.8pt)
  // 概率标签（蓝色）
  let pr = (size: 12pt, fill: blue, anchor: "center")
  t(P, 255, 96, "0.27", ..pr)
  t(P, 345, 82, "0.25", ..pr)
  t(P, 95, 285, "0.36", ..pr)
  t(P, 100, 385, "0.5", ..pr)
  t(P, 480, 220, "0.5", ..pr)
  t(P, 500, 320, "0.4", ..pr)
  t(P, 235, 210, "0.09", ..pr)
  t(P, 335, 205, "0.12", ..pr)
  t(P, 360, 320, "0.1", ..pr)
  t(P, 225, 320, "0.1", ..pr)
  t(P, 230, 470, "0.2", ..pr)
  t(P, 355, 462, "0.2", ..pr)
  // 四个角的自环（部分被原图边缘裁切）
  // C 的上左自环与标签 0.7（贴近左上边缘）
  let loop = (cx, cy, a0, a1, r) => {
    let pts = ()
    for k in range(15) {
      let a = (a0 + (a1 - a0) * k / 14) * calc.pi / 180
      pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    ln(P, pts, paint: ec, sw: 1.8pt)
  }
  loop(60, 60, 180, 290, 34)
  arrow(P, 67, 90, 72, 72, paint: ec, sw: 1.8pt, hs: 16)
  t(P, 8, 22, "0.7", size: 12pt, fill: blue, anchor: "start")
  // T 的下右自环与标签 0.3
  loop(560, 492, 0, 110, 34)
  arrow(P, 560, 526, 544, 510, paint: ec, sw: 1.8pt, hs: 16)
  t(P, 578, 512, "0.3", size: 12pt, fill: blue, anchor: "start")
  // A 的左下自环与 G 的右上自环（原图只露出局部线段）
  loop(65, 545, 90, 200, 34)
  loop(495, 28, 270, 380, 34)
}, size: 8pt)
