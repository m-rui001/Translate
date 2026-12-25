// 图 2.5 马里帝国地图（西非，手工 CeTZ 重绘）
// 浅黄色为陆地、蓝色为海洋、绿色为马里帝国范围；标出尼日尔河与主要城市。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 507
#let H = 319
#let width = 15cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "zh", region: "cn", size: 10pt)

#let sea = rgb("#81B5E3")
#let land = rgb("#FBFBEA")
#let green = rgb("#8CBE84")
#let river = rgb("#4A90D9")
#let border = rgb("#9A8B75")
#let city = rgb("#E0392B")

#canvas({
  // 海洋底色
  draw.rect(P(0, 0), P(W, H), fill: sea, stroke: none)
  // 陆地多边形（西非海岸线）
  let coast = (
    (38, 0), (507, 0), (507, 310), (420, 311), (390, 300), (355, 308),
    (320, 300), (290, 308), (255, 300), (220, 290), (190, 284),
    (160, 288), (130, 280), (100, 270), (75, 258), (55, 238),
    (42, 212), (36, 185), (32, 150), (36, 110), (34, 65),
  )
  draw.line(..coast.map(p => P(..p)), close: true, fill: land, stroke: none)

  // 国界（棕褐色细线，仅示意主要分界）
  let borders = (
    ((175, 0), (176, 95)),
    ((298, 0), (295, 60)),
    ((258, 110), (262, 165), (270, 220)),
    ((270, 220), (300, 262), (330, 300)),
    ((330, 300), (332, 265), (360, 240)),
    ((360, 240), (420, 260), (470, 270)),
    ((470, 270), (480, 310)),
    ((80, 205), (120, 230), (160, 265)),
    ((160, 265), (190, 300)),
    ((160, 265), (150, 300)),
    ((42, 150), (100, 145), (150, 160)),
    ((100, 270), (120, 240)),
  )
  for b in borders {
    draw.line(..b.map(p => P(..p)), stroke: (paint: border, thickness: 0.8pt))
  }

  // 马里帝国范围（绿色区域）
  let mali = (
    (20, 90), (120, 78), (240, 84), (330, 76), (344, 94), (318, 108),
    (338, 126), (344, 152), (322, 172), (296, 180), (274, 196),
    (250, 190), (226, 172), (200, 168), (172, 176), (146, 188),
    (122, 202), (96, 216), (72, 212), (50, 190), (30, 158), (22, 120),
  )
  draw.line(..mali.map(p => P(..p)), close: true, fill: green, stroke: (paint: rgb("#5E9F56"), thickness: 0.8pt))

  // 尼日尔河
  let niger = (
    (79, 232), (86, 210), (98, 190), (114, 173), (134, 160), (158, 150),
    (184, 144), (208, 146), (222, 160), (234, 148), (248, 126),
    (262, 106), (278, 90), (293, 92), (306, 106), (318, 118),
    (330, 138), (345, 166), (366, 196), (386, 226), (402, 260),
    (414, 285), (412, 310),
  )
  draw.line(..niger.map(p => P(..p)), stroke: (paint: river, thickness: 2.0pt))

  // 河名
  draw.content(P(380, 172), anchor: "center", text(size: 9.5pt, fill: rgb("#174A7A"))[尼日尔河])

  // 城市红点与名称
  let cities = (
    ("昆比萨利赫", 142, 115, 88, 99, "mid-west"),
    ("廷巴克图", 276, 87, 247, 72, "center"),
    ("加奥", 306, 105, 306, 91, "center"),
    ("杰内", 224, 164, 224, 177, "center"),
  )
  for (name, cx, cy, lx, ly, anc) in cities {
    draw.circle(P(cx, cy), radius: 2.6 * u, fill: city, stroke: none)
    draw.content(P(lx, ly), anchor: anc, text(size: 11pt, fill: rgb("#111111"))[#name])
  }
  // 国名标题
  draw.content(P(160, 130), anchor: "center", text(size: 16pt, fill: rgb("#111111"))[马里帝国])
})
