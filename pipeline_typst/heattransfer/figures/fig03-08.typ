// =====================================================================
// 图 3.8 —— 顺流与逆流换热器的温度分布及结构示意
// 原图：figures/fig03-08.png（1650×1096 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 1096
#let u = W / 1650
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 底部换热器结构简图：parallel 或 counter
#let he-simple(cx, cy, counter: false) = {
  let L = 370
  let R = 48
  // 外管
  draw.line(..(P(cx - L / 2, cy - R), P(cx + L / 2, cy - R), P(cx + L / 2, cy + R), P(cx - L / 2, cy + R)), close: true, fill: white, stroke: 2pt)
  // 内管
  draw.line(P(cx - L / 2 + 30, cy - 14), P(cx + L / 2 - 30, cy - 14), stroke: 1.4pt)
  draw.line(P(cx - L / 2 + 30, cy + 14), P(cx + L / 2 - 30, cy + 14), stroke: 1.4pt)
  // 两端接管与箭头
  let dirs = if counter { (-1, 1) } else { (1, 1) }
  // 壳程出口/入口（四根斜接管）
  draw.line(P(cx - L / 2, cy), P(cx - L / 2 - 55, cy - 60), stroke: 2pt)
  draw.line(P(cx - L / 2, cy), P(cx - L / 2 - 55, cy + 60), stroke: 2pt)
  draw.line(P(cx + L / 2, cy), P(cx + L / 2 + 55, cy - 60), stroke: 2pt)
  draw.line(P(cx + L / 2, cy), P(cx + L / 2 + 55, cy + 60), stroke: 2pt)
  // 箭头头部
  draw.line(P(cx - L / 2 - 55, cy - 60), P(cx - L / 2 - 38, cy - 40), stroke: 2pt)
  draw.line(P(cx - L / 2 - 55, cy + 60), P(cx - L / 2 - 38, cy + 40), stroke: 2pt)
  draw.line(P(cx + L / 2 + 55, cy - 60), P(cx + L / 2 + 38, cy - 40), stroke: 2pt)
  draw.line(P(cx + L / 2 + 55, cy + 60), P(cx + L / 2 + 38, cy + 40), stroke: 2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1650, 1096), fill: white, stroke: none)

  // =============== 左：Parallel-flow ===============
  let gx0 = 150
  let gx1 = 660
  let gy0 = 110
  let gy1 = 530
  // 坐标轴
  draw.line(P(gx0, gy1), P(gx0, gy0), stroke: 2pt)
  draw.line(P(gx0, gy1), P(gx1 + 30, gy1), stroke: 2pt)
  draw.line(P(gx0, gy0), P(gx0 - 8, gy0 + 20), stroke: 2pt)
  draw.line(P(gx0, gy0), P(gx0 + 8, gy0 + 20), stroke: 2pt)
  draw.line(P(gx1 + 30, gy1), P(gx1 + 8, gy1 - 8), stroke: 2pt)
  draw.line(P(gx1 + 30, gy1), P(gx1 + 8, gy1 + 8), stroke: 2pt)
  draw.content(P(gx0 - 25, gy0), text(size: fs(22))[$T$], anchor: "center")
  draw.content(P((gx0 + gx1) / 2, gy1 + 45), text(size: fs(20))[长度或面积], anchor: "center")
  // 右侧竖线（长度终点）
  draw.line(P(gx1, gy0), P(gx1, gy1), stroke: 1.4pt)

  // 热流体：从左上 (Thin) 下降到 (Thout)
  draw.line(..(P(gx0, 200), P(320, 255), P(500, 310), P(gx1, 355)), curve: "catmull-rom", stroke: 2.2pt)
  // 冷流体：从左下 (Tcin) 上升到 (Tcout)
  draw.line(..(P(gx0, 480), P(300, 440), P(480, 390), P(gx1, 365)), curve: "catmull-rom", stroke: 2.2pt)
  // 曲线上的流向箭头
  draw.line(P(470, 305), P(500, 312), stroke: 2.2pt)
  draw.line(P(500, 312), P(488, 302), stroke: 2.2pt)
  draw.line(P(500, 312), P(486, 315), stroke: 2.2pt)
  draw.line(P(480, 390), P(450, 405), stroke: 2.2pt)
  draw.line(P(450, 405), P(462, 396), stroke: 2.2pt)
  draw.line(P(450, 405), P(465, 410), stroke: 2.2pt)

  // 标注
  draw.content(P(gx0 - 20, 200), text(size: fs(22))[$T_("hin")$], anchor: "east")
  draw.content(P(gx0 - 20, 480), text(size: fs(22))[$T_("cin")$], anchor: "east")
  draw.content(P(gx1 + 20, 355), text(size: fs(20))[$T_("hout")$], anchor: "west")
  draw.content(P(gx1 + 20, 385), text(size: fs(20))[$T_("cout")$], anchor: "west")
  // ΔTb 总温差双箭头
  draw.line(P(gx0 - 75, 200), P(gx0 - 75, 480), stroke: 1.4pt)
  draw.line(P(gx0 - 75, 200), P(gx0 - 83, 220), stroke: 1.4pt)
  draw.line(P(gx0 - 75, 200), P(gx0 - 67, 220), stroke: 1.4pt)
  draw.line(P(gx0 - 75, 480), P(gx0 - 83, 460), stroke: 1.4pt)
  draw.line(P(gx0 - 75, 480), P(gx0 - 67, 460), stroke: 1.4pt)
  draw.content(P(gx0 - 105, 340), text(size: fs(21))[$Delta T_b$], anchor: "center")
  // 局部 ΔT 双箭头（中间位置）
  draw.line(P(390, 280), P(390, 415), stroke: 1.4pt)
  draw.line(P(390, 280), P(382, 298), stroke: 1.4pt)
  draw.line(P(390, 280), P(398, 298), stroke: 1.4pt)
  draw.line(P(390, 415), P(382, 397), stroke: 1.4pt)
  draw.line(P(390, 415), P(398, 397), stroke: 1.4pt)
  draw.content(P(350, 345), text(size: fs(21))[$Delta T$], anchor: "center")
  // dA 微元段
  draw.line(P(330, 500), P(330, 560), stroke: 1.2pt)
  draw.line(P(430, 500), P(430, 560), stroke: 1.2pt)
  draw.line(P(340, 540), P(420, 540), stroke: 1.4pt)
  draw.line(P(340, 540), P(355, 533), stroke: 1.4pt)
  draw.line(P(420, 540), P(405, 533), stroke: 1.4pt)
  draw.content(P(465, 545), text(size: fs(20))[$d A$], anchor: "west")
  // ΔTa 出口小温差
  draw.line(P(gx1 + 35, 355), P(gx1 + 35, 385), stroke: 1.4pt)
  draw.content(P(gx1 + 75, 370), text(size: fs(21))[$Delta T_a$], anchor: "west")

  // 下方结构图
  he-simple(400, 790, counter: false)
  draw.content(P(400, 790), text(size: fs(22))[顺流], anchor: "center")
  draw.content(P(400, 990), text(size: fs(22))[顺流], anchor: "center")

  // =============== 右：Counterflow ===============
  let hx0 = 950
  let hx1 = 1420
  let hy0 = 110
  let hy1 = 530
  draw.line(P(hx0, hy1), P(hx0, hy0), stroke: 2pt)
  draw.line(P(hx0, hy1), P(hx1 + 30, hy1), stroke: 2pt)
  draw.line(P(hx0, hy0), P(hx0 - 8, hy0 + 20), stroke: 2pt)
  draw.line(P(hx0, hy0), P(hx0 + 8, hy0 + 20), stroke: 2pt)
  draw.line(P(hx1 + 30, hy1), P(hx1 + 8, hy1 - 8), stroke: 2pt)
  draw.line(P(hx1 + 30, hy1), P(hx1 + 8, hy1 + 8), stroke: 2pt)
  draw.content(P(hx0 - 25, hy0), text(size: fs(22))[$T$], anchor: "center")
  draw.content(P((hx0 + hx1) / 2, hy1 + 45), text(size: fs(20))[长度或面积], anchor: "center")
  draw.line(P(hx1, hy0), P(hx1, hy1), stroke: 1.4pt)

  // 热流体：从左上(Thin)下降到右下(Thout)
  draw.line(..(P(hx0, 195), P(1120, 220), P(1300, 370), P(hx1, 470)), curve: "catmull-rom", stroke: 2.2pt)
  // 冷流体：从左下(Tcin)上升到右上(Tcout)
  draw.line(..(P(hx0, 495), P(1120, 460), P(1300, 290), P(hx1, 180)), curve: "catmull-rom", stroke: 2.2pt)
  // 箭头表示方向
  draw.line(P(1190, 320), P(1215, 345), stroke: 2.2pt)
  draw.line(P(1215, 345), P(1201, 339), stroke: 2.2pt)
  draw.line(P(1215, 345), P(1207, 328), stroke: 2.2pt)
  draw.line(P(1190, 340), P(1165, 315), stroke: 2.2pt)
  draw.line(P(1165, 315), P(1179, 321), stroke: 2.2pt)
  draw.line(P(1165, 315), P(1173, 332), stroke: 2.2pt)

  // 标注
  draw.content(P(hx0 - 15, 195), text(size: fs(22))[$T_("hin")$], anchor: "east")
  draw.content(P(hx0 - 15, 495), text(size: fs(22))[$T_("cin")$], anchor: "east")
  draw.content(P(hx1 + 20, 470), text(size: fs(20))[$T_("hout")$], anchor: "west")
  draw.content(P(hx1 + 20, 180), text(size: fs(20))[$T_("cout")$], anchor: "west")
  // ΔTa 入口处小温差
  draw.line(P(hx1 + 35, 180), P(hx1 + 35, 215), stroke: 1.4pt)
  draw.content(P(hx1 + 75, 200), text(size: fs(21))[$Delta T_a$], anchor: "west")
  // ΔTb 出口处小温差
  draw.line(P(hx1 + 35, 470), P(hx1 + 35, 515), stroke: 1.4pt)
  draw.content(P(hx1 + 75, 492), text(size: fs(21))[$Delta T_b$], anchor: "west")

  // 下方结构图
  he-simple(1190, 790, counter: true)
  draw.content(P(1190, 790), text(size: fs(22))[逆流], anchor: "center")
  draw.content(P(1190, 990), text(size: fs(22))[逆流], anchor: "center")
})
