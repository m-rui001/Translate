// =====================================================================
// 图 1.10 —— 大毕渥数（k_body/h ≫ L）时物体内部温度近似均匀
// 原图：figures/fig01-10.png（1555×1371 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 1371
#let u = W / 1555
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1555, 1371), fill: white, stroke: none)

  // 坐标轴：T 轴在上方（垂直），x 向右
  let ax = 830
  let ay = 860
  draw.line(P(ax, ay), P(ax, 400), stroke: 2pt)
  draw.line(P(ax, ay), P(1460, ay), stroke: 2pt)
  draw.line(P(1460, ay), P(1440, ay - 8), stroke: 2pt)
  draw.line(P(1460, ay), P(1440, ay + 8), stroke: 2pt)
  draw.content(P(1480, ay + 25), text(size: fs(24))[$x thin (m)$], anchor: "center")

  // 物体内部温度分布：左侧近似水平，极窄的流体层内骤降
  // 画一条“上平台 + 陡降”的曲线
  let x091 = 800
  let x1000 = 860
  draw.line(
    ..(P(700, 200), P(800, 205), P(825, 220), P(810, 260), P(815, 380), P(830, 700), P(840, 830), P(860, 855), P(900, 858)),
    curve: "catmull-rom", stroke: 2.4pt,
  )
  // 下一段流体温度分布（朝向物体）
  draw.line(
    ..(P(650, 830), P(700, 790), P(770, 800), P(830, 840), P(880, 858)),
    curve: "catmull-rom", stroke: 2pt,
  )
  // 水平参考 T∞
  draw.line(P(760, 858), P(910, 858), stroke: 1.6pt)
  draw.content(P(760, 890), text(size: fs(24))[$T_infinity$], anchor: "center")

  // 右侧远处温度分布（线性降低到 T∞）
  draw.line(P(1350, 220), P(860, 850), stroke: 1.8pt)
  draw.line(P(860, 850), P(1220, 400), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))

  // 斜率三角形
  draw.line(P(940, 390), P(940, 470), stroke: 1.4pt)
  draw.line(P(940, 470), P(1080, 470), stroke: 1.4pt)
  draw.content(P(1010, 440), text(size: fs(24))[$1$], anchor: "center")
  draw.content(P(1000, 395), text(size: fs(24))[$dif T / dif x$], anchor: "center")
  draw.content(P(1070, 405), text(size: fs(22))[表面], anchor: "west")

  // 顶部注释
  draw.line(P(780, 185), P(720, 150), stroke: 1.6pt)
  draw.line(P(720, 150), P(738, 152), stroke: 1.6pt)
  draw.line(P(720, 150), P(730, 165), stroke: 1.6pt)
  draw.content(P(740, 120), text(size: fs(23))[物体内温度分布 $T_b (t, x)$], anchor: "west")

  draw.content(P(820, 235), text(size: fs(23))[$T_("surface") tilde.eq T " 全物体内" tilde.eq T_b$], anchor: "west")

  // 表面温度梯度公式
  draw.content(P(1000, 330), text(size: fs(22))[$, -= (q)/(k_("body")) = - ((T_b - T_infinity) overline(h))/(k_b) = ("表面温度")/("梯度")$], anchor: "west")

  // 物体旁流体温度分布注释
  draw.content(P(870, 760), text(size: fs(22))[紧邻物体流体的温度分布], anchor: "west")

  // 底部尺寸标注 L 与 k_body/h >> L
  draw.line(P(830, 1115), P(830, 1160), stroke: 1.4pt)
  draw.line(P(1420, 1115), P(1420, 1160), stroke: 1.4pt)
  draw.line(P(830, 1140), P(1420, 1140), stroke: 1.4pt)
  draw.line(P(830, 1140), P(850, 1132), stroke: 1.4pt)
  draw.line(P(830, 1140), P(850, 1148), stroke: 1.4pt)
  draw.line(P(1420, 1140), P(1400, 1132), stroke: 1.4pt)
  draw.line(P(1420, 1140), P(1400, 1148), stroke: 1.4pt)
  draw.content(P(800, 1145), text(size: fs(24))[$L$], anchor: "east")
  draw.content(P(1125, 1110), text(size: fs(24))[$(k_("body"))/h >> L$], anchor: "center")

  // 底部被截断的图注
  draw.content(P(90, 1260), text(size: fs(24))[) 毕渥数满足……的物体冷却，], anchor: "west")
})
