// =====================================================================
// 图 5.3 —— 土壤颗粒、团聚体、孔隙与生物的大小尺度谱（Size (m)）
// 原图：figures/fig_5_3.png（766×491 px）
// 纵轴为对数尺度 10⁻¹–10⁻⁹ m；四个竖栏：Soil Particle（Rocks & Gravel、
//   Sand、Silt、Clay particles/Colloids、Macromolecule、Molecules、Atoms）、
//   Aggregates（Clods、Macroaggregates、Microaggregates、Assemblages
//   Domains、Quasicrystals、Clay structure、Amorphous materials）、
//   Soil Pores（Fast drainage/Aeration/Macropores/ψ<-10 kPa、Plant available
//   water/Micropores/ψ>-1.5 Mpa、Absorbed and intercrystalline water/
//   Nanopores）、Soil Biology（Moles、Worms、Mesofauna、Roots、Root hairs、
//   Fungal hyphae、Bacteria、Viruses、Humic substances、Polysaccharides、
//   Organic molecules）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 766
#let H = 491
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#555555")
#let txtc = rgb("#666666")
#let lw = (paint: ink, thickness: 1.0pt)
#let th = (paint: ink, thickness: 0.8pt)

#let txt(x, y, body, size: 9pt, anchor: "center", fill: txtc, weight: "regular", angle: 0deg) = {
  let c = text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let ln(a, b, s: lw) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 外框与四栏分隔 ----------
  ln((91, 3), (763, 3)); ln((91, 440), (763, 440))
  ln((91, 3), (91, 440)); ln((763, 3), (763, 440))
  for x in (259, 427, 595) { ln((x, 3), (x, 440)) }
  // 栏内横向分界线
  for yy in (121, 206, 252) { ln((91, yy), (259, yy)) }
  for yy in (77, 164, 221) { ln((259, yy), (427, yy)) }
  for yy in (200, 295) { ln((427, yy), (595, yy)) }
  ln((595, 309), (763, 309))

  // ---------- 纵轴刻度标签 10⁻¹ … 10⁻⁹ ----------
  for (yy, lab) in ((55, "10⁻¹"), (135, "10⁻³"), (220, "10⁻⁵"), (312, "10⁻⁷"), (400, "10⁻⁹")) {
    txt(62, yy, lab, size: 10pt, fill: ink, anchor: "east")
  }
  txt(14, 222, [尺寸（m）], size: 10pt, fill: ink, angle: -90deg)

  // ---------- 第 1 栏 Soil Particle ----------
  txt(175, 52, [岩石与], size: 9.5pt); txt(175, 74, [砾石], size: 9.5pt)
  txt(175, 162, [砂], size: 9.5pt)
  txt(175, 229, [粉砂], size: 9.5pt)
  txt(175, 280, [黏粒], size: 9.5pt); txt(175, 300, [胶体], size: 9.5pt)
  txt(175, 345, [大分子], size: 9.5pt)
  txt(175, 388, [分子], size: 9.5pt)
  txt(175, 425, [原子], size: 9.5pt)

  // ---------- 第 2 栏 Aggregates ----------
  txt(343, 42, [土块], size: 9.5pt)
  txt(343, 120, [大团聚体], size: 9.5pt)
  txt(343, 193, [微团聚体], size: 9.5pt)
  txt(343, 242, [组合体], size: 9.5pt); txt(343, 264, [域], size: 9.5pt)
  txt(343, 315, [准晶体], size: 9.5pt)
  txt(343, 356, [黏土结构], size: 9.5pt)
  txt(343, 405, [无定形], size: 9.5pt); txt(343, 427, [物质], size: 9.5pt)

  // ---------- 第 3 栏 Soil Pores ----------
  txt(511, 38, [快速排水], size: 9.5pt)
  txt(511, 97, [通气], size: 9.5pt)
  txt(511, 145, [大孔隙], size: 9.5pt)
  txt(511, 183, [ψ < -10 kPa], size: 9.5pt)
  txt(511, 222, [植物有效], size: 9.5pt); txt(511, 242, [水], size: 9.5pt)
  txt(511, 278, [微孔隙], size: 9.5pt)
  txt(511, 315, [ψ > -1.5 MPa], size: 9.5pt)
  txt(511, 355, [吸附水与], size: 9.5pt)
  txt(511, 378, [晶间水], size: 9.5pt)
  txt(511, 401, [], size: 9.5pt)
  txt(511, 425, [纳米孔隙], size: 9.5pt)

  // ---------- 第 4 栏 Soil Biology ----------
  txt(679, 22, [鼹鼠], size: 9.5pt)
  txt(679, 62, [蠕虫], size: 9.5pt)
  txt(679, 112, [中型动物], size: 9.5pt)
  txt(679, 162, [根], size: 9.5pt)
  txt(679, 208, [根毛], size: 9.5pt)
  txt(679, 255, [真菌菌丝], size: 9.5pt)
  txt(679, 300, [细菌], size: 9.5pt)
  txt(679, 337, [病毒], size: 9.5pt)
  txt(679, 360, [腐殖质], size: 9.5pt)
  txt(679, 383, [多糖], size: 9.5pt)
  txt(679, 406, [有机分子], size: 9.5pt)

  // ---------- 底部四栏标题 ----------
  txt(175, 462, [土壤颗粒], size: 10.5pt, fill: ink)
  txt(343, 482, [团聚体], size: 10.5pt, fill: ink)
  txt(511, 462, [土壤孔隙], size: 10.5pt, fill: ink)
  txt(679, 482, [土壤生物], size: 10.5pt, fill: ink)
})
