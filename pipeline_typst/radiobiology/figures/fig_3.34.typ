// =====================================================================
// 图 3.34 —— 影响细胞死亡反应的因素与主要死亡通路
// 原图：pipeline_typst/radiobiology/figures/fig_3.34.png（1248×713 px）
// 左侧三大类因素：辐射性质、细胞特性、细胞微环境；
// 中部大括号汇聚为 CELL FATE（细胞命运：修复存活 / 细胞死亡）；
// 右侧列出四种主要细胞死亡通路（有丝分裂死亡、凋亡、坏死、自噬）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 713 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(95, 50, 130)
#let c-mid = rgb(145, 85, 160)
#let c-lightp = rgb(243, 238, 246)
#let c-blue = rgb(160, 215, 235)
#let c-arrow = rgb(70, 70, 70)

// 紫色箭头形框（右侧标签）
#let arrowbox(x0, y0, x1, y1, txt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-purp, stroke: none, radius: 10pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 10pt, fill: white, weight: "bold")[#txt], anchor: "center")
}
// 紫色描边圆角标题框
#let titlebox(x0, y0, x1, y1, txt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.5pt + c-mid, radius: 14pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 11pt, weight: "bold")[#txt], anchor: "center")
}
// 项目符号列表
#let bullets(x, y0, lh, items) = {
  for (i, t) in items.enumerate() {
    draw.circle(P(x, y0 + i * lh - 4), radius: 2.8 * u, fill: black, stroke: none)
    draw.content(P(x + 14, y0 + i * lh), text(size: 8.5pt)[#t], anchor: "mid-west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 713), fill: white, stroke: none)

  // ---------- 左侧竖标题栏 ----------
  draw.rect(P(10, 10), P(42, 704), fill: white, stroke: 1.5pt + c-purp, radius: 6pt)
  draw.content(P(26, 357), rotate(-90deg, reflow: true, text(size: 12pt, fill: c-purp, weight: "bold")[影响细胞死亡反应的因素]), anchor: "center")

  // ---------- 1) Radiation properties ----------
  // 紫色闪电
  draw.line(P(122, 28), P(158, 48), P(138, 58), P(170, 90), fill: c-purp, stroke: none, close: true)
  titlebox(135, 38, 360, 72, [辐射性质])
  bullets(185, 104, 20, ([辐射品质], [辐射剂量与剂量率], [分割方案]))

  // ---------- 2) Cellular properties ----------
  // 细胞/细胞核与染色体小图
  draw.circle(P(140, 230), radius: 40 * u, fill: rgb(238, 238, 238), stroke: rgb(200, 200, 200) + 0.8pt)
  draw.circle(P(140, 230), radius: 22 * u, fill: rgb(215, 225, 240), stroke: rgb(180, 190, 210) + 0.8pt)
  draw.line(P(128, 212), P(152, 248), stroke: 4pt + c-purp, line-cap: "round")
  draw.line(P(152, 212), P(128, 248), stroke: 4pt + c-purp, line-cap: "round")
  draw.line(P(95, 255), P(190, 255), stroke: 1pt + rgb(180, 180, 180))
  draw.line(P(105, 275), P(180, 275), stroke: 1pt + rgb(180, 180, 180))
  titlebox(150, 210, 350, 248, [细胞特性])
  bullets(182, 270, 21, (
    [细胞类型], [（非造血/造血）], [增殖速率], [代谢], [细胞周期时相],
    [细胞 DNA 损伤识别], [DNA 修复能力], [染色质致密程度], [氧化应激], [抗氧化防御],
  ))

  // ---------- 3) Cellular microenvironment ----------
  // 细胞与周围基质纤维
  draw.circle(P(120, 570), radius: 40 * u, fill: rgb(230, 205, 228), stroke: rgb(190, 165, 190) + 0.8pt)
  draw.circle(P(120, 570), radius: 18 * u, fill: rgb(190, 160, 195), stroke: none)
  for (yy, col) in ((520, rgb(180, 205, 230)), (625, rgb(180, 205, 230))) {
    let pts = ()
    for i in range(21) {
      let t = i / 20
      pts.push(P(45 + t * 160, yy + 8 * calc.sin(t * 5 * calc.pi)))
    }
    draw.line(..pts, stroke: 1.5pt + col)
    for i in range(7) {
      let x = 60 + i * 22
      draw.line(P(x, yy), P(x - 5, yy - 9), stroke: 1pt + col)
    }
  }
  titlebox(160, 592, 450, 630, [细胞微环境])

  // ---------- 大括号 ----------
  draw.line(P(490, 15), P(520, 15), P(520, 330), P(550, 355), P(520, 380), P(520, 690), P(490, 690), stroke: 1.5pt + c-arrow)
  // CELL FATE 竖框
  draw.rect(P(563, 270), P(598, 450), fill: white, stroke: 1.5pt + c-arrow, radius: 6pt)
  draw.content(P(580, 360), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[细胞命运]), anchor: "center")
  // 从括号到 CELL FATE 的两条线
  draw.line(P(540, 360), P(563, 360), stroke: 1.5pt + c-arrow)

  // ---------- 分叉箭头：修复存活 / 细胞死亡 ----------
  draw.line(P(598, 340), P(640, 240), stroke: 1.5pt + c-arrow)
  draw.line(P(640, 240), P(630, 250), stroke: 1.5pt + c-arrow)
  draw.line(P(640, 240), P(638, 254), stroke: 1.5pt + c-arrow)
  draw.rect(P(640, 196), P(820, 236), fill: c-blue, stroke: none)
  draw.content(P(730, 216), text(size: 9.5pt)[损伤修复与\\细胞存活], anchor: "center")

  draw.line(P(598, 370), P(640, 415), stroke: 1.5pt + c-arrow)
  draw.line(P(640, 415), P(638, 401), stroke: 1.5pt + c-arrow)
  draw.line(P(640, 415), P(630, 405), stroke: 1.5pt + c-arrow)
  draw.rect(P(640, 396), P(805, 436), fill: c-blue, stroke: none)
  draw.content(P(722, 416), text(size: 9.5pt)[细胞死亡], anchor: "center")
  // 虚线连接至死亡通路
  draw.line(P(805, 416), P(855, 416), stroke: (paint: c-arrow, thickness: 1.2pt, dash: "dashed"))

  // ---------- 右侧：主要细胞死亡通路 ----------
  draw.rect(P(903, 95), P(1240, 600), fill: c-lightp, stroke: none)
  draw.rect(P(903, 110), P(963, 590), fill: white, stroke: 1.5pt + c-purp, radius: 6pt)
  draw.content(P(933, 350), rotate(-90deg, reflow: true, text(size: 11pt, fill: c-purp, weight: "bold")[主要细胞死亡通路]), anchor: "center")

  // 4 个死亡通路标签 + 右侧小图示
  arrowbox(900, 142, 1142, 172, [有丝分裂死亡])
  arrowbox(900, 250, 1142, 280, [细胞凋亡])
  arrowbox(900, 372, 1142, 402, [坏死])
  arrowbox(900, 495, 1142, 525, [自噬])

  // 小图示 1：有丝分裂细胞（浅紫圆 + 绿色星状纺锤体）
  draw.circle(P(1175, 145), radius: 36 * u, fill: rgb(238, 238, 245), stroke: rgb(200, 200, 215) + 0.8pt)
  for a in (20deg, 75deg, 130deg) {
    for s in (-1, 1) {
      draw.line(P(1175 + s * 12 * calc.cos(a), 145 + s * 12 * calc.sin(a)),
        P(1175 + s * 40 * calc.cos(a), 145 + s * 40 * calc.sin(a)), stroke: 1.2pt + rgb(120, 180, 120))
    }
  }
  // 小图示 2：凋亡细胞（黄色起泡）
  for (dx, dy, r) in ((0, 0, 30), (-28, -18, 12), (28, -16, 12), (-30, 18, 11), (30, 16, 13), (-8, 32, 10), (12, 32, 9)) {
    draw.circle(P(1175 + dx, 285 + dy), radius: r * u, fill: rgb(240, 215, 150), stroke: rgb(215, 185, 110) + 0.6pt)
  }
  draw.circle(P(1175, 280), radius: 15 * u, fill: rgb(210, 150, 90), stroke: none)
  // 小图示 3：坏死细胞（破裂紫色）
  draw.circle(P(1175, 405), radius: 34 * u, fill: rgb(185, 160, 205), stroke: rgb(150, 120, 175) + 0.8pt)
  for (dx, dy, r) in ((-30, -24, 9), (30, -20, 9), (-34, 12, 8), (34, 20, 10), (0, 36, 9), (-10, -34, 7)) {
    draw.circle(P(1175 + dx, 405 + dy), radius: r * u, fill: rgb(150, 120, 175), stroke: none)
  }
  // 小图示 4：自噬（红色双层膜 + 内含小点）
  draw.circle(P(1175, 545), radius: 40 * u, fill: rgb(248, 225, 225), stroke: rgb(215, 130, 110) + 2pt)
  draw.circle(P(1175, 545), radius: 30 * u, fill: rgb(252, 240, 238), stroke: rgb(215, 130, 110) + 1.2pt)
  for (dx, dy) in ((-10, -8), (8, -12), (14, 6), (-6, 12), (0, 0), (-18, 6), (16, -18)) {
    draw.circle(P(1175 + dx, 545 + dy), radius: 4.5 * u, fill: rgb(200, 90, 80), stroke: none)
  }
})
