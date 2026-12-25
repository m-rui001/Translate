// =====================================================================
// 图 3.35 —— 间期细胞死亡与有丝分裂细胞死亡的转归
// 原图：pipeline_typst/radiobiology/figures/fig_3.35.png（1245×829 px）
// 上部：照射 → DNA 损伤反应（ATM/CHK2 磷酸化）；
// 左：间期死亡（G1 期死亡→凋亡/坏死/衰老，重返周期）；
// 右：有丝分裂灾难（Caspase 依赖/非依赖两条途径汇合）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1245
#set page(width: W * 1cm, height: 829 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(110, 65, 150)
#let c-dpurp = rgb(85, 40, 120)
#let c-pink = rgb(250, 230, 235)
#let c-grey = rgb(110, 110, 110)

// 细线直角箭头
#let larrow(pts, col: c-grey, w: 1.6pt) = {
  let ps = ()
  for p in pts { ps.push(P(p.at(0), p.at(1))) }
  draw.line(..ps, stroke: w + col)
  let n = pts.len()
  let p1 = pts.at(n - 2)
  let p2 = pts.at(n - 1)
  let ang = calc.atan2(p2.at(1) - p1.at(1), p2.at(0) - p1.at(0))
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(p2.at(0), p2.at(1)), P(p2.at(0) + 12 * calc.cos(a), p2.at(1) + 12 * calc.sin(a)), stroke: w + col)
  }
}
// 下划线标题
#let heading(x, y, txt, w: 240) = {
  draw.content(P(x, y), text(size: 12pt, fill: c-purp, weight: "bold")[#txt], anchor: "mid-west")
  draw.line(P(x, y + 14), P(x + w, y + 14), stroke: 1.5pt + c-purp)
}
// 项目符号
#let bullets(x, y0, lh, items, size: 9pt) = {
  for (i, t) in items.enumerate() {
    draw.circle(P(x, y0 + i * lh - 4), radius: 2.6 * u, fill: black, stroke: none)
    draw.content(P(x + 12, y0 + i * lh), text(size: size)[#t], anchor: "mid-west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1245, 829), fill: white, stroke: none)

  // ================= 顶部：细胞受照 → DNA 损伤反应 =================
  // 细胞团
  draw.circle(P(652, 65), radius: 26 * u, fill: rgb(232, 225, 238), stroke: rgb(190, 180, 205) + 0.8pt)
  draw.circle(P(630, 85), radius: 22 * u, fill: rgb(235, 228, 240), stroke: rgb(190, 180, 205) + 0.8pt)
  draw.circle(P(655, 95), radius: 20 * u, fill: rgb(238, 232, 242), stroke: rgb(190, 180, 205) + 0.8pt)
  draw.circle(P(652, 42), radius: 14 * u, fill: rgb(185, 165, 200), stroke: none)
  // 黄色闪电
  draw.line(P(640, 5), P(672, 18), P(654, 28), P(686, 55), fill: rgb(245, 200, 40), stroke: rgb(210, 160, 20) + 0.8pt, close: true)
  // 灰色光束（三角形）
  draw.line(P(620, 105), P(590, 195), P(700, 195), P(665, 105), fill: rgb(238, 238, 238), stroke: none, close: true, )
  // ATM / CHK2 磷酸化
  draw.circle(P(633, 172), radius: 12 * u, fill: rgb(200, 225, 220), stroke: rgb(120, 160, 150) + 0.8pt)
  draw.content(P(633, 172), text(size: 7pt)[ATM], anchor: "center")
  draw.circle(P(660, 152), radius: 8 * u, fill: rgb(245, 215, 120), stroke: rgb(200, 160, 50) + 0.8pt)
  draw.content(P(660, 152), text(size: 6pt)[P], anchor: "center")
  draw.circle(P(692, 152), radius: 14 * u, fill: rgb(200, 225, 240), stroke: rgb(110, 150, 180) + 0.8pt)
  draw.content(P(692, 152), text(size: 7pt)[CHK2], anchor: "center")
  draw.circle(P(668, 137), radius: 7 * u, fill: rgb(245, 215, 120), stroke: rgb(200, 160, 50) + 0.8pt)
  draw.content(P(668, 137), text(size: 6pt)[P], anchor: "center")
  // DNA 双螺旋（断点）
  for ph in (0deg, 180deg) {
    let pts = ()
    for i in range(41) {
      let t = i / 40
      pts.push(P(580 + t * 130, 195 + 8 * calc.sin(t * 6 * calc.pi * 1deg + ph)))
    }
    draw.line(..pts, stroke: 1.8pt + rgb(150, 60, 120))
  }
  draw.circle(P(628, 195), radius: 4 * u, fill: rgb(240, 160, 40), stroke: none)
  draw.circle(P(648, 190), radius: 3.5 * u, fill: rgb(240, 160, 40), stroke: none)

  // DNA DAMAGE RESPONSE 粉框
  draw.rect(P(490, 222), P(755, 262), fill: c-pink, stroke: none, radius: 4pt)
  draw.content(P(622, 242), text(size: 10pt, fill: c-dpurp, weight: "bold")[DNA 损伤反应], anchor: "center")
  // 向左、右的分支线
  larrow(((505, 242), (140, 242), (140, 285)))
  larrow(((740, 242), (1000, 242), (1000, 285)))

  // ================= 左侧：间期细胞死亡 =================
  heading(12, 300, [间期细胞死亡], w: 240)
  bullets(15, 340, 19, ([有丝分裂滑脱], [胞质分裂失败], [四倍体/多倍体]), size: 8.5pt)
  // 垂直干线
  draw.line(P(8, 400), P(8, 625), stroke: 1.4pt + c-grey)
  draw.line(P(8, 475), P(70, 475), stroke: 1.4pt + c-grey)
  draw.line(P(8, 525), P(70, 525), stroke: 1.4pt + c-grey)
  draw.line(P(8, 585), P(70, 585), stroke: 1.4pt + c-grey)
  // 死亡于 G1 期 → 凋亡
  draw.content(P(72, 475), text(size: 9pt)[G₁ 期死亡], anchor: "mid-west")
  larrow(((270, 475), (405, 475)))
  draw.content(P(415, 472), text(size: 11pt, fill: c-purp, weight: "bold")[细胞凋亡], anchor: "mid-west")
  // 凋亡小体团
  for (dx, dy, r) in ((0, 0, 16), (-18, -10, 10), (16, -12, 10), (-8, 16, 9), (14, 14, 8), (0, -22, 8)) {
    draw.circle(P(465 + dx, 510 + dy), radius: r * u, fill: rgb(220, 200, 230), stroke: none)
  }
  // 衰老表型 → 坏死
  draw.content(P(72, 525), text(size: 9pt)[G₁ 期衰老表型], anchor: "mid-west")
  larrow(((400, 525), (425, 525)))
  draw.content(P(435, 522), text(size: 11pt, fill: c-dpurp, weight: "bold")[坏死], anchor: "mid-west")
  for (dx, dy, r) in ((-10, -10, 12), (14, -6, 10), (0, 14, 10)) {
    draw.circle(P(470 + dx, 555 + dy), radius: r * u, fill: rgb(190, 165, 205), stroke: none)
  }
  // 重返周期 → Cell cycle
  draw.content(P(72, 585), text(size: 9pt)[重返细胞周期], anchor: "mid-west")
  larrow(((295, 585), (390, 585)))
  draw.circle(P(445, 610), radius: 34 * u, fill: rgb(240, 238, 246), stroke: rgb(160, 120, 190) + 3pt)
  draw.circle(P(445, 610), radius: 22 * u, fill: white, stroke: rgb(90, 140, 200) + 3pt)
  draw.content(P(445, 600), text(size: 9pt)[细胞], anchor: "center")
  draw.content(P(445, 616), text(size: 9pt)[周期], anchor: "center")
  // 虚线：Cell cycle → Mitotic Cell Death
  draw.line(P(470, 575), P(540, 395), P(900, 355), stroke: (paint: c-purp, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(900, 355), P(888, 348), stroke: 1.4pt + c-purp)
  draw.line(P(900, 355), P(886, 360), stroke: 1.4pt + c-purp)

  // ================= 右侧：有丝分裂细胞死亡 =================
  heading(910, 300, [有丝分裂细胞死亡], w: 185)
  // 分支：Caspase Independent / Dependent
  draw.line(P(1000, 315), P(1000, 380), stroke: 1.4pt + c-grey)
  draw.line(P(840, 380), P(1200, 380), stroke: 1.4pt + c-grey)
  larrow(((840, 380), (840, 440)))
  larrow(((1200, 380), (1200, 440)))
  draw.content(P(745, 455), text(size: 10pt)[非 Caspase 依赖], anchor: "mid-west")
  draw.content(P(1050, 455), text(size: 10pt)[Caspase 依赖], anchor: "mid-west")
  larrow(((835, 470), (835, 495)))
  larrow(((1185, 470), (1185, 495)))
  bullets(745, 525, 19, ([多倍体，], [染色体片段，], [微核形成]), size: 8.5pt)
  bullets(1045, 525, 19, ([细胞色素 c 释放，], [Caspase 激活]), size: 8.5pt)
  // 汇合括号与箭头
  draw.line(P(840, 575), P(840, 640), P(1120, 640), P(1120, 575), stroke: 1.4pt + c-grey)
  larrow(((995, 640), (995, 685)))
  // Mitotic Catastrophe
  draw.content(P(990, 715), text(size: 14pt, fill: c-dpurp, weight: "bold")[有丝分裂灾难], anchor: "center")
  // 下方细胞小图（浅紫圆 + 绿色纺锤丝 + 断片）
  draw.circle(P(995, 755), radius: 24 * u, fill: rgb(238, 238, 246), stroke: rgb(200, 195, 215) + 0.8pt)
  for a in (30deg, 90deg, 150deg) {
    draw.line(P(995 - 30 * calc.cos(a), 755 - 30 * calc.sin(a)), P(995 + 30 * calc.cos(a), 755 + 30 * calc.sin(a)),
      stroke: 1pt + rgb(120, 180, 120))
  }
})
