// 图 I.1 摩擦电序（Triboelectric series）：由正（Positive，红）到负（Negative，蓝）
#import "./_kit.typ": *
#fig(125, 621, 7.0, u => {
  let items = (
    "空气", "人体皮肤", "石棉", "玻璃", "云母", "人发", "尼龙",
    "羊毛", "毛皮", "铅", "丝绸", "铝", "纸", "棉", "木头", "钢",
    "封蜡", "硬质橡胶", "聚酯薄膜", "环氧玻璃", "镍、铜",
    "黄铜、银", "黄金、铂金", "聚苯乙烯（PS）", "亚克力", "聚酯纤维",
    "赛璐珞", "奥伦", "聚氨酯（PU）", "聚乙烯（PE）", "聚丙烯（PP）",
    "聚氯乙烯 (PVC)", "硅", "聚四氟乙烯",
  )
  txt(u, 62, 12, "积极", size: 7pt, fill: rgb("#c0392b"))
  for (i, name) in items.enumerate() {
    // 由红渐变到蓝
    let t = i / (items.len() - 1)
    let col = rgb(int(192 + (30 - 192) * t), int(57 + (62 - 57) * t), int(43 + (139 - 43) * t))
    txt(u, 62, 26 + i * 16.1, name, size: 6.6pt, fill: col)
  }
  txt(u, 62, 608, "阴性", size: 7pt, fill: rgb("#1f4e9c"))
})
