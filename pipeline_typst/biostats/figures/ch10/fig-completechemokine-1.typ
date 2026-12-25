#import "../_vec_common.typ": *
// 趋化因子完整网络：灰色背景，基因名圆角标签，橙色节点与黑色连线
#fig(640, 480, 11.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 480), fill: rgb("#ebebeb"), stroke: none)
  let nd = (
    ("RACGAP1", 55, 110), ("KIF23", 65, 135), ("SMC3", 145, 55), ("CENPK", 205, 60), ("AP3B1", 268, 40),
    ("CCL19", 350, 30), ("CXCL13", 415, 35), ("CXCR5", 475, 50), ("CXCR3", 380, 62), ("CLTC", 310, 55),
    ("THBD", 510, 95), ("PF4", 505, 125), ("CCR7", 430, 105), ("EED", 335, 85), ("RBBP4", 265, 92),
    ("LIN9", 180, 100), ("SMC2", 150, 140), ("RB1", 240, 135), ("SMARCA1", 310, 118), ("ITGA4", 400, 128),
    ("SRGN", 470, 130), ("SMARCE1", 130, 170), ("PSMA1", 100, 205), ("HSPA8", 200, 195), ("EZH2", 285, 165),
    ("RUNX2", 345, 185), ("CD44", 375, 162), ("MMP7", 465, 150), ("TCERG1", 110, 245), ("DHX9", 250, 220),
    ("HMMR", 385, 195), ("MBP", 480, 180), ("HNRNPA1", 190, 245), ("BARD1", 320, 230), ("CDK12", 520, 205),
    ("LUC7L3", 275, 265), ("STK4", 490, 240),
  )
  let idx = (:)
  for (i, n) in nd.enumerate() { idx.insert(n.at(0), i) }
  let edges = (("EED", "THBD"), ("EED", "CCR7"), ("EED", "CXCR3"), ("EED", "CLTC"), ("THBD", "CXCR5"), ("THBD", "CCR7"),
    ("CXCR5", "CXCL13"), ("CCR7", "CCL19"), ("CCR7", "CXCR3"), ("CXCR3", "CXCL13"), ("CLTC", "CCL19"),
    ("RACGAP1", "KIF23"), ("KIF23", "LIN9"), ("LIN9", "RB1"), ("RBBP4", "RB1"), ("RBBP4", "SMC2"), ("RB1", "SMARCA1"),
    ("RB1", "EZH2"), ("SMARCA1", "ITGA4"), ("SMARCA1", "SMARCE1"), ("SMARCA1", "EZH2"), ("ITGA4", "CD44"),
    ("ITGA4", "RUNX2"), ("CD44", "RUNX2"), ("CD44", "MMP7"), ("CD44", "MBP"), ("MMP7", "MBP"), ("MBP", "CDK12"),
    ("CDK12", "STK4"), ("SMARCE1", "HSPA8"), ("PSMA1", "TCERG1"), ("HSPA8", "EZH2"), ("DHX9", "EZH2"), ("DHX9", "BARD1"),
    ("RUNX2", "HMMR"), ("RUNX2", "BARD1"), ("HNRNPA1", "LUC7L3"), ("BARD1", "HMMR"), ("EZH2", "RUNX2"), ("SRGN", "CD44"),
    ("CXCR3", "CXCR5"), ("CXCR5", "CCR7"), ("CCR7", "SRGN"), ("ITGA4", "SRGN"), ("SMARCE1", "RB1"), ("CENPK", "LIN9"))
  for (a, b) in edges {
    let na = nd.at(idx.at(a))
    let nb = nd.at(idx.at(b))
    draw.line(P(na.at(1), na.at(2)), P(nb.at(1), nb.at(2)), stroke: (paint: black, thickness: 1.5pt))
  }
  for (s, x, y) in nd {
    // 先画橙色节点，再叠白色圆角标签
    draw.circle(P(x, y), radius: 3.5pt, fill: rgb("#f5a623"), stroke: none)
    let w = s.len() * 5.2 + 8
    draw.rect(P(x - w / 2, y - 19), P(x + w / 2, y - 2), fill: white, stroke: (paint: rgb("#3b2a6a"), thickness: 0.9pt), radius: 3pt)
    t(P, x, y - 11, s, size: 7.2pt, fill: rgb("#3b2a6a"), anchor: "center")
  }
})
