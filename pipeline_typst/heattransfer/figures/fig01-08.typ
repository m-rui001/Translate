// =====================================================================
// 图 1.8 —— 一维导热控制体（薄板微元）的能量平衡
// 原图：figures/fig01-08.png（1521×982 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 982
#let u = W / 1521
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1521, 982), fill: white, stroke: none)

  // ---------- 斜视的薄板控制体 ----------
  // 正面（薄矩形）
  let p1 = P(310, 320)
  let p2 = P(375, 290)
  let p3 = P(375, 640)
  let p4 = P(310, 670)
  draw.line(p1, p2, p3, p4, close: true, fill: rgb("#f2f2f2"), stroke: 1.8pt)
  // 立体向右上的深度边
  let q1 = P(1030, 275)
  let q2 = P(1085, 245)
  let q3 = P(1085, 595)
  let q4 = P(1030, 625)
  draw.line(P(375, 290), q1, q2, q3, q4, P(375, 640), close: true, fill: rgb("#e8e8e8"), stroke: 1.8pt)
  // 内部虚线（隐藏边）
  draw.line(P(310, 320), P(1030, 275), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(1030, 275), P(1085, 245), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(375, 290), P(1030, 275), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))

  // 板内文字
  draw.content(P(650, 390), rotate(-4deg, text(size: fs(28))[面积 A]), anchor: "center")
  draw.content(P(650, 445), rotate(-4deg, text(size: fs(28))[质量，$rho A dif x$]), anchor: "center")

  // ---------- 左侧流入热流 ----------
  draw.line(P(180, 390), P(355, 455), stroke: 2.2pt)
  draw.line(P(355, 455), P(336, 452), stroke: 2.2pt)
  draw.line(P(355, 455), P(343, 438), stroke: 2.2pt)
  draw.content(P(300, 330), text(size: fs(25))[$Q = -k A (dif T)/(dif x)$], anchor: "center")

  // ---------- 右侧流出热流 ----------
  draw.line(P(1010, 510), P(1280, 620), stroke: 2.2pt)
  draw.line(P(1280, 620), P(1258, 618), stroke: 2.2pt)
  draw.line(P(1280, 620), P(1264, 602), stroke: 2.2pt)
  draw.content(P(1180, 500), text(size: fs(25))[$Q = -k A (dif T)/(dif x) |_(x + dif x)$], anchor: "center")

  // ---------- x 坐标与尺寸标注 ----------
  draw.line(P(310, 700), P(310, 740), stroke: 1.4pt)
  draw.line(P(375, 675), P(375, 740), stroke: 1.4pt)
  draw.line(P(310, 725), P(375, 725), stroke: 1.4pt)
  draw.content(P(300, 745), text(size: fs(25))[$x$], anchor: "center")
  draw.content(P(375, 745), text(size: fs(25))[$x + dif x$], anchor: "center")
  // 厚度 δx 标注箭头
  draw.line(P(280, 670), P(280, 700), stroke: 1.4pt)
  // 顶面温度与右侧标注
  draw.content(P(1050, 255), text(size: fs(24))[$T = T(x, t)$], anchor: "west")

  // 顶面热流引入箭头
  draw.line(P(420, 250), P(680, 230), stroke: 1.4pt)

  // ---------- 右下角净热流公式 ----------
  draw.content(P(700, 735), text(size: fs(25))[$Q_("net") = -k A$], anchor: "west")
  // 大括号分式
  draw.content(P(865, 735), text(size: fs(25))[$((dif T)/(dif x) |_(x + dif x) - (dif T)/(dif x) |_x)/(dif x)$], anchor: "west")
  draw.content(P(1210, 735), text(size: fs(25))[$dif x$], anchor: "west")
  // 推导等号
  draw.content(P(790, 850), text(size: fs(25))[$equiv (dif^2 T)/(dif x^2) |_x$], anchor: "west")
  draw.content(P(1100, 830), text(size: fs(22))[由], anchor: "west")
  draw.content(P(1100, 865), text(size: fs(22))[导数定义], anchor: "west")
  draw.content(P(1100, 900), text(size: fs(22))[], anchor: "west")
})
