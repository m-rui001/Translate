// =====================================================================
// 图 7.20 —— 句子的命题分析（4 个命题 / 8 个命题）
// 原图：figures/7.20.png（760×700 px）
// 上半：罗穆卢斯（4 个命题）及命题关系图；下半：埃及艳后（8 个命题）及命题关系图。
// 中文句子为黑色，命题列表为棕红色，关系箭头与编号为青色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 760
#set page(width: W*1cm, height: 700 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BR = rgb("#B04A30")   // 命题列表棕红
#let CY = rgb("#00D8D8")   // 关系箭头青

// 文本列表：(x, y, 文本, 颜色, 字号)
#let items = (
  (18,126,"1   (罗穆卢斯, 强抢, 女性)",BR,10.5pt),
  (8,159,"2(发现, 罗穆卢斯, 罗马)",BR,10.5pt),
  (18,192,"3  (传说, 罗穆卢斯)",BR,10.5pt),
  (18,226,"4  (萨宾, 女性)",BR,10.5pt),
  (16,398,"1 (因为, α, β)",BR,10.5pt),
  (16,431,"2  α → (跌倒, Cleopatra)",BR,10.5pt),
  (16,464,"3 β → (信任, Cleopatra, 数字)",BR,10.5pt),
  (16,497,"4 (愚蠢, 信任)",BR,10.5pt),
  (16,530,"5 (多变, 数字)",BR,10.5pt),
  (16,563,"6 (政治, 人物)",BR,10.5pt),
  (16,596,"7 (部分, 数字, 世界)",BR,10.5pt),
  (16,629,"8 (罗马, 世界)",BR,10.5pt),
)
// 箭头：(起点, 终点, 标签, 标签坐标)
#let arrows = (
  ((445,187),(520,120),"2",(530,115)),
  ((445,187),(532,190),"3",(542,187)),
  ((445,187),(520,250),"4",(530,245)),
  ((380,527),(452,470),"2",(462,466)),
  ((396,527),(468,527),"3",(476,527)),
  ((486,518),(535,515),"4",(546,515)),
  ((486,536),(532,570),"5",(543,570)),
  ((562,570),(610,570),"6",(620,570)),
  ((478,545),(522,632),"7",(533,632)),
  ((552,632),(612,632),"8",(622,632)),
)

#context canvas({
  draw.rect(P(0, 0), P(760, 700), fill: white, stroke: none)
  // 两段句子（黑色）
  draw.content(P(358, 38), [#"罗穆卢斯，罗马的传奇创始人，耗费了"], anchor: "center")
  draw.content(P(358, 72), [萨宾的妇女（强掠）], anchor: "center")
  draw.content(P(355, 320), [埃及艳后的垮台在于她愚蠢地信任], anchor: "center")
  draw.content(P(355, 355), [罗马世界变化无常的政客。], anchor: "center")
  // 命题列表
  for (x, y, t, col, sz) in items {
    draw.content(P(x, y), text(size: sz, fill: col)[#t], anchor: "west")
  }
  // 青色箭头
  for (a, b, lab, lp) in arrows {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.3pt + CY, mark: (end: "stealth", fill: CY, scale: 0.7))
    draw.content(P(lp.at(0), lp.at(1)), text(fill: CY, size: 11pt)[#lab], anchor: "center")
  }
  // 根编号
  draw.content(P(432, 187), text(fill: CY, size: 11pt)[1], anchor: "center")
  draw.content(P(370, 527), text(fill: CY, size: 11pt)[1], anchor: "center")
})
