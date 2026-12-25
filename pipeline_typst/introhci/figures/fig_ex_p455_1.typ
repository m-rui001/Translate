// ============================================================
// 练习题图（p455 第 1 题）—— 三种“目标/位置”关系的几何示意：
// (a) 大灰圆 + 绿实心圆重叠 + 左下绿环；(b) 灰圆后方偏移一灰圆再叠绿实心圆；
// (c) 虚线 Voronoi 分区 + 灰圆 + 绿实心小圆 + 多个绿环
// 原图：figures/fig_ex_p455_1.png（1380×321 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1380
#let H = 321
#let wcm = 15
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gfill = rgb("#16a049")
#let gring = rgb("#2eaa4f")
#let gcircle = rgb("#d8d9d9")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 12pt)

// 中心十字 “+”
#let plus(cx, cy, half: 9, w: 1.3pt) = {
  draw.line(P(cx - half, cy), P(cx + half, cy), stroke: (paint: ink, thickness: w))
  draw.line(P(cx, cy - half), P(cx, cy + half), stroke: (paint: ink, thickness: w))
}
// 虚线折线
#let dline(pts) = {
  draw.line(..pts.map(((x, y)) => P(x, y)),
    stroke: (paint: ink, thickness: 1.05pt, dash: (3.4pt, 2.6pt)))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.content(P(34, 26), anchor: "center", text(size: 13pt, fill: ink)[(a)])
  draw.circle(P(221.5, 148.5), radius: 138.5 * u, fill: gcircle, stroke: none)
  plus(221.5, 152)
  draw.circle(P(339.7, 101.3), radius: 48 * u, fill: gfill, stroke: none)
  draw.circle(P(57.8, 261.4), radius: 44 * u, stroke: (paint: gring, thickness: 2.5pt), fill: none)

  // ================= (b) =================
  draw.content(P(452, 26), anchor: "center", text(size: 13pt, fill: ink)[(b)])
  draw.circle(P(664.5, 148.5), radius: 138.5 * u, fill: gcircle, stroke: none)
  draw.circle(P(802, 105), radius: 48 * u, fill: gcircle, stroke: none)
  draw.circle(P(783.4, 101.3), radius: 48 * u, fill: gfill, stroke: none)
  plus(664, 146)
  draw.circle(P(501.5, 261.3), radius: 44 * u, stroke: (paint: gring, thickness: 2.5pt), fill: none)

  // ================= (c) =================
  // Voronoi 虚线段（节点与分支逐段取自原图）
  dline(((1000, 18), (1015, 88)))                       // 顶部 → 节点 A
  dline(((1015, 88), (872, 137)))                       // A → 左缘
  dline(((1015, 88), (1040, 148)))                      // A → 节点 B
  dline(((1143, 15), (1160, 64)))                       // 顶部 → 节点 C
  dline(((1160, 64), (1140, 135)))                      // C → 节点 E
  dline(((1160, 64), (1283, 134)))                      // C → 节点 D
  dline(((1040, 148), (1140, 135)))                     // B → E
  dline(((1040, 148), (1012, 210)))                     // B → 节点 F
  dline(((872, 214), (1012, 210)))                      // 左缘 → F
  dline(((1012, 210), (1048, 310)))                     // F → 底缘
  dline(((1140, 135), (1165, 262)))                     // E → 节点 G（穿过灰圆）
  dline(((1283, 134), (1165, 262)))                     // D → G
  dline(((1283, 134), (1378, 126)))                     // D → 右缘
  dline(((1165, 262), (1166, 310)))                     // G → 底缘

  // 灰圆、绿实心小圆、中心十字
  draw.circle(P(1156, 187), radius: 70 * u, fill: gcircle, stroke: none)
  draw.circle(P(1194.3, 154.8), radius: 17 * u, fill: gfill, stroke: none)
  plus(1156.5, 187)

  // 七个绿色空心环
  for c in ((1251.4, 61.4), (945.7, 73.2), (1054.9, 102.4), (977.2, 161.9),
            (1065.8, 207.5), (1273.6, 234.2), (964.2, 262.2)) {
    draw.circle(P(c.at(0), c.at(1)), radius: 16 * u,
      stroke: (paint: gring, thickness: 1.3pt), fill: none)
  }
}, length: 1cm)
