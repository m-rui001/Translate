// 图 12.21　欧盟—欧盟外贸易图：产品“电力、输电与配电服务”的主要贸易网络（60%）
// 左右两幅分别对应 2019 年 4 月与 2020 年 4 月；圆周上为各成员国节点（带国旗示意），
// 灰色连线表示主要贸易流；下方给出 Density、Degree、Vulnerability、Outdegree、Closeness、Betweenness、Distinctiveness 指标。
#set page(width: 15cm, height: 15cm * 590 / 1366, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1366
#let H = 590
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 简化国旗：三色横条或竖条
#let flag(x, y, cols, vertical: false) = {
  for (k, c) in cols.enumerate() {
    if vertical { draw.rect(P(x - 9 + k * 6, y - 5), P(x - 9 + (k + 1) * 6, y + 5), fill: c, stroke: none) }
    else { draw.rect(P(x - 9, y - 6 + k * 4), P(x + 9, y - 6 + (k + 1) * 4), fill: c, stroke: none) }
  }
  draw.rect(P(x - 9, y - 6), P(x + 9, y + 6), fill: none, stroke: 0.4pt + luma(80))
}

// 单个网络面板
#let net(ox, oy, title, nodes, edges, density-txt, it-deg, bn-txt, it-deg2, bn-txt2, vuln) = {
  draw.content(P(ox + 170, oy + 20), text(size: 9.4pt, weight: "bold", fill: luma(10), title))
  // 圆周节点位置
  let n = nodes.len()
  let R = 130
  let pos(name) = {
    let idx = 0
    for (ii, nd) in nodes.enumerate() {
      if nd.at(0) == name { idx = ii }
    }
    let ang = -90deg + idx * (360deg / n)
    (ox + 170 + R * calc.cos(ang), oy + 210 + R * calc.sin(ang))
  }
  // 先画边
  for (a, b) in edges {
    let pa = pos(a)
    let pb = pos(b)
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: 0.4pt + luma(175))
  }
  // 再画节点与标签
  for (name, cols, vert) in nodes {
    let pt = pos(name)
    flag(pt.at(0), pt.at(1), cols, vertical: vert)
    draw.content(P(pt.at(0) + 14, pt.at(1) + 2), anchor: "west", text(size: 5.6pt, fill: luma(25), name))
    draw.circle(P(pt.at(0), pt.at(1)), radius: 10 * u, fill: none, stroke: 0.4pt + luma(120))
  }
  // 底部指标文字
  let red = rgb("#b03a3a")
  let org = rgb("#d98a2b")
  draw.content(P(ox + 8, oy + 452), anchor: "west", text(size: 7.0pt, fill: luma(20), density-txt))
  draw.content(P(ox + 8, oy + 480), anchor: "west", text(size: 7.0pt, fill: luma(20))[Country: IT Degree: #it-deg])
  draw.content(P(ox + 220, oy + 480), anchor: "west", text(size: 7.0pt, fill: luma(20))[Vulnerability: #vuln Outdegree: 0.02])
  draw.content(P(ox + 8, oy + 510), anchor: "west", text(size: 7.0pt, fill: luma(20))[Closeness: 0, Betweenness: #bn-txt Distinctiveness: 0.02])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let blue = rgb("#2a4a9a")
  let redc = rgb("#c03a3a")
  let gold = rgb("#e6c23a")
  let dark = rgb("#2a2a2a")
  let white = rgb("#ffffff")

  let nodes = (
    ("PT", (rgb("#2f7a3a"), rgb("#c03a3a")), false),
    ("ES", (rgb("#c03a3a"), gold, rgb("#c03a3a")), false),
    ("FR", (blue, white, redc), true),
    ("IE", (rgb("#2f9a4a"), white, rgb("#e08a2e")), true),
    ("UK", (blue, white, redc), false),
    ("NL", (rgb("#c03a3a"), white, blue), false),
    ("BE", (dark, gold, rgb("#c03a3a")), true),
    ("LU", (redc, white, rgb("#4a9ad0")), false),
    ("DE", (dark, redc, gold), false),
    ("DK", (rgb("#c03a3a"), white, rgb("#c03a3a")), false),
    ("SE", (blue, gold), false),
    ("FI", (white, blue), false),
    ("EE", (rgb("#3a6ab0"), dark, white), false),
    ("LV", (rgb("#8a2a3a"), white, rgb("#8a2a3a")), false),
    ("LT", (gold, rgb("#2f7a3a"), rgb("#c03a3a")), false),
    ("PL", (white, redc), false),
    ("CZ", (white, rgb("#c03a3a"), blue), false),
    ("SK", (white, blue, redc), false),
    ("AT", (redc, white, redc), false),
    ("HU", (redc, white, rgb("#2f7a3a")), false),
    ("SI", (white, blue, redc), false),
    ("HR", (redc, white, blue), false),
    ("RO", (blue, gold, redc), true),
    ("BG", (white, rgb("#2f7a3a"), redc), false),
    ("GR", (blue, white), false),
  )
  let edges = (
    ("DE", "FR"), ("DE", "AT"), ("DE", "NL"), ("DE", "CZ"), ("DE", "PL"), ("DE", "DK"), ("DE", "SE"),
    ("FR", "ES"), ("FR", "IT"), ("FR", "BE"), ("FR", "UK"), ("FR", "LU"), ("FR", "DE"), ("FR", "CH"),
    ("ES", "PT"), ("ES", "FR"), ("ES", "IT"),
    ("AT", "DE"), ("AT", "IT"), ("AT", "HU"), ("AT", "SI"), ("AT", "CZ"), ("AT", "SK"),
    ("IT", "FR"), ("IT", "AT"), ("IT", "SI"), ("IT", "GR"), ("IT", "ES"),
    ("NL", "DE"), ("NL", "BE"), ("NL", "UK"),
    ("BE", "FR"), ("BE", "NL"), ("BE", "LU"), ("LU", "FR"), ("LU", "BE"), ("LU", "DE"),
    ("PL", "DE"), ("PL", "CZ"), ("PL", "SK"), ("PL", "LT"), ("CZ", "DE"), ("CZ", "AT"), ("CZ", "PL"), ("CZ", "SK"),
    ("SK", "CZ"), ("SK", "AT"), ("SK", "HU"), ("SK", "PL"), ("HU", "AT"), ("HU", "SK"), ("HU", "RO"), ("HU", "HR"), ("HU", "SI"),
    ("SI", "AT"), ("SI", "IT"), ("SI", "HR"), ("SI", "HU"), ("HR", "SI"), ("HR", "HU"), ("HR", "IT"),
    ("RO", "HU"), ("RO", "BG"), ("BG", "RO"), ("BG", "GR"), ("GR", "IT"), ("GR", "BG"),
    ("SE", "DE"), ("SE", "DK"), ("SE", "FI"), ("SE", "PL"), ("DK", "DE"), ("DK", "SE"), ("FI", "SE"), ("FI", "EE"),
    ("EE", "FI"), ("EE", "LV"), ("LV", "EE"), ("LV", "LT"), ("LT", "LV"), ("LT", "PL"), ("LT", "EE"),
    ("UK", "FR"), ("UK", "NL"), ("UK", "IE"), ("IE", "UK"), ("PT", "ES"),
  )

  // 左图：2019 年 4 月
  net(5, 20, [April 2019], nodes, edges, [Density: 0.2], [0.11], [0.21], [0.06], [0.12], [0.68])
  // 右图：2020 年 4 月（连线更稀疏）
  net(650, 20, [April 2020], nodes, edges.slice(0, 68), [Density: 0.19], [0.06], [0.12], [0.07], [0.10], [0.67])
})
