// 图 14.7：4°C 海水的声吸收（纯水、MgSO₄、B(OH)₃ 三条曲线与 ×16.3 / ×18 倍率标注）
#set page(width: 14cm, height: 18.92cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 1288
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 对数坐标：x 10^1 @ 135 → 10^6 @ 935
#let fx(e) = 135 + (e - 1) * 160
// y：10^-5 @ 1200 → 10^3 @ 8（每十倍频程 149 px）
#let fy(e) = 1200 - (e + 5) * 149

// 由 (f, α) 数据点连成折线（坐标均为对数量）
#let curve(pts) = {
  draw.line(..pts.map(((f, a)) => P(fx(calc.log(f, base: 10)), fy(calc.log(a, base: 10)))), stroke: 2pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(135, 8), P(935, 1200), stroke: 2pt + ink)
  // 水平与竖直网格
  for k in range(-5, 4) {
    let y = fy(k)
    draw.line(P(135, y), P(935, y), stroke: 1pt + luma(70))
    let lab = if k == -5 { "10#super[-5]" } else if k == 0 { "1" } else if k > 0 { "10" } else { "10#super[#(k)]" }
    if k in (-5, -4, -3, -2, -1, 0, 1) {
      draw.content(P(112, y), anchor: "east", text(size: 13pt, fill: ink)[#lab])
    } else {
      draw.content(P(112, y), anchor: "east", text(size: 13pt, fill: ink)[#if k == 2 { "100" } else { "10" }])
    }
  }
  for k in range(1, 6) {
    let x = fx(k)
    draw.line(P(x, 8), P(x, 1200), stroke: 1pt + luma(70))
    let lab = ("10", "100", "1000", "10,000", "100,000").at(k - 1)
    draw.content(P(x, 1226), anchor: "center", text(size: 13pt, fill: ink)[#lab])
  }
  // 左侧次刻度
  for k in range(-5, 3) {
    for j in (2, 3, 4, 5, 6, 7, 8, 9) {
      let y = fy(k) - 149 * calc.log(j, base: 10)
      draw.line(P(135, y), P(150, y), stroke: 1.2pt + ink)
    }
  }
  // 底部次刻度
  for k in range(1, 6) {
    for j in (2, 3, 4, 5, 6, 7, 8, 9) {
      let x = fx(k) + 160 * calc.log(j, base: 10)
      draw.line(P(x, 1200), P(x, 1185), stroke: 1.2pt + ink)
    }
  }

  // 纯水曲线（最下方）
  let water = ((15, 1e-5), (30, 3.5e-5), (100, 1.2e-4), (300, 4e-4), (1000, 1.6e-3), (3000, 7e-3),
    (1e4, 0.05), (3e4, 0.35), (1e5, 2.5), (3e5, 18), (6e5, 63))
  curve(water)
  // 水 + MgSO4 曲线（中间）
  let mgso4 = ((45, 1e-5), (100, 3.2e-5), (200, 1.2e-4), (500, 6e-4), (1000, 3e-3), (2000, 1.4e-2),
    (5000, 0.09), (1e4, 0.35), (2e4, 1.4), (5e4, 6.5), (1e5, 22), (2e5, 65), (4e5, 200), (6e5, 380))
  curve(mgso4)
  // 水 + MgSO4 + B(OH)3 曲线（最上方，加粗）
  let boric = ((10, 1e-5), (20, 3.5e-5), (50, 1.3e-4), (100, 3e-4), (200, 8e-4), (500, 3e-3), (1000, 9e-3),
    (2000, 2.3e-2), (5000, 0.085), (1e4, 0.24), (2e4, 0.72), (4e4, 2.3), (7e4, 6.5), (1e5, 13),
    (2e5, 36), (4e5, 110), (6e5, 260))
  curve(boric)
  // 对最上方曲线加粗描边
  let bpts = boric.map(((f, a)) => P(fx(calc.log(f, base: 10)), fy(calc.log(a, base: 10))))
  draw.line(..bpts, stroke: 3pt + ink)

  // 标题框
  draw.rect(P(218, 40), P(578, 155), stroke: 2.5pt + ink)
  draw.content(P(398, 72), anchor: "center", text(size: 15pt, fill: ink)[声吸收])
  draw.content(P(398, 102), anchor: "center", text(size: 15pt, fill: ink)[4°C 海水中])
  draw.content(P(398, 134), anchor: "center", text(size: 15pt, fill: ink)[P = 1 atm])

  // 曲线标注与箭头
  draw.content(P(220, 525), anchor: "west", text(size: 13pt, fill: ink)[水])
  draw.content(P(240, 562), anchor: "west", text(size: 13pt, fill: ink)[+ MgSO₄])
  draw.content(P(240, 598), anchor: "west", text(size: 13pt, fill: ink)[+ B(OH)₃])
  draw.line(P(378, 612), P(408, 628), stroke: 1.6pt + ink)
  draw.line(P(408, 628), P(402, 612), stroke: 1.6pt + ink)
  draw.line(P(408, 628), P(390, 632), stroke: 1.6pt + ink)

  draw.content(P(608, 742), anchor: "west", text(size: 13pt, fill: ink)[水])
  draw.content(P(626, 780), anchor: "west", text(size: 13pt, fill: ink)[+ MgSO₄])
  draw.line(P(600, 748), P(462, 702), stroke: 1.6pt + ink)
  draw.line(P(462, 702), P(482, 706), stroke: 1.6pt + ink)
  draw.line(P(462, 702), P(478, 716), stroke: 1.6pt + ink)

  draw.content(P(604, 870), anchor: "west", text(size: 13pt, fill: ink)[水])
  draw.line(P(596, 874), P(472, 856), stroke: 1.6pt + ink)
  draw.line(P(472, 856), P(492, 858), stroke: 1.6pt + ink)
  draw.line(P(472, 856), P(490, 868), stroke: 1.6pt + ink)

  // 倍率标注 ×16.3 与 ×18
  draw.line(P(322, 812), P(322, 968), stroke: 1.8pt + ink)
  draw.line(P(322, 812), P(315, 826), stroke: 1.8pt + ink)
  draw.line(P(322, 812), P(329, 826), stroke: 1.8pt + ink)
  draw.line(P(322, 968), P(315, 954), stroke: 1.8pt + ink)
  draw.line(P(322, 968), P(329, 954), stroke: 1.8pt + ink)
  draw.content(P(298, 888), anchor: "east", text(size: 14pt, fill: ink)[× 16.3])

  draw.line(P(318, 1005), P(318, 1185), stroke: 1.8pt + ink)
  draw.line(P(318, 1005), P(311, 1019), stroke: 1.8pt + ink)
  draw.line(P(318, 1005), P(325, 1019), stroke: 1.8pt + ink)
  draw.line(P(318, 1185), P(311, 1171), stroke: 1.8pt + ink)
  draw.line(P(318, 1185), P(325, 1171), stroke: 1.8pt + ink)
  draw.content(P(294, 1088), anchor: "east", text(size: 14pt, fill: ink)[× 18])

  // 轴标题
  draw.content(P(78, 560), anchor: "center", text(size: 15pt, fill: ink, rotate(-90deg, reflow: true)[α, dB/km]))
  draw.content(P(520, 1262), anchor: "center", text(size: 15pt, fill: ink)[频率（Hz）])
})
