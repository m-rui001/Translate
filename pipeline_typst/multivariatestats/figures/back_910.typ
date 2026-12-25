// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 3:* (continued): Chisquare, right tail]
#v(0.15cm)
#let hcell(c) = table.cell(stroke: (right: 0.35pt), inset: (x: 2pt, y: 3.4pt), c)
#let dcell(c) = table.cell(inset: (x: 2pt, y: 3.2pt), c)
#table(columns: (0.7cm, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (center, right, right, right, right, right, right, right, right, right, right), stroke: none,
  table.hline(stroke: 0.6pt),
  table.header(
    hcell([$nu$]),
    hcell([$alpha = 0.995$]),
    hcell([$alpha = 0.99$]),
    hcell([$alpha = 0.975$]),
    hcell([$alpha = 0.95$]),
    hcell([$alpha = 0.1$]),
    hcell([$alpha = 0.05$]),
    hcell([$alpha = 0.025$]),
    hcell([$alpha = 0.01$]),
    hcell([$alpha = 0.005$]),
    hcell([$alpha = 0.001$]),
  ),
  table.hline(stroke: 0.5pt),
  dcell([$25$]), dcell([10.52]), dcell([11.52]), dcell([13.12]), dcell([14.61]), dcell([34.38]), dcell([37.65]), dcell([40.65]), dcell([44.31]), dcell([46.93]), dcell([52.62]),
  dcell([$26$]), dcell([11.16]), dcell([12.20]), dcell([13.84]), dcell([15.38]), dcell([35.56]), dcell([38.89]), dcell([41.92]), dcell([45.64]), dcell([48.29]), dcell([54.05]),
  dcell([$27$]), dcell([11.81]), dcell([12.88]), dcell([14.57]), dcell([16.15]), dcell([36.74]), dcell([40.11]), dcell([43.19]), dcell([46.96]), dcell([49.64]), dcell([55.48]),
  dcell([$28$]), dcell([12.46]), dcell([13.56]), dcell([15.31]), dcell([16.93]), dcell([37.92]), dcell([41.34]), dcell([44.46]), dcell([48.28]), dcell([50.99]), dcell([56.89]),
  dcell([$29$]), dcell([13.12]), dcell([14.26]), dcell([16.05]), dcell([17.71]), dcell([39.09]), dcell([42.56]), dcell([45.72]), dcell([49.59]), dcell([52.34]), dcell([58.30]),
  dcell([$30$]), dcell([13.79]), dcell([14.95]), dcell([16.79]), dcell([18.49]), dcell([40.26]), dcell([43.77]), dcell([46.98]), dcell([50.89]), dcell([53.67]), dcell([59.70]),
  dcell([$40$]), dcell([20.71]), dcell([22.16]), dcell([24.43]), dcell([26.51]), dcell([51.81]), dcell([55.76]), dcell([59.34]), dcell([63.69]), dcell([66.77]), dcell([73.40]),
  dcell([$50$]), dcell([27.99]), dcell([29.71]), dcell([32.36]), dcell([34.76]), dcell([63.17]), dcell([67.50]), dcell([71.42]), dcell([76.15]), dcell([79.49]), dcell([86.66]),
  dcell([$60$]), dcell([35.53]), dcell([37.48]), dcell([40.48]), dcell([43.19]), dcell([74.40]), dcell([79.08]), dcell([83.30]), dcell([88.38]), dcell([91.95]), dcell([99.61]),
  dcell([$70$]), dcell([43.28]), dcell([45.44]), dcell([48.76]), dcell([51.74]), dcell([85.53]), dcell([90.53]), dcell([95.02]), dcell([100.4]), dcell([104.2]), dcell([112.3]),
  dcell([$80$]), dcell([51.17]), dcell([53.54]), dcell([57.15]), dcell([60.39]), dcell([96.58]), dcell([101.9]), dcell([106.6]), dcell([112.3]), dcell([116.3]), dcell([124.8]),
  dcell([$90$]), dcell([59.20]), dcell([61.75]), dcell([65.65]), dcell([69.13]), dcell([107.6]), dcell([113.1]), dcell([118.1]), dcell([124.1]), dcell([128.3]), dcell([137.2]),
  dcell([$100$]), dcell([67.33]), dcell([70.06]), dcell([74.22]), dcell([77.93]), dcell([118.5]), dcell([124.3]), dcell([129.6]), dcell([135.8]), dcell([140.2]), dcell([149.4]),
  table.hline(stroke: 0.6pt),
)
])

