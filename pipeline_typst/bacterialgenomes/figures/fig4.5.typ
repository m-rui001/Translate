// =====================================================================
// 图 4.5 —— 链霉菌中的水平基因转移
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.5.png（1280×720）
// (A) 链霉菌属的简化系统发育树（楔形示 Actinobacteria、Other Streptomyces、
//     Clade I、Clade II），右侧箭头标示各支系间的 LGT 速率（每节点每百万年事件数）；
// (B) LGT 速率与节点枝长（系统发育亲缘关系）的散点图与幂律拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 确定性伪随机（用于散点的小扰动，避免运行时随机）
#let pr(k) = calc.abs(calc.rem(calc.sin(k * 12.9898) * 43758.5453, 1.0))

#context canvas({
  draw.rect(P(0, 0), P(1280, 720), fill: white, stroke: none)

  // ================= (A) 系统发育树 =================
  draw.content(P(28, 30), text(size: 14pt)[A], anchor: "north-west")
  // 树干
  draw.line(P(40, 198), P(78, 198), stroke: 1pt + rgb("#555555"))
  draw.line(P(78, 70), P(78, 520), stroke: 0.8pt + rgb("#555555"))
  draw.line(P(78, 198), P(140, 198), stroke: 0.8pt + rgb("#555555"))
  draw.line(P(140, 152), P(140, 462), stroke: 0.8pt + rgb("#555555"))
  draw.line(P(140, 462), P(368, 462), stroke: 0.8pt + rgb("#555555"))
  draw.line(P(78, 70), P(85, 70), stroke: 0.8pt)
  draw.line(P(368, 286), P(368, 462), stroke: 0.8pt + rgb("#555555"))

  // 四个楔形
  draw.line(P(85, 68), P(516, 68), P(516, 108), close: true, fill: rgb("#b39ddb"), stroke: 1pt)
  draw.line(P(140, 152), P(516, 152), P(516, 196), close: true, fill: rgb("#a5d6a7"), stroke: 1pt)
  draw.line(P(368, 286), P(516, 240), P(516, 352), close: true, fill: rgb("#f4a582"), stroke: 1pt)
  draw.line(P(368, 462), P(516, 408), P(516, 520), close: true, fill: rgb("#b0b8d4"), stroke: 1pt)
  // 楔形内文字
  draw.content(P(400, 88), text(size: 12pt, weight: "bold")[Actinobacteria], anchor: "center")
  draw.content(P(390, 172), text(size: 12pt, weight: "bold")[Other #emph[Streptomyces]], anchor: "center")
  draw.content(P(432, 296), text(size: 12pt, weight: "bold")[分支 I], anchor: "center")
  draw.content(P(432, 466), text(size: 12pt, weight: "bold")[分支 II], anchor: "center")

  // 右侧彩色连接箭头
  // 紫色：Actinobacteria → Clade I/II
  draw.line(P(516, 88), P(620, 88), P(620, 380), P(516, 380), stroke: 1.6pt + rgb("#7e57c2"))
  draw.line(P(516, 380), P(528, 374), P(528, 386), stroke: 1.6pt + rgb("#7e57c2"))
  // 绿色：Other Streptomyces → Clade I
  draw.line(P(516, 172), P(572, 172), P(572, 232), P(516, 232), stroke: 1.6pt + rgb("#2e7d32"))
  draw.line(P(516, 232), P(528, 226), P(528, 238), stroke: 1.6pt + rgb("#2e7d32"))
  // 红色：Clade I ↔ Clade II 以及自身
  draw.line(P(516, 318), P(600, 318), P(600, 440), P(516, 440), stroke: 2.4pt + rgb("#c62828"))
  draw.line(P(516, 440), P(530, 433), P(530, 447), stroke: 2.4pt + rgb("#c62828"))
  draw.line(P(516, 330), P(556, 330), P(556, 372), P(516, 372), stroke: 1.2pt + rgb("#c62828"))
  draw.line(P(516, 372), P(528, 367), P(528, 377), stroke: 1.2pt + rgb("#c62828"))
  draw.line(P(516, 332), P(548, 332), P(548, 342), P(516, 342), stroke: 2.4pt + rgb("#c62828"))
  draw.line(P(516, 342), P(528, 337), P(528, 347), stroke: 2.4pt + rgb("#c62828"))
  draw.content(P(540, 288), text(size: 12pt)[3.82], anchor: "center")
  // 蓝色：Clade II 自身
  draw.line(P(516, 500), P(560, 500), P(560, 548), P(516, 548), stroke: 2.4pt + rgb("#3f51b5"))
  draw.line(P(516, 548), P(528, 542), P(528, 554), stroke: 2.4pt + rgb("#3f51b5"))
  draw.content(P(550, 480), text(size: 12pt)[7.07], anchor: "center")

  // 时间轴
  draw.line(P(42, 572), P(560, 572), stroke: 1pt)
  for (x, lab) in ((62, "400"), (172, "300"), (280, "200"), (400, "100"), (504, "现今")) {
    draw.line(P(x, 562), P(x, 572), stroke: 1pt)
    draw.content(P(x, 588), text(size: 11pt)[#lab], anchor: "center")
  }
  draw.content(P(300, 618), text(size: 12pt)[百万年], anchor: "center")

  // 图例：平均 LGT 事件数/节点/百万年
  draw.content(P(174, 400), text(size: 10pt)[Average number of LGT], anchor: "center")
  draw.content(P(174, 416), text(size: 10pt)[events per node per my], anchor: "center")
  for (k, (w, lab)) in ((0, (34, "3.0+")), (1, (22, "1.5")), (2, (16, "1.0")), (3, (10, "0.25"))) {
    let yy = 438 + k * 17
    draw.line(P(150, yy), P(150 + w, yy), stroke: (2.6 - k * 0.5) * 1pt)
    draw.content(P(200, yy), text(size: 10pt)[#lab], anchor: "west")
  }

  // ================= (B) 散点图 =================
  draw.content(P(598, 30), text(size: 14pt)[B], anchor: "north-west")
  // 双对数坐标：x 0.1..1000，y 1..10000
  let lx(v) = 730 + (calc.log(v, base: 10) + 1) / 4 * (1218 - 730)
  let ly(v) = 620 - (calc.log(v, base: 10) - 0) / 4 * (620 - 90)
  draw.line(P(730, 90), P(730, 620), stroke: 1pt)
  draw.line(P(730, 620), P(1218, 620), stroke: 0.8pt + rgb("#555555"))
  // 水平网格线（1,10,100,1000,10000）
  for e in range(0, 5) {
    let yy = ly(calc.pow(10.0, e))
    draw.line(P(730, yy), P(1218, yy), stroke: 0.7pt + rgb("#888888"))
    draw.content(P(738, yy - 8), text(size: 10pt)[#(int(calc.pow(10.0, e)))], anchor: "west")
  }
  // x 轴刻度与标签
  for (v, lab) in ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100"), (1000, "1000")) {
    draw.line(P(lx(v), 620), P(lx(v), 628), stroke: 0.8pt)
    draw.content(P(lx(v), 644), text(size: 11pt)[#lab], anchor: "center")
  }
  // 次刻度（2..9）
  for e in range(-1, 4) {
    for m in range(2, 10) {
      let v = m * calc.pow(10.0, e)
      if v >= 0.1 and v <= 1000 { draw.line(P(lx(v), 620), P(lx(v), 625), stroke: 0.5pt) }
      if v >= 1 and v <= 10000 { draw.line(P(730, ly(v)), P(725, ly(v)), stroke: 0.5pt) }
    }
  }
  // 散点（按 y ≈ 369 x^-0.664 的幂律趋势加散布）
  for k in range(150) {
    let t = pr(k * 3 + 1)
    let lxv = calc.log(0.7, base: 10) + t * 2.1 // 0.7..~90
    let noise = (pr(k * 7 + 5) - 0.5) * 0.95
    let lxv2 = lxv + noise * 0.35
    let lyv2 = calc.log(369.0, base: 10) - 0.664 * lxv2 + noise * 0.45
    let xx = lx(calc.pow(10.0, lxv2))
    let yy = ly(calc.pow(10.0, lyv2))
    if xx < 1210 and yy > 95 and yy < 612 {
      draw.circle(P(xx, yy), radius: 2.3pt, fill: rgb("#4c72b0"), stroke: none)
    }
  }
  // 回归虚线（红棕）
  let x1 = 0.35
  let x2 = 420.0
  draw.line(P(lx(x1), ly(369 * calc.pow(x1, -0.664))), P(lx(x2), ly(369 * calc.pow(x2, -0.664))),
    stroke: (paint: rgb("#b2182b"), thickness: 2pt, dash: (5pt, 3pt)))
  // 轴标题与拟合公式
  draw.content(P(974, 680), text(size: 13pt)[节点分支长度（百万年）], anchor: "center")
  draw.content(P(670, 350), text(size: 13pt, rotate(-90deg, reflow: true)[每百万年检测到的水平基因转移数]), anchor: "center")
  draw.content(P(752, 134), text(size: 12pt)[R² = 0.662], anchor: "west")
  draw.content(P(752, 160), text(size: 12pt)[y = 369 x#super[-0.664]], anchor: "west")
})
