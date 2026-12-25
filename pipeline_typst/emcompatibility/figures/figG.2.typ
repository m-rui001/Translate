// 图 G.2 六层 PCB 叠层结构（阻焊层、铜层、Prepreg、Core）
#import "./_kit.typ": *
#fig(536, 256, 12.5, u => {
  let blue = rgb("#2f6fb5")
  let gray = rgb("#8c8c8c")
  // 叠层条目：名称与颜色
  let layers = (
    ("阻焊掩模", gray),
    ("铜层 1（顶部）", blue),
    ("预浸料", blue),
    ("铜层2", gray),
    ("核心", blue),
    ("铜层3", gray),
    ("预浸料", blue),
    ("铜层4", gray),
    ("核心", blue),
    ("铜层5", gray),
    ("预浸料", blue),
    ("铜层6（底部）", gray),
    ("阻焊掩模", gray),
  )
  let y0 = 14.0
  let h = 16.0
  for (i, l) in layers.enumerate() {
    let y = y0 + i * h
    rect(u, 14, y, 524, y + h, fill: l.at(1), stroke: none)
    txt(u, 269, y + h / 2, l.at(0), size: 7pt, fill: white)
  }
  txt(u, 14, 246, "© 2019 EMC 研究院", size: 5.5pt, anchor: "left")
})
