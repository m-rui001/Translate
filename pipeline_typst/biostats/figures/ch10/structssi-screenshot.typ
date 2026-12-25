#import "../_vec_common.typ": *
// StructSSI 树状图：灰色弧形分支、彩色节点、右侧 GCAA 叶标签
#fig(608, 540, 11.5 / 608, P => {
  draw.rect(P(0, 0), P(608, 540), fill: white, stroke: none)
  let grey = (paint: rgb("#a0a0a0"), thickness: 1.4pt)
  // 左侧主干与弧形分枝（二次贝塞尔近似）
  let curve(pts) = {
    let out = ()
    for (i, p) in pts.enumerate() { out.push(P(p.at(0), p.at(1))) }
    draw.line(..out, stroke: grey)
  }
  // 主干
  curve(((20, 70), (60, 120), (120, 140), (170, 130), (200, 90)))
  curve(((60, 120), (140, 230), (250, 260), (330, 260)))
  curve(((110, 40), (160, 80), (200, 90)))
  curve(((20, 130), (90, 170), (160, 240), (240, 300), (300, 400)))
  curve(((160, 240), (180, 100), (210, 50)))
  curve(((60, 470), (170, 470), (260, 430), (330, 420)))
  curve(((40, 520), (180, 520), (250, 500), (330, 480)))
  curve(((80, 250), (100, 240), (120, 250)))
  curve(((100, 380), (140, 340), (160, 340)))
  curve(((160, 330), (200, 280), (260, 260)))
  curve(((180, 430), (220, 420), (260, 420)))
  curve(((240, 480), (280, 470), (330, 460)))
  // 弧线
  curve(((280, 70), (320, 70), (330, 60)))
  curve(((200, 130), (260, 150), (340, 160)))
  curve(((210, 210), (280, 220), (350, 220)))
  curve(((330, 290), (360, 290), (380, 280)))
  curve(((270, 310), (320, 330), (360, 330)))
  // 节点
  let dot(x, y, c) = draw.circle(P(x, y), radius: 4.2pt, fill: c, stroke: none)
  dot(25, 130, rgb("#e050e0")); dot(120, 100, rgb("#7a4fd0")); dot(160, 40, rgb("#8a5ad0"))
  dot(200, 90, rgb("#8a5ad0")); dot(230, 120, rgb("#7a4fd0")); dot(280, 70, rgb("#4a6fd0"))
  dot(300, 140, rgb("#e050e0")); dot(260, 160, rgb("#4a6fd0")); dot(240, 190, rgb("#4a6fd0"))
  dot(180, 250, rgb("#4a6fd0")); dot(200, 280, rgb("#4a6fd0")); dot(260, 290, rgb("#4a6fd0"))
  dot(150, 300, rgb("#e050e0")); dot(140, 340, rgb("#7a4fd0")); dot(160, 340, rgb("#4a6fd0"))
  dot(260, 330, rgb("#e050e0")); dot(300, 320, rgb("#4a6fd0")); dot(330, 300, rgb("#4a6fd0"))
  dot(360, 340, rgb("#4a6fd0")); dot(330, 390, rgb("#4a6fd0")); dot(300, 400, rgb("#4a6fd0"))
  dot(260, 420, rgb("#7a4fd0")); dot(280, 450, rgb("#4a6fd0")); dot(240, 480, rgb("#7a4fd0"))
  // 右侧叶标签（GCAA.G.xxx）
  let labs = ("GCAA.G.142", "GCAA.G.55", "GCAA.G.242", "GCAA.G.66", "GCAA.G.72", "GCAA.G.43", "GCAA.G.68",
    "GCAA.G.69", "GCAA.G.31", "GCAA.G.79", "GCAA.G.144", "GCAA.G.79", "GCAA.G.45", "GCAA.G.16", "GCAA.G.16",
    "GCAA.G.111", "GCAA.G.108", "GCAA.G.221", "GCAA.G.173", "GCAA.G.56", "GCAA.G.18", "GCAA.G.17", "GCAA.G.36",
    "GCAA.G.95", "GCAA.G.98", "GCAA.G.22", "GCAA.G.23", "GCAA.G.42", "GCAA.G.7", "GCAA.G.146", "GCAA.G.103",
    "GCAA.G.190", "GCAA.G.100", "GCAA.G.80", "GCAA.G.47", "GCAA.G.48", "GCAA.G.38", "GCAA.G.148", "GCAA.G.174")
  for (i, s) in labs.enumerate() {
    let y = 14 + i * 13.6
    draw.circle(P(345, y), radius: 3.6pt, fill: if i < 12 { rgb("#7a4fd0") } else if i < 29 { rgb("#4a6fd0") } else { rgb("#7a7a7a") }, stroke: none)
    t(P, 356, y + 4, s, size: 6.2pt, fill: if i < 12 { rgb("#4a6fd0") } else { rgb("#444444") })
  }
  t(P, 356, 232, [GCAAG.33: 0.02952], size: 8pt, fill: rgb("#1a2a8a"))
})
