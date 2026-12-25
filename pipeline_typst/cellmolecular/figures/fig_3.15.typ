// =====================================================================
// 图 3.15 —— NCBI Structure 数据库检索结果页截图（insulin）
// 原图：figures/fig_3.15.png（896×553）
// 纯矢量重绘：顶部导航、检索框、结果条目（含缩略图与链接）、右侧筛选栏。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 896
#let H = 553
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.8pt, lang: "zh", region: "cn")

#let linkc = rgb("#1a3a9a")
#let barblue = rgb("#2f5597")
#let pink = rgb("#d81a9a")
#let bluec = rgb("#2a4ad0")
#let brown = rgb("#704a2a")

// 缩略图：黑底 + 蛋白彩带曲线
#let thumb(x0, y0, x1, y1, kind) = {
  rect(x0, y0, x1, y1, fill: rgb("#050505"), stroke: st(rgb("#606060"), 0.5pt))
  let mx = (x0 + x1) / 2
  let my = (y0 + y1) / 2
  let w = x1 - x0
  let h = y1 - y0
  if kind == 0 {
    curve(((x0 + w * 0.15, y0 + h * 0.35), (mx - 5, my - 8), (mx + 5, my + 4), (x1 - w * 0.2, my + h * 0.2)),
          stroke: st(bluec, 1.4pt))
    curve(((x0 + w * 0.1, y0 + h * 0.75), (mx, my + 12), (x1 - w * 0.15, my - 4)),
          stroke: st(pink, 1.4pt))
    curve(((mx - 10, y0 + h * 0.25), (mx - 4, my + 8), (mx + 6, y0 + h * 0.8)),
          stroke: st(rgb("#c81a5a"), 1.2pt))
  } else if kind == 1 {
    curve(((x0 + w * 0.2, y0 + h * 0.3), (mx - 6, my), (mx + 8, my + 10), (x1 - w * 0.15, my + 8)),
          stroke: st(pink, 1.4pt))
    curve(((x0 + w * 0.25, y0 + h * 0.8), (mx, my - 8), (x1 - w * 0.2, y0 + h * 0.4)),
          stroke: st(rgb("#8a1ac8"), 1.2pt))
  } else if kind == 2 {
    // 紧凑螺旋团
    curve(((mx - 8, y0 + h * 0.25), (mx + 8, my - 8), (mx - 8, my), (mx + 8, my + 8),
           (mx - 6, y0 + h * 0.78)), stroke: st(pink, 1.6pt))
  } else {
    curve(((x0 + w * 0.15, y0 + h * 0.6), (mx - 8, my - 10), (mx + 4, my + 6), (x1 - w * 0.15, my - 2)),
          stroke: st(bluec, 1.5pt))
    curve(((x0 + w * 0.2, my + 8), (mx + 2, my + 2), (x1 - w * 0.2, my + 12)),
          stroke: st(pink, 1.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 顶部导航 ----------------
  rect(0, 0, W, 22, fill: barblue, stroke: none)
  txt(8, 11, [NCBI], size: 6.4pt, fill: white, weight: "bold", anchor: "west")
  txt(65, 11, [资源], size: 5.4pt, fill: white, anchor: "west")
  txt(118, 11, [▾], size: 5pt, fill: white, anchor: "west")
  txt(140, 11, [操作指南], size: 5.4pt, fill: white, anchor: "west")
  txt(178, 11, [▾], size: 5pt, fill: white, anchor: "west")
  txt(888, 11, [登录NCBI], size: 5.4pt, fill: white, anchor: "east")

  // ---------------- 检索区 ----------------
  rect(0, 22, W, 70, fill: rgb("#e9e9e9"), stroke: none)
  ln((0, 70), (W, 70), stroke: st(rgb("#c8c8c8"), 0.5pt))
  txt(20, 35, [结构], size: 9.5pt, fill: rgb("#333333"), anchor: "west")
  rect(130, 27, 228, 46, fill: rgb("#f4f4f4"), stroke: st(rgb("#b0b0b0"), 0.6pt))
  txt(135, 36, [结构], size: 5.8pt, anchor: "west")
  txt(218, 36, [▾], size: 5pt)
  rect(232, 27, 728, 47, fill: white, stroke: st(rgb("#b0b0b0"), 0.6pt))
  txt(238, 37, [人胰岛素], size: 6.4pt, anchor: "west")
  circle(716, 37, 5, fill: rgb("#d8d8d8"))
  txt(716, 37, [×], size: 5.6pt)
  rect(744, 28, 782, 45, fill: barblue, stroke: st(rgb("#1f3f7a"), 0.6pt), radius: 2pt)
  txt(763, 36, [搜索], size: 5.6pt, fill: white, weight: "bold")
  txt(228, 56, [创建提醒], size: 4.4pt, fill: linkc, anchor: "west")
  txt(315, 56, [高级], size: 4.4pt, fill: linkc, anchor: "west")
  txt(878, 56, [帮助], size: 5.4pt, fill: linkc, anchor: "east")

  // ---------------- 结果栏标题 ----------------
  txt(15, 85, [摘要 ▾], size: 5.4pt, fill: linkc, anchor: "west")
  txt(85, 85, [每页20条▾], size: 5.4pt, fill: linkc, anchor: "west")
  txt(160, 85, [按默认顺序排序 ▾], size: 5.4pt, fill: linkc, anchor: "west")
  txt(610, 85, [发送至：▾], size: 5.4pt, fill: linkc, anchor: "west")

  txt(15, 122, [搜索结果], size: 7.5pt, fill: brown, weight: "bold", anchor: "west")
  txt(15, 140, [项目：第1至20项，共36项], size: 4.8pt, anchor: "west")

  // 分页
  let pg(x, s, col: linkc) = txt(x, 140, s, size: 4.4pt, fill: col, anchor: "west")
  pg(392, [◀ 第一页])
  pg(428, [◀ 上一个])
  pg(460, [页码])
  rect(485, 130, 505, 148, fill: white, stroke: st(rgb("#b0b0b0"), 0.6pt))
  txt(495, 139, [1], size: 5.4pt)
  pg(512, [的2])
  pg(538, [下一个 ▶])
  pg(580, [最后 ▶])
  txt(888, 156, [管理筛选条件], size: 4.8pt, fill: linkc, anchor: "east")

  // ---------------- 结果条目 ----------------
  let title(x, y, s) = txt(x, y, s, size: 5.5pt, fill: linkc, weight: "bold", anchor: "west")
  let rowlinks(x, y, first: true) = {
    txt(x, y, [在Cn3D中查看], size: 4.2pt, fill: linkc, anchor: "west")
    txt(x + 50, y, [PubMed], size: 4.2pt, fill: linkc, anchor: "west")
    txt(x + 82, y, [蛋白质], size: 4.2pt, fill: linkc, anchor: "west")
    txt(x + 116, y, [保守结构域], size: 4.2pt, fill: linkc, anchor: "west")
    txt(x + 190, y, [PubChem 化合物], size: 4.2pt, fill: linkc, anchor: "west")
  }
  let checkbox(y) = rect(10, y, 21, y + 11, fill: white, stroke: st(rgb("#909090"), 0.6pt))

  // 条目 1
  checkbox(180)
  thumb(28, 174, 76, 236, 0)
  title(120, 184, [Insulin at pH 2: structural analysis of the conditions promoting insulin fibre formation [HORMONE]])
  txt(120, 199, [分类：智人], size: 4.8pt, anchor: "west")
  txt(120, 213, [蛋白质：2  化学品：1  修改日期：2019-05-09], size: 4.8pt, anchor: "west")
  txt(120, 230, [MMDB ID: 18485   PDB ID: 1GUJ], size: 4.8pt, anchor: "west")
  rowlinks(120, 247)

  // 条目 2
  checkbox(286)
  thumb(28, 280, 76, 342, 1)
  title(120, 290, [INSULIN [HORMONE]])
  txt(120, 305, [分类：家猪], size: 4.8pt, anchor: "west")
  txt(120, 319, [蛋白质：2  化学物质：4  修改日期：2018-07-06], size: 4.8pt, anchor: "west")
  txt(120, 336, [MMDB ID: 7045   PDB ID: 1ZNI], size: 4.8pt, anchor: "west")
  rowlinks(120, 353)

  // 条目 3
  checkbox(382)
  thumb(28, 376, 76, 438, 2)
  title(120, 386, [Highly Biologically Active Insulin With Additional Disulfide Bond [激素]])
  txt(120, 401, [分类：智人], size: 4.8pt, anchor: "west")
  txt(120, 415, [蛋白质：1  修改日期：2013-03-07], size: 4.8pt, anchor: "west")
  txt(120, 432, [MMDB ID: 100133   PDB ID: 4EFX], size: 4.8pt, anchor: "west")
  rowlinks(120, 449)

  // 条目 4
  checkbox(466)
  thumb(28, 460, 76, 522, 3)
  title(120, 470, [Human Insulin [激素]])
  txt(120, 485, [分类：智人], size: 4.8pt, anchor: "west")
  txt(120, 499, [蛋白质：2  修改日期：2011-05-26], size: 4.8pt, anchor: "west")
  txt(120, 516, [MMDB ID: 79131   PDB ID: 3I40], size: 4.8pt, anchor: "west")
  rowlinks(120, 533)

  // ---------------- 右侧筛选栏 ----------------
  txt(680, 85, [筛选您的结果：], size: 5.1pt, weight: "bold", anchor: "west")
  rect(660, 97, 840, 113, fill: rgb("#f7e8b0"), stroke: st(rgb("#e0c060"), 0.5pt), radius: 5pt)
  txt(672, 105, [全部 (36)], size: 5.6pt, anchor: "west")
  txt(672, 124, [NMR (0)], size: 5.6pt, anchor: "west")
  txt(672, 141, [X射线 (36)], size: 5.6pt, fill: linkc, anchor: "west")

  ln((660, 168), (890, 168), stroke: st(rgb("#d0d0d0"), 0.5pt))
  txt(680, 182, [筛选您的结果], size: 6pt, fill: linkc, weight: "bold", anchor: "west")
  txt(778, 182, [- 这是什么？], size: 5pt, fill: linkc, anchor: "west")
  txt(660, 198, [蛋白质结构域家族], size: 4.8pt, weight: "bold", anchor: "west")
  txt(665, 211, [家族 (32)], size: 4.4pt, fill: linkc, anchor: "west")
  txt(665, 224, [超家族（34）], size: 4.4pt, fill: linkc, anchor: "west")
  txt(660, 239, [复合物], size: 4.8pt, weight: "bold", anchor: "west")
  txt(665, 252, [蛋白质-蛋白质（14）], size: 4.4pt, fill: linkc, anchor: "west")
  txt(665, 265, [蛋白质-化学物质 (32)], size: 4.4pt, fill: linkc, anchor: "west")
  txt(660, 280, [文献], size: 4.8pt, weight: "bold", anchor: "west")
  txt(665, 293, [PubMed (36)], size: 4.4pt, fill: linkc, anchor: "west")
  txt(665, 306, [PMC (16)], size: 4.4pt, fill: linkc, anchor: "west")
  txt(660, 321, [分类（36）], size: 4.4pt, fill: linkc, anchor: "west")

  ln((660, 368), (890, 368), stroke: st(rgb("#d0d0d0"), 0.5pt))
  txt(680, 383, [查找相关数据], size: 5.2pt, fill: brown, weight: "bold", anchor: "west")
  txt(680, 402, [数据库：], size: 4.8pt, anchor: "west")
  rect(730, 394, 818, 412, fill: white, stroke: st(rgb("#b0b0b0"), 0.6pt))
  txt(736, 402, [选择], size: 4.8pt, anchor: "west")
  txt(808, 402, [▾], size: 5pt)
  txt(680, 422, [查找项目], size: 5.2pt, fill: rgb("#b0b0b0"), anchor: "west")

  ln((660, 464), (890, 464), stroke: st(rgb("#d0d0d0"), 0.5pt))
  txt(680, 480, [搜索详情], size: 5.2pt, fill: brown, weight: "bold", anchor: "west")
  rect(680, 492, 892, 548, fill: white, stroke: st(rgb("#b0b0b0"), 0.6pt))
  txt(688, 508, [normal[所有字段] AND ("智人" \ [生物体] OR human[所有字段]) AND \ insulin[所有字段]], size: 4.3pt, anchor: "north-west")
  // 滚动条
  rect(882, 494, 890, 548, fill: rgb("#e8e8e8"), stroke: none)
  rect(883, 520, 889, 540, fill: rgb("#b0b0b0"), stroke: none)
})
