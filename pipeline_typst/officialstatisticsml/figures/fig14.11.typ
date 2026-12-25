// 图 14.11　数据集引用网络（节点大小 = Number of data citations，连线粗细 = Frequency of joint occurrences）
// 中心为 Bundesbank data / Bloomberg / Eurostat 等高频数据集，周边分布银行、统计机构与数据平台。
#set page(width: 15cm, height: 15cm * 846 / 1327, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 5.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1327
#let H = 846
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 节点：(x, y, 名称, 半径px)
  let nodes = (
    (660, 350, "Bundesbank data", 70),
    (560, 330, "Bloomberg", 42),
    (520, 260, "Eurostat", 36),
    (360, 250, "OECD", 26),
    (330, 300, "SQP", 22),
    (420, 300, "BIS", 24),
    (310, 210, "IMF", 22),
    (400, 190, "SNA Financial", 20),
    (480, 175, "FRED", 18),
    (540, 150, "BISTA", 22),
    (650, 150, "SHS", 30),
    (760, 210, "BaFin", 26),
    (840, 220, "BaFin/ESRB", 18),
    (610, 430, "SDW", 30),
    (560, 520, "Survey data", 26),
    (480, 470, "Eikon", 26),
    (400, 430, "Kenneth French", 20),
    (330, 430, "CSDB", 22),
    (280, 370, "CIS", 18),
    (240, 330, "Treasury data", 16),
    (250, 470, "CSDB/Ext", 16),
    (380, 520, "Datastream", 20),
    (470, 560, "Thomson Reuters", 18),
    (300, 560, "WIOD", 20),
    (230, 520, "EUKLEMS", 18),
    (200, 480, "Eurostat data", 16),
    (640, 560, "Bankscope", 24),
    (720, 520, "Compustat", 24),
    (790, 470, "Dafne", 20),
    (860, 430, "GuV", 18),
    (920, 450, "BaFin survey", 18),
    (960, 400, "IAB", 20),
    (1050, 380, "SIAB", 16),
    (1090, 430, "LIAB", 16),
    (1130, 470, "IAB-BHP", 16),
    (920, 340, "BOP-HH", 18),
    (870, 300, "ESRB", 22),
    (770, 140, "Stock and Watson", 24),
    (850, 130, "Davies", 18),
    (960, 150, "Morningstar", 16),
    (700, 80, "NBER", 16),
    (580, 70, "Krippner", 14),
    (760, 60, "TIW", 14),
    (300, 110, "BLS", 20),
    (200, 130, "Bureau of Labor Statistics", 14),
    (140, 100, "Federal Reserve Board", 14),
    (120, 160, "US Census Bureau", 14),
    (200, 60, "Haver", 14),
    (280, 60, "RTDB", 14),
    (200, 250, "TARGET2", 18),
    (680, 640, "Computed", 20),
    (760, 660, "World bank", 18),
    (860, 640, "China-10k index", 16),
    (880, 600, "MSCI", 14),
    (940, 580, "Bloomberg tickers", 14),
    (540, 620, "MDiDi", 22),
    (620, 700, "USPTO", 14),
    (720, 720, "CRSP", 14),
    (780, 760, "CRSP-Compustat", 14),
  )
  // 连线束（中心辐射 + 周边互连）
  for (i, nd) in nodes.enumerate() {
    if i == 0 { continue }
    let w = 0.4 + 1.0 * calc.abs(calc.sin(i * 1.7))
    draw.line(P(660, 350), P(nd.at(0), nd.at(1)), stroke: w * 1pt + luma(165))
  }
  for i in range(1, nodes.len()) {
    let a = nodes.at(i)
    let b = nodes.at(calc.rem(i * 3 + 1, nodes.len()))
    if calc.rem(i, 4) == 0 {
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.4pt + luma(180))
    }
  }
  // 绘制节点标签（带白色描边背景以利可读）
  for nd in nodes {
    draw.content(P(nd.at(0), nd.at(1)), box(fill: white, inset: 0.6pt, text(size: if nd.at(3) > 30 { 7.0pt } else if nd.at(3) > 20 { 5.8pt } else { 4.8pt }, fill: luma(15))[#(nd.at(2))]))
  }
  // 图例（右下）
  draw.circle(P(500, 760), radius: 7 * u, fill: luma(130), stroke: none)
  draw.content(P(520, 760), anchor: "west", text(size: 7.4pt, fill: luma(20))[Number of data citations])
  draw.line(P(760, 780), P(840, 780), stroke: 2.4pt + luma(130))
  draw.content(P(850, 780), anchor: "west", text(size: 7.4pt, fill: luma(20))[Frequency of joint occurrences])
})
