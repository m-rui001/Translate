// =====================================================================
// 图 20.3 —— 生命系统发育树（Phylogenetic Tree of Life）
// 原图：figures/fig_20.3.png（1065×771）
// 共同根部为 LUCA (Last Universal Common Ancestor)；左侧紫色为细菌域，
// 中上红色为古菌域，右侧棕色为真核生物域。所有末端物种名与原图逐条对应。
// 纯 CeTZ 折线树，无位图、无自动描摹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1065
#let H = 771
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-bact = rgb("#6a24a0")      // 细菌域紫色
#let c-arch = rgb("#b81c22")      // 古菌域红色
#let c-euk = rgb("#6a4a08")       // 真核域棕色
#let branch = rgb("#3a3a3a")
#let bl(a, b) = ln(a, b, stroke: st(branch, 1.8pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(532, 48, [生命进化树], size: 18pt, weight: "bold")

  // 域标题
  txt(205, 118, [细菌], size: 12pt, weight: "bold", fill: c-bact)
  txt(545, 118, [古细菌], size: 12pt, weight: "bold", fill: c-arch)
  txt(865, 118, [真核生物], size: 12pt, weight: "bold", fill: c-euk)

  // ---------------- 根部：LUCA ----------------
  bl((462, 610), (462, 680))
  txt(462, 700, [LUCA], size: 12pt, weight: "bold")
  txt(462, 735, [（最后普遍共同祖先）], size: 10pt, weight: "bold")

  // ================= 细菌域（紫） =================
  let nb = (347, 530)
  bl((462, 610), nb)
  // 各叶：(端点, 文字, 文字位置, 锚点)
  let bleaves = (
    ((115, 605), "阿奎菲克斯", (108, 612), "east"),
    ((160, 560), "栖热袍菌属", (150, 568), "east"),
    ((140, 488), "拟杆菌属", (132, 478), "east"),
    ((140, 488), "噬细胞", (132, 500), "east"),
    ((165, 430), "浮霉菌属", (158, 428), "east"),
    ((190, 372), "蓝细菌", (182, 370), "east"),
    ((225, 336), "原生菌", (218, 334), "east"),
    ((272, 285), "螺旋体", (246, 218), "east"),
  )
  for (pt, lab, lp, an) in bleaves {
    bl(nb, pt)
    txt(lp.at(0), lp.at(1), lab, size: 8.5pt, anchor: an, fill: c-bact, style: "italic")
  }
  // 细菌域右侧两条长分支
  bl(nb, (308, 300))
  txt(270, 240, [克], size: 8.5pt, fill: c-bact, style: "italic")
  txt(270, 264, [阳性], size: 8.5pt, fill: c-bact, style: "italic")
  bl(nb, (362, 285))
  txt(383, 182, [绿色], size: 8.5pt, fill: c-bact, style: "italic")
  txt(383, 206, [丝状的], size: 8.5pt, fill: c-bact, style: "italic")
  txt(383, 230, [细菌], size: 8.5pt, fill: c-bact, style: "italic")

  // ================= 古菌域（红） =================
  let na = (535, 540)
  bl((462, 610), na)
  bl(na, (535, 480))
  let aleaves = (
    ((505, 445), "火热菌属", (498, 432), "east"),
    ((514, 421), "嗜热变形杆菌", (506, 406), "east"),
    ((539, 386), "T.科勒", (530, 372), "east"),
    ((550, 336), "甲烷球菌属", (542, 322), "east"),
    ((571, 307), "甲烷杆菌", (562, 286), "east"),
    ((604, 282), "甲烷八叠球菌", (640, 232), "west"),
    ((629, 340), "嗜盐菌", (662, 312), "west"),
  )
  for (pt, lab, lp, an) in aleaves {
    bl((535, 480), pt)
    txt(lp.at(0), lp.at(1), lab, size: 8.5pt, anchor: an, fill: c-arch, style: "italic")
  }

  // ================= 真核域（棕） =================
  // 主茎：从真核/古菌分叉点向右上延伸
  let ne = (755, 432)
  bl(na, ne)
  bl(ne, (855, 335))
  bl((855, 335), (890, 275))
  // 各叶端点与标签
  // 1) Diplomonads / Microsporidia / Trichomonads
  bl(ne, (888, 578))
  txt(896, 575, [双鞭毛虫], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  bl(ne, (890, 520))
  txt(898, 517, [微孢子虫], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  bl(ne, (888, 455))
  txt(896, 452, [毛滴虫], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  // 2) Flagellates / Ciliates
  bl((790, 408), (885, 392))
  txt(893, 390, [鞭毛虫], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  bl((825, 360), (890, 332))
  txt(898, 330, [纤毛虫], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  // 3) Plants / Fungi / Animals
  bl((870, 305), (890, 300))
  txt(899, 300, [植物], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  bl((880, 285), (890, 270))
  txt(899, 266, [真菌], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  bl((855, 335), (862, 240))
  txt(870, 232, [动物], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  // 4) Slime molds 与 Entamoeba（靠左上的两条分支）
  bl((795, 400), (835, 285))
  txt(812, 162, [粘液], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  txt(812, 186, [霉菌], size: 8.5pt, anchor: "west", fill: c-euk, style: "italic")
  bl((770, 418), (755, 275))
  txt(742, 196, [内阿米巴（Entamoeba）], size: 8.5pt, anchor: "east", fill: c-euk, style: "italic")
})
