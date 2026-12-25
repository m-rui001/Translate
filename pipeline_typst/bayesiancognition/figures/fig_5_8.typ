// 图 5.8 —— 八主题模型中每个主题概率最高的词（原图 1040×354）
#import "_kit.typ": *
#let W = 1040
#let H = 354
#let K = kit(W, H, wcm: 14.0)
#let (txt, ln) = (K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let topics = (
      ("溪流","河流","河岸","金融","保护区","联邦","FLOW","水","河岸","河流"),
      ("血液","红色","细胞","白色","血红蛋白","氧气","心脏","VEIN","ARTERY","PLASMA"),
      ("溪流","FLOW","小河","小溪","水","河流","河岸","流动","河流","水"),
      ("采矿","数据","溪流","采矿","数据","算法","采矿","溪流","数据","溪流"),
      ("河岸","货币","金融","河岸","贷款","信用","货币","储蓄","ACCOUNT","河岸"),
      ("采矿","MINERAL","COAL","IRON","ORE","SHAFT","MINE","MINER","GOLD","存款"),
      ("水","溪流","河流","FLOW","水","河岸","FLOW","当前","RAPIDS","FALLS"),
      ("数据","溪流","采矿","数据","FLOW","溪流","数据","ANALYSIS","溪流","采矿")
    )
    for (c, rows) in topics.enumerate() {
      let x = 48 + c * 125
      for (r, w) in rows.enumerate() {
        let yy = 34 + r * 31
        let bold = r == 0 or r == 9
        txt(x, yy, w, size: 8pt, weight: if bold { "bold" } else { "regular" })
      }
    }
    // 分隔下横线
    ln((40, 286), (1000, 286), stroke: st(ink, 0.8pt))
  })
}
