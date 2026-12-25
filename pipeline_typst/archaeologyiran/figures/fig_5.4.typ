// =====================================================================
// 图 5.4 —— 扎格罗斯晚更新世—全新世降水量/植被变化综合柱状图
// 原图：figures/fig_5.4.jpg（709×757）
// 说明：左侧为 18,000–4,000 cal BC 时间轴与 GISP2 δ18O 曲线；中部依次为
//       Artemisia、Atriplex、Poaceae、Quercus、Pistacia 花粉百分比黑色面积图；
//       右侧为气候/植被分期（Upper Palaeolithic 等）与文字说明。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 709
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.55pt)
#let axis = (paint: rgb("#333333"), thickness: 0.6pt)

// 时间 y → 像素 y（18000 BC 在 y=0，4000 BC 在 y=735）
#let yr(v) = (18000 - v) * 735 / 14000

// 多边形面积图：给定 (y, 百分比) 序列与基线 x0、50% 宽 w50
#let area(x0, w50, data) = {
  let pts = (P(x0, 0),)
  for d in data {
    let (yv, pct) = d
    pts.push(P(x0 + w50 * pct / 50, yr(yv)))
  }
  pts.push(P(x0, 735))
  draw.line(..pts, close: true, fill: ink, stroke: (paint: ink, thickness: 0.4pt))
}

// 多行文字块
#let block(x, y, lines, sz: 5.8pt, lh: 10.5) = {
  for (i, line) in lines.enumerate() {
    draw.content(P(x, y + i * lh), text(size: sz)[#line], anchor: "none", ) // 占位，下方用 west 对齐
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 背景气候带 ----------------
  let bands = (
    (0, 38, rgb("#bcd4e6")), (38, 268, rgb("#d9e2e8")), (268, 355, rgb("#a9c2cf")),
    (355, 425, rgb("#a8c4e0")), (425, 588, rgb("#cfe7f5")), (588, 648, rgb("#e6f2f7")),
    (648, 735, rgb("#cfe7f5")),
  )
  for b in bands {
    draw.rect(P(58, b.at(0)), P(388, b.at(1)), fill: b.at(2), stroke: none)
  }
  // 数据区底色（δ18O 与花粉区）
  draw.rect(P(58, 0), P(358, 735), fill: none, stroke: none)

  // ---------------- GISP2 δ18O 曲线 ----------------
  let curve = ()
  for k in range(0, 121) {
    let yy = k * 735 / 120
    let t = k / 120
    // 基础漂移（由约 -4‰ 到 -7.5‰）叠加不规则波动
    let base = 88 + 26 * t
    let wig = 7 * calc.sin(k * 1.9) + 4 * calc.sin(k * 0.7 + 1) + 5 * calc.sin(k * 3.3 + 0.4)
    if k < 5 {
      wig = 0
    }
    curve.push(P(calc.min(calc.max(base + wig, 66), 130), yy))
  }
  draw.line(..curve, stroke: (paint: rgb("#222222"), thickness: 0.5pt))
  // 曲线分界竖线与花粉柱基线
  for x in (58, 158, 197, 255, 310, 340, 358) {
    draw.line(P(x, 0), P(x, 735), stroke: axis)
  }
  // 花粉柱之间的分隔线
  for x in (197, 255, 310, 340) {
    draw.line(P(x, 0), P(x, 735), stroke: axis)
  }
  // 黑色面积图（按原图形态近似）
  area(158, 27, ((18000, 32), (16000, 36), (14000, 28), (12500, 33), (11500, 38), (10500, 36),
    (9500, 33), (8000, 36), (6500, 39), (5200, 31), (4200, 24), (4000, 20)))
  area(197, 48, ((18000, 46), (16000, 44), (14000, 41), (12500, 46), (11500, 50), (10500, 44),
    (9500, 49), (8000, 46), (6500, 40), (5200, 42), (4200, 36), (4000, 34)))
  area(255, 45, ((18000, 13), (16000, 12), (15000, 10), (14000, 12), (13000, 18), (12000, 22),
    (11500, 34), (11000, 40), (10500, 36), (9500, 31), (8000, 33), (7000, 35), (6500, 46),
    (6200, 52), (5800, 44), (5200, 40), (4600, 44), (4200, 30), (4000, 26)))
  area(310, 34, ((18000, 0), (16000, 0), (14000, 0), (12500, 0), (11500, 1), (10500, 3),
    (9500, 8), (8500, 14), (7500, 22), (6500, 25), (6000, 30), (5500, 22), (5000, 20), (4000, 16)))
  area(340, 36, ((18000, 0), (16000, 0), (14000, 0), (12500, 0), (11500, 0), (10500, 1),
    (9500, 0), (8500, 2), (7500, 4), (6500, 8), (6200, 10), (5800, 12), (5200, 12), (4500, 14),
    (4000, 18)))

  // ---------------- 气候带/植被标签 ----------------
  let zone(x, y, s) = draw.content(P(x, y), text(size: 6.4pt, fill: rgb("#333333"))[#s], anchor: "center")
  zone(140, 26, "末次盛冰期")
  zone(135, 170, "更新世")
  draw.content(P(150, 318), text(size: 6pt, fill: rgb("#333333"))[博令期—], anchor: "center")
  draw.content(P(150, 330), text(size: 6pt, fill: rgb("#333333"))[阿勒罗德期], anchor: "center")
  zone(135, 394, "YOUNGER")
  zone(135, 406, "仙女木期")
  zone(130, 566, "全新世")

  // ---------------- 左侧纵轴 ----------------
  draw.line(P(58, 0), P(58, 735), stroke: axis)
  for v in range(4000, 18001, step: 1000) {
    let y = yr(v)
    draw.line(P(58, y), P(63, y), stroke: axis)
    draw.line(P(54, y), P(58, y), stroke: axis)
  }
  let yearlabs = ((4000, "4,000"), (6000, "6,000"), (8000, "8,000"), (10000, "10,000"),
    (12000, "12,000"), (14000, "14,000"), (16000, "16,000"), (18000, "18,000"))
  for yl in yearlabs {
    draw.content(P(53, yr(yl.at(0))), text(size: 6.8pt)[#yl.at(1)], anchor: "east")
  }
  draw.content(P(18, 16), text(size: 6.6pt)[校正公元前年], anchor: "west")

  // ---------------- 底部横轴 ----------------
  draw.line(P(58, 735), P(358, 735), stroke: axis)
  // δ18O 刻度
  for (xx, lab) in ((60, "-8"), (82, "-6"), (105, "-4"), (124, "-2")) {
    draw.line(P(xx, 735), P(xx, 739), stroke: axis)
    draw.content(P(xx, 748), text(size: 6pt)[#lab], anchor: "center")
  }
  draw.content(P(88, 760), text(size: 6.4pt)[GISP2 δ#super[18]O (‰)], anchor: "center")
  // 花粉柱刻度（0–50%）
  let cols = ((158, 185, "Artemisia"), (197, 245, "Atriplex"), (255, 300, "禾本科"),
    (310, 334, "Quercus"), (340, 356, "黄连木属"))
  for c in cols {
    let (x0, x50, nm) = c
    draw.line(P(x0, 735), P(x0, 740), stroke: axis)
    draw.line(P(x50, 735), P(x50, 740), stroke: axis)
    draw.content(P(x0, 746), text(size: 5.4pt)[0], anchor: "center")
    draw.content(P(x50, 746), text(size: 5.4pt)[50%], anchor: "center")
    draw.content(P((x0 + x50) / 2, 758), text(size: 6pt)[#nm], anchor: "center")
    // 每 10% 小刻度
    for k in range(1, 5) {
      let xx = x0 + (x50 - x0) * k / 5
      draw.line(P(xx, 735), P(xx, 737), stroke: axis)
    }
  }

  // ---------------- 分期柱（竖排文字） ----------------
  let periods = (
    ("旧石器时代晚期", 0, 160),
    ("后旧石器时代", 160, 385),
    ("过渡", 385, 455),
    ("新石器时代早期", 455, 580),
    ("Climax", 580, 660),
    ("铜石并用时代", 660, 735),
  )
  for p in periods {
    let (nm, y1, y2) = p
    draw.rect(P(358, y1), P(390, y2), fill: white, stroke: axis)
    let t = if nm.len() > 12 { 6.2pt } else { 7pt }
    draw.content(P(374, (y1 + y2) / 2), rotate(-90deg, reflow: true, text(size: t)[#nm]), anchor: "center")
  }
  // 分期栏右侧边界线与横向分隔线（延伸至正文右缘）
  draw.line(P(390, 0), P(390, 735), stroke: axis)
  for p in periods {
    draw.line(P(390, p.at(2)), P(690, p.at(2)), stroke: axis)
  }
  draw.line(P(690, 0), P(690, 735), stroke: axis)

  // ---------------- 右侧文字说明 ----------------
  let body(x, y, lines) = {
    for (i, line) in lines.enumerate() {
      draw.content(P(x, y + i * 10.2), text(size: 5.8pt)[#line], anchor: "none", ) 
    }
  }
  // 由于 CeTZ 的 anchor 需前沿对齐，用一个辅助把文字左对齐
  let textblock(x, y, lines, lh: 10.2, sz: 5.8pt) = {
    for (i, line) in lines.enumerate() {
      draw.content(P(x, y + i * lh), text(size: sz)[#line], anchor: "west")
    }
  }

  // Upper Palaeolithic
  textblock(400, 28, (
    "Dwarf-shrub cold 草原 含 very sparse arboreal",
    "cover.",
  ))
  textblock(400, 64, (
    "Oxygen isotope 值 指示 an 增加 内",
    "有效湿度 来自 16,400 公元前, followed 由 a",
    "renewed 期 的 干旱 来自 15,500 公元前.",
  ))
  // Epipalaeolithic
  textblock(400, 190, (
    "黄连木属 与 禾草 start expanding while",
    "Artemisia 花粉 值 decreased - climate still",
    "too 干旱 (或 too unstable) 为 deciduous Quercus",
    "至 spread.",
  ))
  textblock(400, 244, (
    "干旱 peaks around 13,500 公元前, followed 由",
    "增加 temperatures 与 有效湿度",
    "来自 13,200 公元前. Fluctuating 湖 levels 指示",
    "variable hydrological conditions.",
  ))
  // Transition
  textblock(400, 388, (
    "增加 内 Chenopodiaceae 与 Artemisia 花粉",
    "值 来自 10,900 公元前, indicating a return 至 干旱",
    "conditions",
  ))
  // Early Neolithic
  textblock(400, 462, (
    "扩张 的 黄连木属 之间 10,000 与 8,000 公元前",
    "coupled 含 a dramatic 扩张 的 禾草 与",
    "增加 内 降水.",
  ))
  textblock(400, 516, (
    "Oxygen isotope records 指示 高 seasonality",
    "含 湿 winters 与 干 summers.",
  ))
  // Climax
  textblock(400, 592, (
    "Deciduous Quercus spreading gradually 来自 8,000",
    "公元前.",
  ))
  // Chalcolithic
  textblock(400, 670, (
    "Zagrosian deciduous 橡树林地 established",
    "来自 约 6,200 公元前.",
  ))
})