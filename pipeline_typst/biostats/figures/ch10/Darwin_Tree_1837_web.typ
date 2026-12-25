// ============================================================
// 图 10（ch10）：达尔文 1837 年笔记本 “I think” 系统树页
// 原图 Darwin_Tree_1837_web.png（231×390）：深色书脊边框内的米色纸页，
// 上方手写 “I think” 与一棵分枝系统树（叶端标 A/B/C/D，根部圈 1），
// 下方六行手写说明，右侧竖排边注（Case must be that…）。
// 手稿照片，以矢量手绘线条 + 手写体文字作示意近似。
// ============================================================
#set page(width: 231pt, height: 390pt, margin: 0pt)
#set text(font: ("Bradley Hand ITC", "Segoe Script", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let ink = rgb(52, 42, 34)
#let script = ("Bradley Hand ITC", "Segoe Script")

// 平滑曲线（手稿线条略抖动）
#let curve(pts, paint, w) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, stroke: (paint: paint, thickness: w, cap: "round"))
}
// 短枝（直线段）
#let twig(a, b, w: 1.5pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
    stroke: (paint: ink, thickness: w, cap: "round"))
}

#context canvas(length: 1pt, {
  // ===== 纸页与深色外框 =====
  draw.rect(P(0, 0), P(231, 390), fill: rgb(42, 38, 32), stroke: none)
  draw.rect(P(10, 12), P(221, 382), fill: rgb(226, 214, 190), stroke: 1pt + rgb(60, 52, 42))
  // 纸页边缘阴影
  draw.rect(P(10, 12), P(221, 19), fill: rgb(200, 186, 160), stroke: none)
  draw.rect(P(10, 12), P(16, 382), fill: rgb(204, 190, 166), stroke: none)
  draw.rect(P(10, 376), P(221, 382), fill: rgb(196, 182, 156), stroke: none)
  // 纸面泛黄斑驳
  for b in ((60, 110, 40, 50), (170, 200, 38, 60), (100, 330, 55, 40), (190, 320, 24, 40),
    (40, 250, 24, 40), (150, 40, 40, 22), (70, 300, 30, 26)) {
    let pts = ()
    for i in range(18) {
      let t = i / 18 * 2 * calc.pi
      pts += (P(b.at(0) + b.at(2) * calc.cos(t), b.at(1) + b.at(3) * calc.sin(t)),)
    }
    draw.line(..pts, close: true,
      fill: color.mix((rgb(208, 192, 164), 35%), (rgb(226, 214, 190), 65%)), stroke: none)
  }
  // 背面旧字迹（淡色虚线痕）
  for i in range(16) {
    let y = 42 + i * 21
    draw.line(P(22, y), P(208, y + 3 * calc.sin(i * 1.7)),
      stroke: (paint: rgb(196, 182, 158), thickness: 0.8pt, dash: (2pt, 3pt)))
  }

  // ===== 左上 “I think” =====
  draw.content(P(30, 52), anchor: "west", text(size: 14pt, fill: ink, font: script)[I think])

  // ===== 右侧竖排边注 =====
  // 页码 36（右上角竖排）
  draw.content(P(210, 20), anchor: "west",
    text(size: 7pt, fill: ink, font: script, rotate(90deg, reflow: true, "36")))
  // 主边注三列（顺时针旋转 90°，自上而下）
  draw.content(P(192, 46), anchor: "west",
    text(size: 6.6pt, fill: ink, font: script, rotate(90deg, reflow: true, "Case must be that one")))
  draw.content(P(203, 40), anchor: "west",
    text(size: 6.6pt, fill: ink, font: script, rotate(90deg, reflow: true, "generation then should be as")))
  draw.content(P(214, 38), anchor: "west",
    text(size: 6.6pt, fill: ink, font: script, rotate(90deg, reflow: true, "many living as now. To do this &")))
  // 边注下半小字（斜向短行 + 引线圈）
  for d in (
    (150, 62, "to have many species in same"),
    (160, 74, "genus (as is) requires"),
    (172, 86, "extinction."),
    (182, 104, "Thus genera would"),
    (190, 118, "be formed."),
  ) {
    draw.content(P(d.at(0), d.at(1)), anchor: "west",
      text(size: 6.2pt, fill: ink, font: script, rotate(74deg, reflow: true, d.at(2))))
  }
  // 边注引线圈（淡墨弧线）
  curve(((150, 82), (154, 54), (168, 48), (176, 70), (170, 118), (158, 156), (164, 170), (180, 176)),
    rgb(100, 88, 74), 1.1pt)

  // ===== 系统树（按原图量取坐标，x≈88 为主干） =====
  let lw = 2.0pt
  // 根部圈 1
  draw.circle(P(84, 191), radius: 9.5, fill: none, stroke: lw + ink)
  draw.content(P(84, 192), anchor: "center", text(size: 9pt, fill: ink, font: script)[1])
  // 主干：圈顶 → 向上至顶端分叉
  curve(((88, 183), (89, 168), (88, 152), (88, 132), (88, 114), (88, 98), (88, 84)), ink, lw)

  // --- 右下大枝 → A ---
  curve(((88, 168), (108, 166), (128, 170), (142, 180), (152, 188), (162, 190), (176, 186), (184, 189)), ink, 1.8pt)
  curve(((128, 170), (138, 164), (150, 160), (160, 162)), ink, 1.5pt)
  twig((152, 160), (154, 154), w: 1.4pt)
  twig((150, 188), (146, 197), w: 1.5pt)
  twig((158, 190), (154, 198), w: 1.5pt)
  twig((170, 188), (166, 196), w: 1.4pt)
  curve(((108, 166), (116, 156), (122, 148)), ink, 1.5pt)
  twig((122, 148), (126, 142), w: 1.4pt)
  draw.content(P(184, 182), anchor: "west", text(size: 14pt, fill: ink, font: script)[A])

  // --- 中部右侧枝 → C ---
  curve(((88, 124), (102, 122), (112, 118), (118, 110), (120, 100)), ink, 1.7pt)
  twig((106, 120), (104, 128), w: 1.4pt)
  twig((116, 114), (122, 118), w: 1.4pt)
  curve(((88, 110), (100, 106), (108, 100), (114, 92), (116, 88)), ink, 1.6pt)
  twig((102, 104), (100, 112), w: 1.4pt)
  twig((112, 94), (118, 94), w: 1.4pt)
  curve(((88, 98), (96, 96), (102, 92)), ink, 1.5pt)
  twig((96, 96), (94, 104), w: 1.4pt)
  draw.content(P(120, 94), anchor: "west", text(size: 14pt, fill: ink, font: script)[C])

  // --- 顶部枝 → B ---
  curve(((88, 86), (82, 80), (76, 78)), ink, 1.6pt)
  twig((76, 78), (72, 72), w: 1.4pt)
  twig((76, 78), (80, 70), w: 1.4pt)
  curve(((88, 84), (90, 78), (94, 74)), ink, 1.6pt)
  twig((94, 74), (90, 68), w: 1.3pt)
  twig((94, 74), (100, 70), w: 1.3pt)
  curve(((88, 94), (94, 90), (100, 88)), ink, 1.5pt)
  twig((100, 88), (102, 94), w: 1.3pt)
  draw.content(P(104, 72), anchor: "west", text(size: 14pt, fill: ink, font: script)[B])

  // --- 左侧大枝 → D ---
  curve(((88, 120), (76, 118), (64, 112), (52, 106)), ink, 1.8pt)
  twig((76, 118), (72, 126), w: 1.4pt)
  curve(((64, 112), (58, 110), (50, 110)), ink, 1.5pt)
  twig((58, 110), (54, 104), w: 1.3pt)
  twig((50, 110), (42, 112), w: 1.4pt)
  curve(((64, 112), (56, 118), (46, 124), (38, 128)), ink, 1.5pt)
  twig((46, 124), (42, 132), w: 1.4pt)
  // D 枝上的横向短叉
  twig((74, 108), (78, 102), w: 1.4pt)
  curve(((64, 124), (56, 132), (48, 136)), ink, 1.5pt)
  twig((56, 132), (52, 140), w: 1.4pt)
  draw.content(P(34, 96), anchor: "west", text(size: 14pt, fill: ink, font: script)[D])

  // 树上散布的短横（已灭绝侧枝）
  for s in (
    ((70, 100), (75, 96)), ((44, 140), (40, 146)), ((80, 136), (84, 132)),
    ((96, 140), (102, 136)), ((112, 152), (118, 148)), ((136, 176), (142, 172)),
    ((164, 186), (166, 178)), ((100, 70), (106, 68)),
  ) {
    twig(s.at(0), s.at(1), w: 1.5pt)
  }
  // 圈 1 右侧的两个小记号
  twig((100, 186), (110, 184), w: 1.5pt)
  twig((104, 192), (112, 190), w: 1.4pt)

  // ===== 下方手写说明（6 行） =====
  let lines = (
    (226, 24, "Thus between A & B. immense"),
    (252, 26, "gap of relation. C & B. the"),
    (276, 28, "finest gradation, B & D"),
    (300, 30, "rather greater distinction."),
    (324, 32, "Thus genera would be"),
    (348, 34, "formed. — bearing relation"),
  )
  for l in lines {
    draw.content(P(l.at(1), l.at(0)), anchor: "west",
      text(size: 9.2pt, fill: ink, font: script)[#l.at(2)])
  }
  // 最后一行下方的小横线
  draw.line(P(36, 360), P(120, 362), stroke: 1.1pt + ink)
})
