// =====================================================================
// 图 3.42 —— 克隆形成实验（2D / 3D）标准流程
// 原图：pipeline_typst/radiobiology/figures/fig_3.42.png（1248×914 px）
// 上部：单层细胞消化、计数、制备细胞悬液，分为 2D 与 3D 两条路线；
// 2D：梯度接种（0/2/4/6 Gy）→ 37 °C 培养 1–3 周 → 固定染色 → 计数；
// 3D：琼脂糖包埋培养 → 96 孔板人工/自动计数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1248
#set page(width: W * 1cm, height: 914 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(70, 140, 200)
#let c-red = rgb(205, 85, 95)
#let c-purp = rgb(95, 60, 150)

#let arrow(x0, y0, x1, y1, col: c-blue, w: 1.4pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 10 * calc.cos(a), y1 + 10 * calc.sin(a)), stroke: w + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 914), fill: white, stroke: none)

  // ================= 顶部：单层细胞 → 消化 → 计数 → 细胞悬液 =================
  // 细胞培养瓶（倾斜瓶 + 橙红液体）
  draw.line(P(120, 60), P(200, 35), stroke: 5pt + rgb(200, 200, 200), line-cap: "round")
  draw.line(P(122, 82), P(202, 57), stroke: 2pt + rgb(200, 200, 200), line-cap: "round")
  draw.line(P(120, 60), P(122, 82), stroke: 3pt + rgb(200, 200, 200))
  draw.line(P(200, 35), P(202, 57), stroke: 3pt + rgb(200, 200, 200))
  draw.line(P(130, 78), P(195, 60), stroke: 7pt + rgb(225, 105, 100), line-cap: "round")
  draw.circle(P(115, 62), radius: 10 * u, fill: rgb(230, 110, 60), stroke: none)
  draw.content(P(120, 120), text(size: 9pt)[单层细胞], anchor: "center")
  arrow(225, 48, 285, 48)
  draw.content(P(300, 38), text(size: 9pt)[胰酶], anchor: "center")
  arrow(335, 48, 390, 48)
  // 血细胞计数板（蓝格）
  draw.rect(P(410, 25), P(490, 85), fill: rgb(200, 225, 245), stroke: rgb(120, 160, 200) + 1pt)
  for i in range(1, 6) {
    draw.line(P(410 + i * 13.3, 25), P(410 + i * 13.3, 85), stroke: 0.6pt + rgb(120, 160, 200))
    draw.line(P(410, 25 + i * 10), P(490, 25 + i * 10), stroke: 0.6pt + rgb(120, 160, 200))
  }
  draw.content(P(430, 120), text(size: 9pt)[精确计数], anchor: "center")
  draw.content(P(430, 142), text(size: 9pt)[（手动或细胞计数仪）], anchor: "center")
  arrow(510, 48, 600, 48)
  // 离心管（粉红液体）
  draw.rect(P(620, 5), P(650, 110), fill: rgb(250, 240, 245), stroke: rgb(180, 180, 180) + 1pt, radius: 16pt)
  draw.rect(P(624, 40), P(646, 105), fill: rgb(245, 170, 195), stroke: none, radius: 8pt)
  draw.content(P(660, 38), text(size: 9pt)[细胞悬液], anchor: "mid-west")
  draw.content(P(660, 62), text(size: 9pt)[（细胞/mL）], anchor: "mid-west")

  // ================= 2D / 3D 分支 =================
  draw.rect(P(520, 175), P(615, 225), fill: c-blue, stroke: none, radius: 10pt)
  draw.content(P(568, 200), text(size: 11pt, fill: white)[2D], anchor: "center")
  draw.rect(P(750, 175), P(845, 225), fill: c-blue, stroke: none, radius: 10pt)
  draw.content(P(798, 200), text(size: 11pt, fill: white)[3D], anchor: "center")
  arrow(650, 150, 520, 178, col: rgb(150, 190, 220))
  arrow(680, 150, 750, 195, col: rgb(150, 190, 220))
  arrow(560, 230, 400, 285, col: rgb(150, 190, 220))
  arrow(830, 230, 960, 285, col: rgb(150, 190, 220))

  // ================= 2D 支路：接种与梯度照射 =================
  draw.content(P(380, 270), text(size: 9.5pt)[确保均匀、稀疏接种], anchor: "center")
  draw.content(P(380, 295), text(size: 9.5pt)[每个条件三复孔], anchor: "center")
  // 4 个红色培养皿
  for (i, (cx, lbl, dose)) in ((0, (160, [100 个细胞], [0 Gy])), (1, (315, [500 个细胞], [2 Gy])),
    (2, (465, [1500 个细胞], [4 Gy])), (3, (615, [4000 个细胞], [6 Gy]))) {
    draw.circle(P(cx, 335), radius: (48 * u, 26 * u), fill: rgb(210, 75, 75), stroke: rgb(180, 60, 60) + 2pt)
    draw.circle(P(cx, 335), radius: (48 * u, 26 * u), fill: none, stroke: rgb(230, 230, 230) + 1.5pt)
    draw.content(P(cx, 395), text(size: 9pt)[#lbl], anchor: "center")
    arrow(cx, 405, cx, 445)
    draw.content(P(cx + 16, 465), text(size: 9.5pt)[#dose], anchor: "mid-west")
  }
  // 孵育蓝条
  draw.rect(P(140, 505), P(1180, 545), fill: c-blue, stroke: none, radius: 6pt)
  draw.content(P(660, 525), text(size: 12pt, fill: white)[37°C 孵育 1–3 周], anchor: "center")

  // 底部：固定染色与培养孔
  // 三个试剂瓶
  for (i, (x, col)) in ((0, (285, rgb(160, 190, 230))), (1, (330, rgb(190, 200, 230))), (2, (375, rgb(200, 230, 225)))) {
    draw.rect(P(x, 585), P(x + 26, 640), fill: rgb(240, 245, 248), stroke: rgb(180, 180, 180) + 0.8pt, radius: 4pt)
    draw.rect(P(x, 600), P(x + 26, 635), fill: col, stroke: none, radius: 2pt)
    draw.rect(P(x + 4, 575), P(x + 22, 587), fill: col, stroke: none, radius: 2pt)
  }
  draw.content(P(420, 590), text(size: 9pt)[固定、染色、], anchor: "mid-west")
  draw.content(P(420, 615), text(size: 9pt)[洗涤], anchor: "mid-west")
  // 4 个培养孔（圆形，含紫色克隆）
  let colony-counts = (13, 11, 8, 3)
  for i in range(4) {
    let cx = 160 + i * 152
    let cy = 760
    draw.circle(P(cx, cy), radius: 58 * u, fill: rgb(235, 232, 228), stroke: rgb(120, 150, 170) + 3pt)
    // 克隆：按序号伪随机分布
    for k in range(colony-counts.at(i)) {
      let a = k * 137.5deg
      let r = 12 + 4.2 * calc.sqrt(k)
      draw.circle(P(cx + r * calc.cos(a) * 0.9, cy + r * calc.sin(a) * 0.72), radius: (6.5 * u), fill: c-purp, stroke: none)
    }
    arrow(cx, 565, cx, 695, col: rgb(150, 190, 220))
  }

  // 底部统计表（文字）
  draw.content(P(10, 855), text(size: 9pt)[计数集落], anchor: "mid-west")
  draw.content(P(10, 882), text(size: 9pt)[接种效率], anchor: "mid-west")
  draw.content(P(10, 908), text(size: 9pt)[存活分数], anchor: "mid-west")
  let cols = (160, 312, 464, 616)
  for (i, cx) in cols.enumerate() {
    let counted = ("80", "80", "50", "20").at(i)
    let eff = ("80%", "-", "-", "-").at(i)
    let surv = ("-", "0,20", "0,042", "0,00625").at(i)
    draw.content(P(cx, 855), text(size: 9pt)[#counted], anchor: "center")
    draw.content(P(cx, 882), text(size: 9pt)[#eff], anchor: "center")
    draw.content(P(cx, 908), text(size: 9pt)[#surv], anchor: "center")
  }

  // ================= 3D 支路 =================
  // 培养小瓶（分层：上粉红培养基、下橙色基质胶 + 小点）
  draw.rect(P(775, 310), P(848, 420), fill: rgb(248, 248, 250), stroke: rgb(150, 150, 150) + 1.5pt, radius: 5pt)
  draw.rect(P(779, 330), P(844, 365), fill: rgb(240, 130, 140), stroke: none)
  draw.rect(P(779, 368), P(844, 412), fill: rgb(245, 190, 130), stroke: none)
  for i in range(20) {
    draw.circle(P(786 + calc.rem(i * 11, 52), 378 + calc.rem(i * 17, 28)), radius: 2.2 * u, fill: rgb(200, 130, 60), stroke: none)
  }
  // 标签与引线
  draw.content(P(885, 335), text(size: 9pt)[培养基], anchor: "mid-west")
  draw.line(P(878, 335), P(852, 335), stroke: 1.2pt + black)
  draw.content(P(885, 368), text(size: 9pt)[基质中的细胞], anchor: "mid-west")
  draw.line(P(878, 368), P(852, 368), stroke: 1.2pt + black)
  draw.content(P(820, 435), text(size: 9pt)[琼脂糖包被孔], anchor: "center")
  draw.line(P(800, 422), P(840, 412), stroke: 1pt + black)
  // 96 孔板（蓝格）
  arrow(990, 555, 990, 585)
  draw.line(P(865, 640), P(1075, 600), P(1140, 690), P(930, 730), fill: rgb(225, 240, 248), stroke: rgb(140, 170, 190) + 1.5pt, close: true)
  for r in range(4) {
    for cc in range(8) {
      let px = 890 + cc * 24 + r * 6
      let py = 648 + r * 22 - cc * 4.2
      draw.circle(P(px, py), radius: 6 * u, fill: rgb(165, 200, 225), stroke: rgb(120, 160, 190) + 0.6pt)
    }
  }
  draw.content(P(1000, 770), text(size: 9.5pt)[人工或自动计数], anchor: "center")
  draw.content(P(1000, 798), text(size: 9.5pt)[集落], anchor: "center")
})
