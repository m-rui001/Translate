// =====================================================================
// 图 4.8 —— 等截面直肋（fin）的导热与表面对流微元模型
// 原图：figures/fig04-08.png（1221×1436 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let Hpx = 1436
#let u = W / 1221
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1221, 1436), fill: white, stroke: none)

  // 顶部能量平衡公式
  draw.content(P(310, 100), text(size: fs(26))[$delta Q = overline(h) (P delta x) [$T(x) - T_infinity$]$], anchor: "west")

  // ---------- 右上：微元放大 ----------
  let bx0 = 880
  let bx1 = 1080
  let by0 = 120
  let by1 = 320
  // 微元轮廓（带波浪断口）
  draw.line(P(bx0, by0), P(bx1, by0), stroke: 2pt)
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 2pt)
  draw.line(..(P(bx0, by0), P(bx0 - 15, by0 + 70), P(bx0 + 10, by0 + 120), P(bx0, by1)), curve: "catmull-rom", stroke: 2pt)
  draw.line(..(P(bx1, by0), P(bx1 + 15, by0 + 70), P(bx1 - 10, by0 + 120), P(bx1, by1)), curve: "catmull-rom", stroke: 2pt)
  // 上下表面 δQ 箭头与 (T∞)
  draw.line(P((bx0 + bx1) / 2, by0), P((bx0 + bx1) / 2, by0 - 90), stroke: 2pt)
  draw.line(P((bx0 + bx1) / 2, by0 - 90), P((bx0 + bx1) / 2 - 10, by0 - 68), stroke: 2pt)
  draw.line(P((bx0 + bx1) / 2, by0 - 90), P((bx0 + bx1) / 2 + 10, by0 - 68), stroke: 2pt)
  draw.content(P((bx0 + bx1) / 2 - 15, by0 - 45), text(size: fs(22))[$delta Q$], anchor: "east")
  draw.content(P(1050, by0 - 90), text(size: fs(22))[$(T_infinity)$], anchor: "west")
  draw.line(P((bx0 + bx1) / 2, by1), P((bx0 + bx1) / 2, by1 + 100), stroke: 2pt)
  draw.line(P((bx0 + bx1) / 2, by1 + 100), P((bx0 + bx1) / 2 - 10, by1 + 78), stroke: 2pt)
  draw.line(P((bx0 + bx1) / 2, by1 + 100), P((bx0 + bx1) / 2 + 10, by1 + 78), stroke: 2pt)
  // δx 尺寸
  draw.line(P(bx0, by1 + 150), P(bx1, by1 + 150), stroke: 1.4pt)
  draw.line(P(bx0, by1 + 150), P(bx0 + 16, by1 + 142), stroke: 1.4pt)
  draw.line(P(bx0, by1 + 150), P(bx0 + 16, by1 + 158), stroke: 1.4pt)
  draw.line(P(bx1, by1 + 150), P(bx1 - 16, by1 + 142), stroke: 1.4pt)
  draw.line(P(bx1, by1 + 150), P(bx1 - 16, by1 + 158), stroke: 1.4pt)
  draw.line(P(bx0, by1 + 120), P(bx0, by1 + 165), stroke: 1.2pt)
  draw.line(P(bx1, by1 + 120), P(bx1, by1 + 165), stroke: 1.2pt)
  draw.content(P((bx0 + bx1) / 2, by1 + 180), text(size: fs(22))[$delta x$], anchor: "center")

  // ---------- 主图：从壁面伸出的肋 ----------
  // 壁面（左侧大斜矩形）
  draw.line(P(130, 330), P(470, 400), P(470, 1010), P(130, 880), close: true, fill: white, stroke: 2pt)
  // 肋：从壁面右侧伸出的长圆柱（斜向）
  let fx0 = 380
  let fx1 = 1560
  let fy0 = 760
  let fy1 = 500
  let R = 88
  // 肋身（两条平行线）
  draw.line(P(fx0, fy0 - R), P(fx1, fy1 - R), stroke: 2.4pt)
  draw.line(P(fx0, fy0 + R), P(fx1, fy1 + R), stroke: 2.4pt)
  // 左端半圆（靠壁）
  draw.arc(P(fx0, fy0), radius: R * u * 1cm, start: 90deg, stop: 270deg, stroke: 2.4pt)
  // 右端半圆
  draw.arc(P(fx1, fy1), radius: R * u * 1cm, start: -90deg, stop: 90deg, stroke: 2.4pt)
  // 中心线
  draw.line(P(fx0 - 60, fy0 + 20), P(fx1 + 80, fy1 - 20), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 右端 x 箭头
  draw.line(P(fx1 + 130, fy1), P(fx1 + 230, fy1 - 30), stroke: 2pt)
  draw.line(P(fx1 + 230, fy1 - 30), P(fx1 + 208, fy1 - 32), stroke: 2pt)
  draw.line(P(fx1 + 230, fy1 - 30), P(fx1 + 212, fy1 - 12), stroke: 2pt)
  draw.content(P(fx1 + 250, fy1 - 35), text(size: fs(24))[$x$], anchor: "west")

  // 周界 P 与截面积 A 标注
  draw.line(P(1200, 560), P(1120, 440), stroke: 1.6pt)
  draw.line(P(1120, 440), P(1060, 440), stroke: 1.6pt)
  draw.content(P(1050, 440), text(size: fs(22))[周长 P], anchor: "east")
  draw.line(P(1160, 640), P(1010, 720), stroke: 1.6pt)
  draw.line(P(1010, 720), P(960, 720), stroke: 1.6pt)
  draw.content(P(950, 720), text(size: fs(22))[面积 A], anchor: "east")
  // 微元截段
  draw.line(P(1130, 620), P(1145, 765), stroke: 1.6pt)
  draw.line(P(1190, 600), P(1205, 745), stroke: 1.6pt)
  draw.line(P(1130, 760), P(1190, 760), stroke: 1.4pt)
  draw.line(P(1130, 760), P(1148, 752), stroke: 1.4pt)
  draw.line(P(1130, 760), P(1148, 768), stroke: 1.4pt)
  draw.line(P(1190, 760), P(1172, 752), stroke: 1.4pt)
  draw.line(P(1190, 760), P(1172, 768), stroke: 1.4pt)
  draw.content(P(1230, 780), text(size: fs(22))[$delta x$], anchor: "west")

  // 壁面处温度 T(x=0)=To
  draw.line(P(440, 620), P(560, 560), stroke: 1.6pt)
  draw.line(P(560, 560), P(610, 560), stroke: 1.6pt)
  draw.content(P(620, 560), text(size: fs(22))[$T(x=0) = T_o$], anchor: "west")

  // 对流系数
  draw.content(P(1290, 650), text(size: fs(24))[$overline(h)$], anchor: "center")
  draw.content(P(1400, 560), text(size: fs(22))[$overline(h) L$], anchor: "west")
  draw.line(P(1370, 540), P(1320, 520), stroke: 1.4pt)
  // 周围流体温度 (T∞)
  draw.content(P(1290, 1060), text(size: fs(22))[$(T_infinity)$], anchor: "center")

  // x=0 与 x=L 标注
  draw.line(P(fx0 - 60, fy0 + 20), P(fx0 - 60, 1120), stroke: 1.4pt)
  draw.line(P(fx0 - 60, 1120), P(470, 1120), stroke: 1.4pt)
  draw.content(P(490, 1120), text(size: fs(24))[$x = 0$], anchor: "west")
  draw.line(P(fx1 + 60, fy1 + 20), P(fx1 + 60, 1120), stroke: 1.4pt)
  draw.content(P(fx1 + 70, 1120), text(size: fs(24))[$x = L$], anchor: "west")
  // 总长 L 双箭头
  draw.line(P(fx0 - 60, 990), P(fx1 + 60, 900), stroke: (paint: rgb("#555"), thickness: 1.6pt))
  draw.line(P(fx0 - 60, 990), P(fx0 - 30, 978), stroke: 1.6pt)
  draw.line(P(fx0 - 60, 990), P(fx0 - 34, 1004), stroke: 1.6pt)
  draw.line(P(fx1 + 60, 900), P(fx1 + 34, 906), stroke: 1.6pt)
  draw.line(P(fx1 + 60, 900), P(fx1 + 28, 916), stroke: 1.6pt)
  draw.content(P(900, 990), text(size: fs(24))[$L$], anchor: "center")
})
