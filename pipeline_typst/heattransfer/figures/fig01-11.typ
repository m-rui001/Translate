// =====================================================================
// 图 1.11 —— 被冷却物体内的温度分布（毕渥数约等于 1 的有限导热）
// 原图：figures/fig01-11.png（1475×1002 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 1002
#let u = W / 1475
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1475, 1002), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(300, 900), P(300, 200), stroke: 2pt)
  draw.line(P(300, 900), P(1400, 900), stroke: 2pt)
  draw.line(P(300, 200), P(291, 220), stroke: 2pt)
  draw.line(P(300, 200), P(309, 220), stroke: 2pt)
  draw.line(P(1400, 900), P(1378, 892), stroke: 2pt)
  draw.line(P(1400, 900), P(1378, 908), stroke: 2pt)
  draw.content(P(268, 185), text(size: fs(30))[$T$], anchor: "center")
  draw.content(P(1430, 900), text(size: fs(30))[$x$], anchor: "center")

  // 中心线（点划线）
  draw.line(P(300, 250), P(600, 250), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(300, 880), P(1400, 880), stroke: (paint: black, thickness: 1.2pt, dash: "dotted"))
  draw.content(P(260, 270), text(size: fs(28))[$T_0$], anchor: "center")
  draw.content(P(250, 885), text(size: fs(28))[$T_infinity$], anchor: "center")

  // 被冷却物体（下方斜线填充的半无限区域）
  draw.rect(P(300, 900), P(1010, 1030), fill: white, stroke: none)
  for i in range(30) {
    let x = 280 + i * 30
    draw.line(P(x, 905), P(x + 70, 1000), stroke: 1.2pt)
  }
  draw.content(P(650, 960), text(size: fs(26))[被冷却物体], anchor: "center")
  // 物体上表面（壁面）
  draw.line(P(300, 900), P(1010, 900), stroke: 2pt)

  // 物体内温度分布曲线：从 (300,T0) 平缓到壁面附近陡降，与壁面相交于 (1010, 880~900)
  draw.line(
    ..(P(320, 250), P(600, 255), P(780, 280), P(880, 350), P(950, 470), P(990, 650), P(1005, 830), P(1010, 900)),
    curve: "catmull-rom", stroke: 2.4pt,
  )
  // 壁面外侧延伸（小段水平线）
  draw.line(P(1010, 880), P(1120, 880), stroke: 2.4pt)
  draw.content(P(1140, 850), text(size: fs(24))[$T_("wall") tilde.eq T_infinity$], anchor: "west")

  // k_b/h 标注（物性长度）
  draw.line(P(1010, 560), P(1180, 560), stroke: 1.4pt)
  draw.line(P(1010, 560), P(1028, 552), stroke: 1.4pt)
  draw.line(P(1010, 560), P(1028, 568), stroke: 1.4pt)
  draw.line(P(1180, 560), P(1162, 552), stroke: 1.4pt)
  draw.line(P(1180, 560), P(1162, 568), stroke: 1.4pt)
  draw.line(P(1010, 520), P(1010, 900), stroke: 1.4pt)
  draw.content(P(940, 510), text(size: fs(28))[$(k_b)/h$], anchor: "center")

  // 底部 L 尺寸线
  draw.line(P(300, 1050), P(1010, 1050), stroke: 1.4pt)
  draw.line(P(300, 1050), P(320, 1042), stroke: 1.4pt)
  draw.line(P(300, 1050), P(320, 1058), stroke: 1.4pt)
  draw.line(P(1010, 1050), P(990, 1042), stroke: 1.4pt)
  draw.line(P(1010, 1050), P(990, 1058), stroke: 1.4pt)
  draw.content(P(650, 1080), text(size: fs(28))[$L$], anchor: "center")
})
