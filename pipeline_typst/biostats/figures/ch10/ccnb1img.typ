#import "../_vec_common.typ": *
// CCNB1 相关性网络：绿色背景，基因节点（白底标签与彩色圆）与黑色连边
#fig(949, 845, 11.5 / 949, P => {
  draw.rect(P(0, 0), P(949, 845), fill: rgb("#4a6741"), stroke: none)
  let genes = (
    ("FOXM1", 130, 100), ("SHCBP1", 300, 75), ("NCAPH", 350, 75), ("MELK", 450, 70), ("KIF4A", 420, 170),
    ("CDK1", 320, 200), ("RACGAP1", 300, 140), ("NDC80", 390, 115), ("BIRC5", 470, 240), ("UBE2C", 250, 185),
    ("CENPK", 450, 260), ("TRIP13", 580, 340), ("DEPDC1", 560, 300), ("TYMS", 590, 250), ("CKS2", 190, 370),
    ("TK1", 230, 300), ("CDCA5", 280, 290), ("AURKA", 300, 360), ("CCNB1", 360, 390), ("TOP2A", 420, 390),
    ("BUB1", 460, 330), ("KIF20A", 500, 290), ("NUSAP1", 490, 360), ("BUB1B", 440, 420), ("RRM2", 500, 400),
    ("KIF11", 600, 400), ("CDCA8", 550, 450), ("DIAPH3", 440, 500), ("KIF23", 520, 500), ("GNAI2", 620, 450),
    ("PRC1", 660, 500), ("CKAP2", 560, 560), ("RAD51AP1", 420, 560), ("MAD2L1", 470, 600), ("MKI67", 560, 650),
    ("CDC20", 650, 560), ("PLK1", 620, 350), ("TPX2", 390, 450), ("HMMR", 330, 480), ("CENPF", 600, 400),
    ("CDCA3", 200, 500), ("CCNA2", 310, 420), ("KIF14", 470, 190), ("KIF15", 550, 190), ("MCM2", 310, 115),
  )
  // 连边：按邻近性连接
  for i in range(genes.len()) {
    for j in range(i + 1, genes.len()) {
      let a = genes.at(i)
      let b = genes.at(j)
      let dx = a.at(1) - b.at(1)
      let dy = a.at(2) - b.at(2)
      let d = calc.sqrt(dx * dx + dy * dy)
      if d < 235 and calc.rem(i * 5 + j * 3, 4) != 0 {
        draw.line(P(a.at(1), a.at(2)), P(b.at(1), b.at(2)), stroke: (paint: rgb("#151515"), thickness: 1.3pt))
      }
    }
  }
  let pal = (rgb("#c62828"), rgb("#2e7d32"), rgb("#1565c0"), rgb("#f9a825"), rgb("#6d4c41"), rgb("#ad1457"), rgb("#455a64"), rgb("#00838f"))
  for (k, (s, x, y)) in genes.enumerate() {
    let c = pal.at(calc.rem(k, 8))
    draw.circle(P(x, y), radius: 15pt, fill: if calc.rem(k, 3) == 0 { c.transparentize(20%) } else { rgb("#d9d9d9") }, stroke: black)
    // 标签白底再写文字
    let w = s.len() * 5.6 + 8
    draw.rect(P(x - w / 2, y - 7), P(x + w / 2, y + 6), fill: rgb("#f4f4f4"), stroke: none)
    t(P, x, y - 5, s, size: 7.2pt, anchor: "center")
  }
})
