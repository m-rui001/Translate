// 图 17.3 财务比率的类别（五类比率及示例）
#import "../cf_common.typ": *

#fig(685, 208, {
  let cats = (
    ("盈利能力比率", rgb("#3f9bb5"), rgb("#cfe2ee"), ("EBIT 利润率", "毛利率", "总资产收益率（ROA）", "净资产收益率（ROE）", "等")),
    ("流动性比率", rgb("#2e9b6a"), rgb("#d6ead9"), ("流动比率", "速动比率", "利息保障倍数", "等")),
    ("杠杆比率", rgb("#4aa85c"), rgb("#dcefd9"), ("资产负债率", "产权比率", "等")),
    ("效率比率", rgb("#a9d046"), rgb("#eef5d1"), ("资产周转率", "存货周转率", "等")),
    ("估值比率", rgb("#ef8f3c"), rgb("#fbe1d0"), ("市盈率", "市净率", "等")),
  )
  let xs = (2, 140, 276, 412, 548)
  let ws = (132, 130, 130, 130, 135)
  for i in range(5) {
    let (title, hcol, bcol, items) = cats.at(i)
    let x = xs.at(i)
    let w = ws.at(i)
    rect(x, 2, w, 40, fill: hcol, stroke: none)
    tb(x + w / 2, 22, w - 6, title, size: 11, fill: white)
    rect(x, 42, w, 164, fill: bcol, stroke: none)
    let y = 48
    for it in items {
      tb(x + 6, y, w - 10, "• " + it, size: 10, anchor: "north", al: left)
      y += 25
    }
  }
})
