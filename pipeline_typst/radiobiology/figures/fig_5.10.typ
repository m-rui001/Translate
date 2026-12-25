// =====================================================================
// 图 5.10 —— 放疗诱导的肿瘤抗原释放与抗肿瘤免疫循环
// 原图：pipeline_typst/radiobiology/figures/fig_5.10.png（1248×525 px）
// 五个方框依次为：细胞裂解释放 TAA → 树突细胞摄取并加工 →
// 活化细胞毒性 T 细胞 → T 效应细胞迁移并杀伤肿瘤 →
// 受损肿瘤细胞再次释放 TAA（免疫信号放大）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 525 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 文本方框（多行居中）
#let txtbox(x0, y0, x1, y1, lines) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1pt + black)
  let n = lines.len()
  let lh = 24
  let ystart = (y0 + y1) / 2 - (n - 1) * lh / 2
  for (i, l) in lines.enumerate() {
    draw.content(P((x0 + x1) / 2, ystart + i * lh), text(size: 10.5pt)[#l], anchor: "center")
  }
}
// 细线箭头
#let arrow(pts) = {
  let ps = ()
  for p in pts { ps.push(P(p.at(0), p.at(1))) }
  draw.line(..ps, stroke: 1.5pt + black)
  let n = pts.len()
  let p1 = pts.at(n - 2)
  let p2 = pts.at(n - 1)
  let ang = calc.atan2(p2.at(1) - p1.at(1), p2.at(0) - p1.at(0))
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(p2.at(0), p2.at(1)), P(p2.at(0) + 11 * calc.cos(a), p2.at(1) + 11 * calc.sin(a)), stroke: 1.5pt + black)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 525), fill: white, stroke: none)

  // ================= 上排三个方框 =================
  txtbox(10, 10, 360, 215, (
    [细胞裂解使受损 DNA 碎片和],
    [肿瘤相关抗原（TAA）释放至],
    [细胞质与细胞外间隙。],
  ))
  arrow(((368, 112), (448, 112)))

  txtbox(450, 10, 805, 215, (
    [树突状细胞（DC）摄取释放的],
    [碎片并对其进行加工。],
  ))
  arrow(((812, 112), (892, 112)))

  txtbox(895, 10, 1240, 220, (
    [这些抗原提呈细胞可激活],
    [细胞毒性 T 细胞，使其识别],
    [肿瘤抗原。初始 T 细胞],
    [分化为活化的效应 T 细胞，],
    [对肿瘤产生反应性。],
  ))

  // 回折箭头：右上框 → 左下方框
  arrow(((1065, 222), (1065, 255), (185, 255), (185, 268)))

  // ================= 下排两个方框 =================
  txtbox(10, 272, 360, 520, (
    [效应 T 细胞迁移至肿瘤，],
    [并杀伤肿瘤细胞。],
  ))
  arrow(((368, 395), (448, 395)))

  txtbox(450, 272, 805, 520, (
    [肿瘤细胞受损并释放 TAA，],
    [进一步放大免疫系统信号。],
  ))
})
