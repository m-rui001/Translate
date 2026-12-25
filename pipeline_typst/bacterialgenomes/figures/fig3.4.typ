// =====================================================================
// 图 3.4 —— 蛋白质序列变异（多序列比对）
// 原图：pipeline_typst/bacterialgenomes/figures/fig3.4.png（868×707）
// (A) RPOB（RNA 聚合酶 β 亚基，必需蛋白）片段；(B) FNR（延胡索酸/
// 硝酸盐还原调控因子，非必需）片段的序列比对。蓝色/紫色=高度保守列，
// 绿色/棕色=中等保守列，白色=变异列。序列与位点按原图示意排布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 868
#set page(width: W * 1cm, height: 707 * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 4.3pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let nfont(r, c) = text(size: 6pt)[#c]

// 各 block 的共识序列与行序列
#let rpob-cons = ("GEIDDIDHNRRVRSGELMGEMRVGELGMERRAMERAKIKSEMS", "FMDQTNPLSEILKRSALPGGETRFAGFVREVHYPTYGRVCPIT", "EVRSQDGQVEVYLAESMEGKYVYAQANIPLDAEGFTEDLIVCH")
#let rpob-rows = (("GEIDDIDHNARVRSGEFMGIMRVGELGMERRAMERAKIKSEMS", "GEIDDIDWVRRVRSGELMGEMRVGELGMECRAMERAKIKSEMS", "GEIDDIDHNRRVRSGILMGEMRVGELGMERRAMEYAKIKSEMS", "GEIVDIDHNRRVRSVELMGEMRVGELGMIRRAMERAKIKSEMS", "GEIDDIDHNRRVQSGELMGAMRVGELGMERWAMERAKIKSEMS", "GEIDDIDHNRRHRSGELMGEMRVEELGMERRAMERAKIKSEMS", "GEIDDIDPNRRVRSGELMGEMRVGYLGMERRAMERAKIKSEMS", "GEIDDIDHNPRVRSGELMCEMRVGELGMERRVMERAKIKSEMS", "GEIDDIDVNRRVRSGELMGEYRVGEWGMERRAMERAKIKSEMS", "GEIDIIDHNRRVRSDELMGEDRVGELGMERRAMERAKIKSEMS", "GEIDDIDHNRRVRSGEEMGEMRVGELKMERRNMERAKIKSEMS"), ("FMDQTNPLSEILNRSALPGDETRFHGFVREVHYPTYGRVCPIT", "FMDQTNPLSEILRRSALPGGETRFAGFVREVHYPTYIRVCGIT", "FMDQTNPLSEILKRSALPGGETCFAGKVREVHYPTYGIVCPIT", "FMDQTNPLSEILKRSACPGDETPFAGFVREVHYPTYGRVCPIT", "FMDQTNPLSEILKRSWLPGGETHFAGFVREVHYPTYGRVCPIT", "FMDQTNPLSEILKRSALVFGETRFAGFVREVFYPTYGRVCPIT", "FMDQTNPLSEILKRSALPGGETRFAGFVREVHYPTYKRVPPIT", "FMDQTNPLSETLKRSALPGGETRFAIFVREVHYDTYGRVCPIT", "FMDQTEPLSEIGKRSALPGGETRFAGFVRYVHYPTYGRVCPIT", "FMDQTNPLSEILKRSALPGGETRFAGYVREVTYPTYGRVCPIT", "FMEQTNPLSEILKRSALPVGETRFAGFVREVHYPTYKRVCPIT"), ("EVRSQDGQVEVYRAESMEGKQVYEQANIPLDAEGFTEDLIVCH", "EVKSQDGQVEVYLAESMEGKYVYAQANIPLDAEGETEDLIVCH", "EVRSQDGQVEVNLAESMEGKYTYAQANIPLDAEGFTEDLIHCH", "EVRSQDGQVEVYVAESMEGKYVYAQANIPLDAEGFAEDLIMCH", "EVRSQDGQVNVYLAESMEGKYIYAQANIPLDAEAFTEDLIVCH", "EVRSQIGSVEVYLAESMEGKYVYAQANIPLDAEGFTEDDIVCH", "EVRSQDVQVEFYLAESM--KYVYAQANI----VGFTEDLIVCH", "EVRSQDGQVEVYKAESM--KYVYAQAN-----EGFYEDLIVCH", "EVRSQDGQVEVYLAESMEGKYPYAQRNIPLDAEGFTHDLIVCH", "EVRSQDGQVIVYLAESDEGKYVYAQANIPLDAEGFREDLIVCH", "EVRSQDGQVEVYLAESWEGKYVYAQANIPLDAEGFTEDLVVCH"))
#let fnr-cons = ("MRIAITIKAEWNHSGDCEQCSRSVFSLA------------GH", "WSFLTVAAGAVLYRYSTQDNLRKIRLPFGDVCEGLALRPGVG", "QKPLWHYAAALEAADAVLAEAAAGHADVKTRAVRLLMRRRTAE")
#let fnr-rows = (("MRIAITCKAEWNHSGDDEQCSRSVFSLA------------GH", "MRIAMTTKAEWNHSGDCKQCSRSVFSLA------------GH", "MRIAITIKAEWNHSGVCEQCSRSVFSLA------------GH", "MRIAITIKAEWNHSGDCSQCSRSVFSLA------------GH", "MRIAITIKQEWNHSEDCEQCSRSVFSLA------------GH", "MRIAITIKAEWNHSGDCEQCSRSVQSLA------------GH", "MRIAIPIKAEWNHSGDCEQCSRSEFSLA------------GH", "MRIAITIKAEWNHSVDCHQCSRSVFSLA------------GH"), ("WSFLTVAAGAQLYKYSTQDNLRKIRLPFGDVIEGLALRPGVG", "WSFLTVRAGAVLYRYSTQDNLRKIRLPFGDVCEGLALEPGVG", "WSDLTVAAGAVLYRYSTGDNLRKIRLPFSDVCEGLALRPGVG", "WSFLTVAAGAVLPRYSTQDNLRKIRLPCGDVCHGLALRPGVG", "WSPLTVAAGAVLYRYSTQRNQRKIRLPFGDVCEGLALRPGVG", "WSFLTVAAGAVHYRYSTQDNHRKIRLPFGDVCEGLALSPGVG", "WSFLTWAAGAVLYRYSTQDNLRCIRLPFGDVCEGLACRPGVG", "WSFLTWAAGAVLYRYSTQDNLRKIRLPFGDVCTGLGLRPGVG"), ("QKPLWTYGAALEAADAVLAEAAAGHADVKTRAVRLLMRRRTAE", "QKPLWHIAAALEAADAVLAEAAAGHADEKTRAVRLLMRIRTAE", "QKPLYHYQAALEAADAVLAEAAAGHADVKTRAVRLLMRRYTAE", "QKPLWHYAAALEAADAVLHEAAAGHADVKTRAVRLMMRRWTAE", "QKPLWHYAAALEAADAVLPEAAIGHADVKTRAVRLLMRRRTAE", "QKPLWHAAAALEAADAVLAEAAAGHADVKTRYVRLLMRRRTAE", "QKPLWHVAAALEAADTVLAEAAAGHADVKTRAVRLLMRERTAE", "QKPLWHYAAALEAADAVNFEAAAGDADVKTRAVRLLMRRRTAE"))
#let rpob-names = ("100_000010", "100_000156", "100_000006", "1012_000067", "1204_000006", "1203_000096", "1221_000050", "0520_000069", "0009_000008", "1214_000010", "1214_000074")
#let fnr-names = ("100_000085", "100_000098", "1012_000030", "1204_000052", "0520_000069", "0009_000008", "0415_000038", "1214_000042")

// 按共识残基类型选择背景色（近似原图配色）
#let shade(ch) = {
  if ch == "-" { rgb("#ffffff") }
  else if ch in ("R", "K", "H") { rgb("#c9d3ee") }
  else if ch in ("D", "E") { rgb("#b9a9d6") }
  else if ch in ("G", "S", "T", "N", "Q") { rgb("#cde8cf") }
  else if ch in ("A", "V", "L", "I", "M", "F", "W", "Y", "P", "C") { rgb("#9cb3e0") }
  else { rgb("#ffffff") }
}

// 绘制一个比对 block：(x, y, 序列数组, 共识)
#let block(x0, y0, rows, cons) = {
  let n = cons.len()
  let cw = 5.45
  let rh = 11.6
  for r in range(rows.len()) {
    let row = rows.at(r)
    let yy = y0 + r * rh
    for c in range(n) {
      let ch = row.at(c)
      let bg = shade(cons.at(c))
      if bg != rgb("#ffffff") {
        draw.rect(P(x0 + c * cw, yy), P(x0 + (c + 1) * cw, yy + rh - 1.1), fill: bg, stroke: none)
      }
      draw.content(P(x0 + (c + 0.5) * cw, yy + 4.2), text(size: 4.3pt)[#ch], anchor: "center")
    }
  }
}

#let label-block(x, y, names) = {
  for r in range(names.len()) {
    draw.content(P(x, y + r * 11.6 + 4.2), text(size: 5pt)[#(names.at(r))], anchor: "east")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(868, 707), fill: white, stroke: none)

  // ---------- RPOB 面板 ----------
  draw.content(P(8, 42), text(size: 15pt, weight: "bold")[RPOB], anchor: "west")
  // 左侧括线
  draw.line(P(48, 14), P(48, 128), stroke: 1pt)
  draw.line(P(48, 14), P(56, 14), stroke: 1pt)
  draw.line(P(48, 128), P(56, 128), stroke: 1pt)
  draw.line(P(48, 134), P(48, 268), stroke: 1pt)
  draw.line(P(48, 134), P(56, 134), stroke: 1pt)
  draw.line(P(48, 268), P(56, 268), stroke: 1pt)
  draw.line(P(48, 274), P(48, 408), stroke: 1pt)
  draw.line(P(48, 274), P(56, 274), stroke: 1pt)
  draw.line(P(48, 408), P(56, 408), stroke: 1pt)
  // 三个 block
  block(78, 8, rpob-rows.at(0), rpob-cons.at(0))
  label-block(74, 8, rpob-names)
  block(78, 128, rpob-rows.at(1), rpob-cons.at(1))
  label-block(74, 128, rpob-names)
  block(78, 268, rpob-rows.at(2), rpob-cons.at(2))
  label-block(74, 268, rpob-names)
  // 右侧位点编号（每 block 末尾）
  draw.content(P(736, 12), text(size: 5.5pt)[521], anchor: "east")
  draw.content(P(736, 132), text(size: 5.5pt)[595], anchor: "east")
  draw.content(P(736, 272), text(size: 5.5pt)[665], anchor: "east")

  // ---------- FNR 面板 ----------
  draw.content(P(8, 466), text(size: 15pt, weight: "bold")[FNR], anchor: "west")
  draw.line(P(48, 462), P(48, 548), stroke: 1pt)
  draw.line(P(48, 462), P(56, 462), stroke: 1pt)
  draw.line(P(48, 548), P(56, 548), stroke: 1pt)
  draw.line(P(48, 566), P(48, 648), stroke: 1pt)
  draw.line(P(48, 566), P(56, 566), stroke: 1pt)
  draw.line(P(48, 648), P(56, 648), stroke: 1pt)
  draw.line(P(48, 668), P(48, 750), stroke: 1pt)
  draw.line(P(48, 668), P(56, 668), stroke: 1pt)
  draw.line(P(48, 750), P(56, 750), stroke: 1pt)
  // 三个 block
  block(78, 460, fnr-rows.at(0), fnr-cons.at(0))
  label-block(74, 460, fnr-names)
  block(78, 566, fnr-rows.at(1), fnr-cons.at(1))
  label-block(74, 566, fnr-names)
  block(78, 668, fnr-rows.at(2), fnr-cons.at(2))
  label-block(74, 668, fnr-names)
  draw.content(P(736, 464), text(size: 5.5pt)[61], anchor: "east")
  draw.content(P(736, 570), text(size: 5.5pt)[130], anchor: "east")
  draw.content(P(736, 672), text(size: 5.5pt)[202], anchor: "east")
})
