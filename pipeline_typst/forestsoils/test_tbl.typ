#import "template.typ": *
#show: book
#tbl("tA3", "表A3 太平洋（沿海）西北部土壤颗粒大小级别的相对丰度（Soil Survey Staff 2017, 2018）", block(width: 100%)[
#table(
  columns: (2fr, 1fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 8.0pt, "土壤质地类别a")], [#text(weight: "bold", size: 8.0pt, "丰度（%）")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 8.0pt, "灰质或中介质")], [#text(size: 8.0pt, "34.9")],
  [#text(size: 8.0pt, "壤质骨骼质")], [#text(size: 8.0pt, "23.5")],
  [#text(size: 8.0pt, "壤质或粉砂质")], [#text(size: 8.0pt, "21.4")],
  [#text(size: 8.0pt, "黏质、细质或极细质")], [#text(size: 8.0pt, "15.3")],
  [#text(size: 8.0pt, "砂质或砂质骨骼质")], [#text(size: 8.0pt, "2.6")],
  [#text(size: 8.0pt, "火山渣质或浮石质")], [#text(size: 8.0pt, "2.1")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: ("a 质地类别取自质地族整体，或取自多元质地族的第一个元素。共评估约 720 000 ha，未排除任何数据"))

