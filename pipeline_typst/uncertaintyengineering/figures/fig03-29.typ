// =====================================================================
// 图 3.29 —— 主动空气弹簧执行器发展时间线与专利原型
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-29.png（989×836 px）
// 画面：时间轴 2007–2020：2007 第 1 个概念；2008 主动空气弹簧可调承载面积专利；
// 2010 第 1 个原型液压驱动凸轮机构；2015 液压膜片执行器专利；
// 2016 主动空气弹簧配 2 个液压膜片执行器；2018 分解式空气弹簧设计专利；
// 2020 第 2 个原型用于 MAFDS。上方为双波纹气囊与液压执行器原理图，
// 下方为三幅专利/原型结构简图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 989
#set page(width: 14cm + 0.50 * 1cm, height: 836 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#d0d0d0")

// 双波纹气囊示意
#let bellow(cx, cy, w, h) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#f5f5f5"), stroke: 1.0pt + ink)
  for i in range(1, 5) {
    let y = cy - h / 2 + i * h / 5
    draw.line(P(cx - w / 2, y), P(cx + w / 2, y), stroke: 0.7pt + ink)
  }
}

// 小液压缸示意
#let mini-cyl(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), stroke: 1.0pt + ink)
  draw.rect(P(x + 12, y + h / 2 - 8), P(x + w + 18, y + h / 2 + 8), fill: g1, stroke: 0.8pt + ink)
}

#canvas({
  draw.rect(P(0, 0), P(989, 836), fill: white, stroke: none)

  // ============ 顶部：第 2 个原型原理图 ============
  draw.content(P(250, 35), text(size: 9pt)[第 2 个原型], anchor: "center")
  bellow(190, 110, 90, 110)
  bellow(300, 110, 90, 110)
  draw.line(P(190, 165), P(300, 165), stroke: 1.2pt + ink)
  mini-cyl(120, 70, 45, 30)
  draw.content(P(140, 55), text(size: 7.5pt)[$F + tilde(F)$], anchor: "center")
  draw.content(P(140, 120), text(size: 7.5pt)[$A + tilde(A)$], anchor: "center")
  draw.content(P(350, 80), text(size: 7.5pt)[$A_1(t)$], anchor: "center")
  draw.content(P(350, 110), text(size: 7.5pt)[$A_2 = op("const")$], anchor: "center")
  // 尺寸线 1000 mm
  draw.line(P(80, 200), P(380, 200), stroke: 0.8pt + ink)
  draw.line(P(80, 195), P(80, 205), stroke: 0.8pt + ink)
  draw.line(P(380, 195), P(380, 205), stroke: 0.8pt + ink)
  draw.content(P(230, 218), text(size: 7.5pt)[1000 mm], anchor: "center")
  // 双波纹气囊标注
  draw.content(P(250, 245), text(size: 8.5pt)[双波纹气囊], anchor: "center")

  // 右上：第 1 个原型（凸轮/液压驱动）
  mini-cyl(560, 70, 80, 50)
  draw.rect(P(680, 55), P(760, 135), fill: rgb("#f5f5f5"), stroke: 1.0pt + ink)
  draw.line(P(660, 90), P(680, 90), stroke: 1.2pt + ink)
  draw.content(P(670, 40), text(size: 8.5pt)[第 1 个原型], anchor: "center")
  draw.content(P(620, 140), text(size: 7.5pt)[液压驱动凸轮机构], anchor: "center")

  // 右侧照片框示意
  draw.rect(P(820, 50), P(950, 200), fill: rgb("#e8e8e8"), stroke: 0.8pt + ink)
  draw.line(P(850, 170), P(850, 90), stroke: 1.5pt + ink)
  draw.line(P(850, 90), P(920, 90), stroke: 1.2pt + ink)
  draw.content(P(885, 225), text(size: 7.5pt)[MAFDS 试验台], anchor: "center")

  // ============ 时间轴 ============
  draw.line(P(40, 430), P(950, 430), stroke: 1.2pt + ink)
  let events = (
    (90, "2007", "第 1 个概念", "", ""),
    (230, "2008", "主动空气弹簧", "可调承载面积", "专利"),
    (390, "2010", "第 1 个原型", "液压驱动", "凸轮机构"),
    (560, "2015", "液压膜片执行器", "专利", ""),
    (700, "2016", "主动空气弹簧，配 2 个", "液压膜片执行器", ""),
    (830, "2018", "分解式空气弹簧", "设计专利", ""),
    (940, "2020", "第 2 个原型", "用于 MAFDS", ""),
  )
  for (x, yr, l1, l2, l3) in events {
    draw.circle(P(x, 430), radius: 5 * u, fill: ink, stroke: none)
    draw.line(P(x, 430), P(x, 400), stroke: 0.8pt + ink)
    draw.content(P(x, 370), text(size: 8.5pt)[#yr], anchor: "center")
    draw.content(P(x, 465), text(size: 7.5pt)[#l1], anchor: "center")
    if l2 != "" {
      draw.content(P(x, 488), text(size: 7.5pt)[#l2], anchor: "center")
    }
    if l3 != "" {
      draw.content(P(x, 511), text(size: 7.5pt)[#l3], anchor: "center")
    }
  }

  // ============ 下方三幅结构简图 ============
  // 图 1：可调承载面积
  draw.rect(P(80, 570), P(250, 660), fill: rgb("#f5f5f5"), stroke: 1.0pt + ink)
  draw.line(P(100, 620), P(230, 620), stroke: 1.2pt + ink)
  draw.rect(P(150, 585), P(180, 650), fill: g1, stroke: 0.8pt + ink)
  draw.content(P(165, 690), text(size: 7.5pt)[可调承载面积], anchor: "center")

  // 图 2：液压膜片执行器
  draw.rect(P(360, 570), P(530, 660), fill: rgb("#f5f5f5"), stroke: 1.0pt + ink)
  for i in range(3) {
    draw.arc(P(445, 615), start: 180deg, stop: 0deg, radius: 35 * u, stroke: 1.0pt + ink)
  }
  draw.line(P(380, 615), P(510, 615), stroke: 1.0pt + ink)
  draw.content(P(445, 690), text(size: 7.5pt)[液压膜片执行器], anchor: "center")

  // 图 3：分解式空气弹簧
  draw.rect(P(640, 570), P(810, 660), fill: rgb("#f5f5f5"), stroke: 1.0pt + ink)
  bellow(725, 615, 100, 70)
  draw.line(P(675, 615), P(775, 615), stroke: 1.0pt + ink)
  draw.content(P(725, 690), text(size: 7.5pt)[分解式空气弹簧], anchor: "center")

  // 底部标注
  draw.content(P(480, 760), text(size: 9pt)[主动空气弹簧执行器的演进与 MAFDS 原型], anchor: "center")
})
