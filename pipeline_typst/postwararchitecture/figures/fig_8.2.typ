// ============================================================
// 图 8.2 CIAM 暑期学校学生设计（1949，杂志页面拼版）
// 原图：postwararchitecture/figures/fig_8.2.png（819×710）
// 说明：重绘杂志页面版式：中文标题与说明、两段英文图注、
//       国家剧院的草图与平面图、汉普斯特德住宅区模型照片（灰阶示意）、剖面与平面图。
//       平面图与模型为示意近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let H = W * 710 / 819
#let u = W / 819
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC", "Noto Sans SC"), lang: "en")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  // 满幅白纸底板
  draw.rect(P(0, 0), P(819, 710), fill: rgb("#f5f4f1"), stroke: none)
  let ink = luma(28)
  let gray = rgb("#c9c8c4")

  // ---------- 顶部标题与中文说明 ----------
  draw.content(P(24, 16), anchor: "north-west", text(size: 9.0pt, weight: "bold", fill: ink, font: ("Noto Sans SC", "Noto Serif SC"))[CIAM 暑期学校学生设计，1949])
  draw.content(P(24, 33), anchor: "north-west", text(size: 5.0pt, fill: luma(40), font: ("Noto Serif SC", "Times New Roman"))[CIAM 暑期学校由 MARS 集团主办，1949 年 8 月 8 日至 9 月 3 日在伦敦摄政公园举行；共有 35 名学生。])

  // ---------- 1. 国家剧院：英文图注（右上） ----------
  draw.content(P(575, 20), anchor: "north-west", text(size: 5.4pt, style: "italic", fill: ink, font: ("Times New Roman", "Noto Sans SC"))[1. 摄政公园旁公园广场剧院])
  let p1 = "这座位于摄政公园旁公园广场的剧院设计，由澳大利亚的 A. G. Hamilton 与阿根廷的 Ricardo Sievers 两名学生合作完成。右为立面图；下方及右侧为首层与二层平面图。左下为这座非传统观众厅的两幅草图：下为现代及伊丽莎白时代戏剧舞台，上为自然主义或“镜框式”演出的舞台布景。"
  draw.content(P(565, 36), anchor: "north-west", block(width: 238 * u * 1cm, {
    set par(justify: true, leading: 0.45em, first-line-indent: 0pt)
    text(size: 5.3pt, style: "italic", fill: ink)[#p1]
  }))

  // ---------- 国家剧院：左侧两张观众厅草图 ----------
  let sketchbox(x, y, w, h) = draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#e9e7e2"), stroke: 0.6pt + luma(120))
  // 上：镜框式舞台
  sketchbox(24, 100, 142, 104)
  draw.rect(P(40, 118), P(146, 158), fill: rgb("#f4f2ee"), stroke: 0.7pt + ink)
  draw.line(P(52, 128), P(104, 128), P(112, 150), P(60, 150), close: true, fill: rgb("#d8d4cc"), stroke: 0.6pt + ink)
  draw.line(P(50, 166), P(70, 184), P(100, 188), P(128, 178), stroke: 0.7pt + ink)
  for k in range(6) {
    draw.circle(P(54 + k * 16, 180), radius: 5 * u, stroke: 0.5pt + ink, fill: none)
  }
  draw.content(P(88, 196), anchor: "center", text(size: 4.0pt, fill: luma(60))[现代舞台])
  // 下：伊丽莎白式舞台
  sketchbox(24, 212, 142, 104)
  draw.line(P(34, 236), P(150, 230), stroke: 1.0pt + ink)
  draw.rect(P(52, 240), P(118, 286), fill: rgb("#f4f2ee"), stroke: 0.6pt + ink)
  draw.line(P(58, 256), P(112, 256), stroke: 0.6pt + ink)
  draw.line(P(58, 268), P(100, 268), stroke: 0.6pt + ink)
  for k in range(5) {
    draw.circle(P(54 + k * 14, 292), radius: 3.4 * u, stroke: 0.5pt + ink, fill: none)
  }
  draw.content(P(88, 306), anchor: "center", text(size: 4.0pt, fill: luma(60))[伊丽莎白时代舞台])

  // 左中：剖面/平面草图
  sketchbox(176, 100, 176, 164)
  // 弧形观众厅平面
  draw.circle(P(258, 170), radius: 42 * u, stroke: 0.8pt + ink, fill: none)
  draw.circle(P(258, 170), radius: 30 * u, stroke: 0.6pt + ink, fill: none)
  for k in range(18) {
    let a = k * 20deg
    draw.line(P(258 + 30 * calc.cos(a), 170 + 30 * calc.sin(a)), P(258 + 42 * calc.cos(a), 170 + 42 * calc.sin(a)), stroke: 0.4pt + ink)
  }
  draw.rect(P(294, 148), P(340, 204), fill: rgb("#e2e0da"), stroke: 0.7pt + ink)
  draw.line(P(200, 178), P(216, 160), P(230, 190), stroke: 0.5pt + ink)
  // 下部草图
  draw.line(P(190, 218), P(260, 222), P(330, 226), stroke: 0.6pt + ink)
  for k in range(3) {
    draw.rect(P(200 + k * 42, 232), P(228 + k * 42, 254), stroke: 0.5pt + ink, fill: none)
  }

  // 中上：圆形观众厅方案平面
  sketchbox(358, 100, 198, 164)
  draw.circle(P(468, 168), radius: 55 * u, stroke: 0.8pt + ink, fill: rgb("#f0eee8"))
  draw.circle(P(468, 168), radius: 40 * u, stroke: 0.6pt + ink, fill: none)
  draw.circle(P(468, 168), radius: 22 * u, stroke: 0.6pt + ink, fill: none)
  draw.line(P(468 - 55, 168), P(468 + 55, 168), stroke: 0.5pt + ink)
  draw.line(P(468, 168 - 55), P(468, 168 + 55), stroke: 0.5pt + ink)
  for k in range(12) {
    let a = k * 15deg
    draw.line(P(468 + 22 * calc.cos(a), 168 + 22 * calc.sin(a)), P(468 + 55 * calc.cos(a), 168 + 55 * calc.sin(a)), stroke: 0.35pt + ink)
  }
  draw.rect(P(366, 146), P(392, 198), fill: rgb("#e2e0da"), stroke: 0.6pt + ink)
  draw.rect(P(506, 206), P(544, 250), fill: rgb("#e2e0da"), stroke: 0.6pt + ink)

  // 右中：二层平面
  sketchbox(566, 100, 230, 164)
  draw.circle(P(690, 160), radius: 56 * u, stroke: 0.8pt + ink, fill: rgb("#f0eee8"))
  draw.circle(P(690, 160), radius: 42 * u, stroke: 0.6pt + ink, fill: none)
  draw.line(P(690, 160), P(690, 104), stroke: 0.5pt + ink)
  draw.line(P(634, 160), P(746, 160), stroke: 0.5pt + ink)
  draw.rect(P(592, 150), P(616, 204), stroke: 0.6pt + ink, fill: rgb("#e2e0da"))
  draw.rect(P(612, 216), P(658, 254), stroke: 0.6pt + ink, fill: rgb("#e2e0da"))
  draw.rect(P(742, 206), P(788, 254), stroke: 0.6pt + ink, fill: rgb("#e2e0da"))
  draw.line(P(600, 140), P(780, 140), P(780, 246), stroke: 0.45pt + luma(110))

  // ---------- 2. 汉普斯特德议会山住宅区 ----------
  draw.content(P(24, 470), anchor: "north-west", text(size: 8.0pt, weight: "bold", fill: ink, font: ("Noto Sans SC", "Noto Serif SC"))[2. 汉普斯特德池塘东侧住宅区])

  // 左：住宅区模型照片（灰阶示意：坡地上排列的板楼）
  draw.rect(P(20, 488), P(340, 664), fill: rgb("#33322f"), stroke: none)
  // 坡地与道路
  draw.line(P(20, 600), P(120, 560), P(240, 520), P(340, 500), P(340, 664), P(20, 664), close: true, fill: rgb("#55534d"), stroke: none)
  draw.line(P(30, 640), P(160, 600), P(300, 564), stroke: 3.0pt + rgb("#8a887e"))
  // 板楼群（白色体块 + 暗面）
  let blocks = (
    (44, 560, 18, 44), (78, 548, 18, 46), (114, 532, 18, 48), (150, 520, 18, 48), (186, 508, 18, 48),
    (222, 496, 18, 46), (258, 486, 18, 44), (88, 600, 18, 42), (124, 586, 18, 44), (160, 574, 18, 44),
    (196, 560, 18, 44), (232, 548, 18, 44), (268, 538, 18, 42), (140, 632, 18, 38), (176, 620, 18, 40),
    (212, 608, 18, 40), (248, 596, 18, 40),
  )
  for b in blocks {
    draw.rect(P(b.at(0), b.at(1)), P(b.at(0) + b.at(2), b.at(1) + b.at(3)), fill: rgb("#d8d6ce"), stroke: 0.5pt + rgb("#4a4844"))
    draw.line(P(b.at(0) + b.at(2), b.at(1)), P(b.at(0) + b.at(2), b.at(1) + b.at(3)), stroke: 3.0pt + rgb("#8a8880"))
    for k in range(4) {
      draw.line(P(b.at(0) + 2, b.at(1) + 6 + k * 9), P(b.at(0) + b.at(2) - 2, b.at(1) + 6 + k * 9), stroke: 0.4pt + rgb("#6a6862"))
    }
  }
  // 模型上的树（深色圆斑）
  for q in ((60, 610), (100, 630), (150, 600), (200, 580), (250, 570), (290, 550)) {
    draw.circle(P(q.at(0), q.at(1)), radius: 9 * u, fill: rgb("#262623"), stroke: none)
  }

  // 中：Oskar Hansen 设计说明（英文斜体）
  let p2 = "这是 CIAM 暑期学校波兰学生 Oskar Hansen 的设计，在汉普斯特德池塘以东的一处三角形场地上提供可容纳 3,000 人的公寓楼群。对页为从东南方向所见的住宅区；下方为其中一栋板楼的剖面，右侧为两张典型楼层平面图。"
  draw.content(P(352, 494), anchor: "north-west", block(width: 174 * u * 1cm, {
    set par(justify: true, leading: 0.45em, first-line-indent: 0pt)
    text(size: 5.3pt, style: "italic", fill: ink)[#p2]
  }))

  // 中：板楼剖面
  draw.rect(P(538, 506), P(612, 660), fill: rgb("#eeece6"), stroke: 0.8pt + ink)
  for k in range(8) {
    let y = 518 + k * 16
    draw.line(P(538, y), P(612, y), stroke: 1.4pt + ink)
    draw.line(P(546, y - 8), P(546, y), stroke: 0.6pt + ink)
    draw.line(P(566, y - 8), P(566, y), stroke: 0.6pt + ink)
    draw.line(P(588, y - 8), P(588, y), stroke: 0.6pt + ink)
  }
  draw.line(P(556, 520), P(556, 650), stroke: 2.6pt + ink)
  draw.line(P(538, 650), P(612, 650), stroke: 1.0pt + ink)

  // 右：两张典型平面图
  let plan(x, y, w, h) = {
    draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#eeece6"), stroke: 0.8pt + ink)
    // 走廊与户室分隔
    draw.line(P(x + w * 0.42, y + 4), P(x + w * 0.42, y + h - 4), stroke: 4.0pt + luma(120))
    for k in range(6) {
      let yy = y + 8 + k * (h - 16) / 6
      draw.line(P(x + 5, yy), P(x + w * 0.42 - 5, yy), stroke: 0.5pt + ink)
      draw.line(P(x + w * 0.42 + 5, yy), P(x + w - 5, yy), stroke: 0.5pt + ink)
    }
    for k in range(10) {
      let xx = x + 6 + k * (w - 12) / 10
      draw.line(P(xx, y + 5), P(xx, y + h * 0.45), stroke: 0.4pt + ink)
      draw.line(P(xx, y + h * 0.55), P(xx, y + h - 5), stroke: 0.4pt + ink)
    }
    // 阳台小方块
    for k in range(5) {
      draw.rect(P(x + w - 16, y + 12 + k * 22), P(x + w - 2, y + 26 + k * 22), stroke: 0.5pt + ink, fill: rgb("#dcdad4"))
    }
  }
  plan(625, 500, 86, 148)
  plan(714, 500, 86, 148)
})
