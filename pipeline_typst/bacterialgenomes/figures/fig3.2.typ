// =====================================================================
// 图 3.2 —— 内共生体基因组之间的代谢互补性
// 原图：pipeline_typst/bacterialgenomes/figures/fig3.2.png（1261×1571）
// Baumannia（左，灰色框）主要保留维生素与辅因子合成途径；
// Sulcia（右，白色框）是氨基酸合成工厂。实线/虚线箭头表示保留/缺失的反应，
// 小字为催化基因名。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1261
#set page(width: W * 1cm, height: 1571 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 单条代谢通路：名称 + 基因列表 + 产物箭头
#let pathway(x, y, title, genes, product, col: rgb("#222222")) = {
  draw.content(P(x, y), text(size: 6.5pt, weight: "bold")[#title], anchor: "north-west")
  draw.content(P(x + 4, y + 14), text(size: 5.2pt, fill: col)[#genes], anchor: "north-west")
  // 指向产物的箭头线
  draw.line(P(x, y + 42), P(x + 120, y + 42), stroke: 0.7pt + col)
  draw.line(P(x + 120, y + 42), P(x + 114, y + 39), stroke: 0.7pt + col)
  draw.line(P(x + 120, y + 42), P(x + 114, y + 45), stroke: 0.7pt + col)
  draw.content(P(x + 124, y + 42), text(size: 5.8pt, weight: "bold", fill: col)[#product], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(1261, 1571), fill: white, stroke: none)

  // 两大区块
  draw.rect(P(20, 30), P(625, 1510), fill: rgb("#f2f2f2"), stroke: 1pt + rgb("#888888"))
  draw.rect(P(645, 30), P(1240, 1510), fill: white, stroke: 1pt + rgb("#888888"))
  draw.content(P(320, 50), text(size: 12pt, weight: "bold")[Baumannia], anchor: "center")
  draw.content(P(320, 72), text(size: 7pt)[维生素、辅因子、氨基酸], anchor: "center")
  draw.content(P(940, 50), text(size: 12pt, weight: "bold")[Sulcia], anchor: "center")
  draw.content(P(940, 72), text(size: 7pt)[氨基酸], anchor: "center")

  // ---------------- Baumannia 途径 ----------------
  // 标题栏与代谢物
  draw.content(P(40, 100), text(size: 6.5pt, weight: "bold")[辅因子与维生素代谢], anchor: "north-west")
  let b = (
    (110, "Biotin (bioF, bioA, bioD, bioB)", "bioBFDA", "生物素"),
    (190, "Lipoic acid (lipA, lipB)", "lipAB", "Lipoate"),
    (270, "Thiamine (thiC, thiE, thiG, thiS, thiL, thiD, thiM)", "thiCEGSILDM", "硫胺素"),
    (350, "Riboflavin (ribA, ribB, ribD, ribE, ribF)", "ribABDEF", "核黄素"),
    (430, "Folate (folA, folB, folC, folE, folK, folP)", "folABCEKP", "叶酸"),
    (510, "Pantothenate (panB, panC, panD, panE)", "panBCDE", "泛酸"),
    (590, "NAD (nadA, nadB, nadC, nadD, nadE)", "nadABCDE", "NAD"),
    (670, "Pyridoxine (pdxA, pdxJ, pdxH)", "pdxAJH", "Pyridoxal-P"),
    (750, "Cobalamin (cobA, cobB, cobD, cobU, cobS, cobT)", "cobABDUTS", "Cobalamin"),
    (830, "Heme (hemA, hemB, hemC, hemD, hemE, hemG, hemH)", "hemABCDEGH", "Heme"),
    (910, "Menaquinone (menA, menB, menC, menD, menE, menF, menG)", "menABCDEFG", "Menaquinone"),
    (990, "Ubiquinone (ubiA, ubiB, ubiC, ubiD, ubiE, ubiF, ubiG, ubiH)", "ubiABCDEFGH", "Ubiquinone"),
    (1070, "Lipid A (lpxA, lpxB, lpxC, lpxD, lpxH, lpxK, lpxL, lpxM)", "lpxABCDHKLMP", "Lipid A"),
    (1150, "Peptidoglycan (murA, murB, murC, murD, murE, murF, murG, murI, mraY, ddl)", "murABCDEFGIYddl", "Peptidoglycan"),
    (1230, "Fatty acid (fabA, fabB, fabD, fabF, fabG, fabH, fabI, fabZ)", "fabABDFGHIZ", "Fatty acids"),
    (1310, "Phospholipid (plsB, plsC, pgsA, pgpA, cdsA, pssA, psd)", "plsBCpgsAcdsA", "Phospholipids"),
    (1390, "Isoprenoid (ispA, ispB, ispD, ispE, ispF, ispG, ispH)", "ispABDEFGH", "Isoprenoids"),
    (1460, "Glycolysis (gapA, pgk, gpmA, eno, pykF, pfkA, fbaA, tpiA)", "gapApgkpgm", "Pyruvate"),
  )
  for p in b {
    pathway(40, p.at(0), p.at(1), p.at(2), p.at(3))
  }

  // ---------------- Sulcia 氨基酸合成 ----------------
  draw.content(P(670, 100), text(size: 6.5pt, weight: "bold")[氨基酸生物合成], anchor: "north-west")
  let s = (
    (150, "Alanine (alaA, alaB, alaD)", "alaABD", "Ala"),
    (230, "Arginine (argA, argB, argC, argD, argE, argF, argG, argH)", "argABCDEFGH", "Arg"),
    (310, "Asparagine (asnA, asnB)", "asnAB", "Asn"),
    (390, "Aspartate (aspB, aspC)", "aspBC", "Asp"),
    (470, "Cysteine (cysE, cysK, cysM)", "cysEKM", "Cys"),
    (550, "Glutamate (gltB, gltD, glnA)", "gltBDglnA", "Glu"),
    (630, "Glutamine (glnA)", "glnA", "Gln"),
    (710, "Glycine (glyA, gcvP, gcvT, gcvH)", "glyAgcvPTH", "Gly"),
    (790, "Histidine (hisA, hisB, hisC, hisD, hisF, hisG, hisH, hisI)", "hisABCDEFGHI", "His"),
    (870, "Isoleucine (ilvA, ilvB, ilvC, ilvD, ilvE, ilvG, ilvM)", "ilvABCDEGM", "Ile"),
    (950, "Leucine (leuA, leuB, leuC, leuD)", "leuABCD", "Leu"),
    (1030, "Lysine (lysA, lysC, dapA, dapB, dapD, dapE, dapF, asd)", "lysACdapABDEF", "Lys"),
    (1110, "Methionine (metA, metB, metC, metE, metF, metK, metL)", "metABCEFKL", "Met"),
    (1190, "Phenylalanine (pheA, pheB, pheC)", "pheABC", "Phe"),
    (1270, "Proline (proA, proB, proC)", "proABC", "Pro"),
    (1350, "Serine (serA, serB, serC)", "serABC", "Ser"),
    (1430, "Threonine (thrA, thrB, thrC)", "thrABC", "Thr"),
    (1500, "Tryptophan (trpA, trpB, trpC, trpD, trpE)", "trpABCDE", "Trp"),
  )
  for p in s {
    pathway(670, p.at(0), p.at(1), p.at(2), p.at(3))
  }
  // 互补性说明：两框间的代谢物交换箭头
  draw.line(P(620, 760), P(650, 760), stroke: 1.4pt + rgb("#b2182b"))
  draw.line(P(650, 760), P(642, 755), stroke: 1.4pt + rgb("#b2182b"))
  draw.line(P(650, 760), P(642, 765), stroke: 1.4pt + rgb("#b2182b"))
  draw.content(P(635, 742), text(size: 5.5pt, weight: "bold", fill: rgb("#b2182b"))[共享], anchor: "center")
  draw.content(P(635, 784), text(size: 5.5pt)[代谢物], anchor: "center")
})
