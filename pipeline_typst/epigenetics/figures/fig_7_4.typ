// 图 7.4：iPSC 重编程过程中细胞/转录变化与表观遗传变化的时序
#set page(width: 13cm, height: (13 * 1032 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 1032
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d82020")

// 渐隐横条（两端透明，中间着色）
#let bar(x1, x2, y, col, h: 24) = {
  draw.rect(P(x1, y - h / 2), P(x2, y + h / 2), radius: 5 * u,
    fill: gradient.linear(
      (col.transparentize(100%), 0%), (col, 28%), (col, 72%), (col.transparentize(100%), 100%), angle: 0deg),
    stroke: none)
}

// 红色弯箭头
#let rarrow(p0, p3, p1, p2) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2),
    stroke: (paint: red, thickness: 2.4pt), mark: (end: "stealth", scale: 1.1, fill: red))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧竖排大标签
  draw.content(P(200, 230), text(size: 8.8pt, rotate(-90deg, reflow: true)[细胞与转录变化]), anchor: "center")
  draw.content(P(200, 870), text(size: 8.8pt, rotate(-90deg, reflow: true)[表观遗传变化]), anchor: "center")

  // ================= 上部：细胞与转录变化 =================
  let up = (
    (265, 570, 38, rgb("#c06030"), "体细胞程序", 310, "west"),
    (370, 615, 72, rgb("#e0b0a0"), "MET", 455, "center"),
    (410, 668, 112, rgb("#f0d0c8"), "细胞凋亡", 480, "center"),
    (415, 945, 152, rgb("#e0c8a0"), "细胞周期、增殖", 540, "center"),
    (370, 945, 205, rgb("#e0d860"), "代谢转换", 545, "center"),
    (505, 935, 242, rgb("#f0e890"), "分化基因", 585, "center"),
    (610, 1210, 305, rgb("#b8d8e8"), "获得永生化", 725, "center"),
    (605, 1210, 347, rgb("#5ab8d0"), "多能性相关基因", 735, "center"),
    (485, 1210, 400, rgb("#b0d0e0"), "不依赖转基因", 850, "center"),
  )
  for (x1, x2, y, col, s, tx, anc) in up {
    bar(x1, x2, y, col)
    draw.content(P(tx, y), text(size: 7.5pt, s), anchor: anc)
  }

  // 中间：成纤维细胞 → 时序 → iPSC
  // 成纤维细胞（黄色梭形）
  draw.merge-path(fill: rgb("#e8c050"), stroke: 1.8pt + ink, close: true, {
    draw.bezier(P(112, 600), P(262, 486), P(180, 500), P(218, 472))
    draw.bezier(P(262, 486), P(122, 632), P(252, 540), P(160, 610))
    draw.bezier(P(122, 632), P(112, 600), P(100, 612), P(118, 600))
  })
  draw.bezier(P(175, 552), P(235, 520), P(190, 522), P(220, 530), stroke: 2pt + red)
  draw.content(P(175, 448), text(size: 7.5pt, "成纤维细胞"), anchor: "center")
  draw.content(P(300, 425), text(size: 7.8pt, weight: "bold", fill: red, "+OKSM"), anchor: "center")
  rarrow((265, 450), (378, 522), (330, 445), (360, 500))

  draw.content(P(390, 552), text(size: 7.8pt, "早期"), anchor: "center")
  draw.line(P(505, 512), P(505, 590), stroke: 2.4pt + ink)
  draw.content(P(680, 552), text(size: 7.8pt, "中期"), anchor: "center")
  draw.line(P(842, 512), P(842, 590), stroke: 2.4pt + ink)
  draw.content(P(975, 552), text(size: 7.8pt, "晚期"), anchor: "center")
  rarrow((975, 585), (1090, 662), (1030, 585), (1060, 625))
  draw.content(P(1055, 685), text(size: 7.8pt, weight: "bold", fill: red, "−OKSM"), anchor: "center")

  // iPSC 细胞（绿色球 + 细胞核）
  draw.circle(P(1280, 540), radius: 72 * u, fill: rgb("#c8d8a0"), stroke: 2pt + rgb("#7a8a5a"))
  draw.circle(P(1280, 540), radius: 52 * u, fill: gradient.linear(rgb("#c8e080"), rgb("#4a8a20"), angle: 45deg), stroke: 1.6pt + rgb("#3a6a18"))
  draw.content(P(1295, 440), text(size: 8.8pt, weight: "bold", "iPSC"), anchor: "center")

  // ================= 下部：表观遗传变化 =================
  let low = (
    (270, 545, 740, rgb("#a8d8a0"), "H3K4me2", 340, "west"),
    (340, 1220, 795, rgb("#e89850"), "H3K4me3 与 H3K27me3（二价）", 565, "center"),
    (270, 610, 840, rgb("#8ad0d8"), "H3K79me2/me3", 390, "center"),
    (270, 1130, 880, rgb("#e86840"), "H3K9me3", 680, "center"),
    (315, 975, 930, rgb("#d8d0d8"), "5mC 向 5hmC 转化", 620, "center"),
    (505, 1210, 985, rgb("#c8d8b8"), "DNA 去甲基化或甲基化", 865, "center"),
  )
  for (x1, x2, y, col, s, tx, anc) in low {
    bar(x1, x2, y, col, h: 28)
    draw.content(P(tx, y), text(size: 7.5pt, s), anchor: anc)
  }

  // 右侧候选调控因子列表
  draw.line(P(1240, 722), P(1240, 1008), stroke: 2.4pt + ink)
  draw.line(P(1240, 722), P(1257, 722), stroke: 2.4pt + ink)
  draw.line(P(1240, 1008), P(1257, 1008), stroke: 2.4pt + ink)
  draw.content(P(1350, 682), text(size: 7.1pt, "候选调控因子"), anchor: "center")
  let regs = (
    (752, "Wdr5、MLL"), (784, "PRC2、Utx"), (816, "Wdr5、MLL"), (845, "Dot1L"),
    (892, "Suv39h1、Jmjd2a"), (940, "Tet1、Tet2"), (990, "Dnmts、Tet1、Tet2"),
  )
  for (y, s) in regs {
    draw.content(P(1256, y), text(size: 5.7pt, s), anchor: "west")
  }
})
