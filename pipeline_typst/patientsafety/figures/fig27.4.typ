// =====================================================================
// 图 27.4 —— 三种组织结构类型（Hierarchy / Hybrid / Network）
// 原图：fig27.4.png（1246×493 px），原为双栏论文版面裁图：
// 上：层级树、混合型（实线主连接 + 紫色虚线横向连接）、网络；
// 中：信息过滤/细化标签、Primary/Lateral Connections 图例；
// 下：Hierarchy ← Hybrid → Network 与两栏英文原图注（底部第三行被原图裁切）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1246
#let PH = 493
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-node = rgb("#a51c1e")     // 节点深红
#let c-edge = rgb("#b25a68")     // 树边紫红
#let c-lat = rgb("#8064a2")      // 横向虚线紫
#let c-mag = rgb("#d81b9c")      // 信息过滤/细化品红箭头

// 圆形节点
#let node(cx, cy, r) = draw.circle(P(cx, cy), radius: r * u, fill: c-node, stroke: none)
// 直线连接
#let edge(a, b, col: c-edge, thick: 1.1pt, dash: none) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
    stroke: (paint: col, thickness: thick, dash: dash))
}
// 多组连线
#let edges(list, col: c-edge, thick: 1.1pt, dash: none) = {
  for (a, b) in list { edge(a, b, col: col, thick: thick, dash: dash) }
}
// 品红色粗垂直箭头
#let mag-arrow(x, y, dir) = {
  draw.line(P(x, y), P(x, y + 18 * dir), stroke: (paint: c-mag, thickness: 2.6pt))
  draw.line(P(x - 6, y + 10 * dir), P(x, y + 18 * dir), P(x + 6, y + 10 * dir),
    stroke: (paint: c-mag, thickness: 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左侧层级树（Hierarchy） ----------
  node(179, 71, 13)
  for x in (59, 179, 299) { node(x, 152, 12.5) }
  for x in (27, 59, 91, 145, 178, 211, 265, 298, 331) { node(x, 235, 7.5) }
  let leaves = (15, 27, 45, 59, 73, 87, 100, 132, 145, 159, 172, 186, 199, 211, 225, 252, 265, 278, 292, 306, 318, 331, 345)
  for x in leaves { node(x, 284, 4.2) }
  edges((((179, 71), (59, 152)), ((179, 71), (179, 152)), ((179, 71), (299, 152))))
  for (px, xs) in ((59, (27, 59, 91)), (179, (145, 178, 211)), (299, (265, 298, 331))) {
    for x in xs { edge((px, 152), (x, 235)) }
  }
  for x3 in (27, 59, 91, 145, 178, 211, 265, 298, 331) {
    for xl in leaves {
      if calc.abs(xl - x3) <= 15 { edge((x3, 235), (xl, 284), thick: 0.9pt) }
    }
  }
  // 树上的黑色/品红信息流小箭头
  let varr(x, y, col) = {
    draw.line(P(x, y - 8), P(x, y + 8), stroke: (paint: col, thickness: 2pt))
  }
  varr(179, 105, black)
  varr(179, 133, c-mag)
  varr(90, 120, black)
  varr(270, 120, black)
  varr(118, 125, c-mag)
  for (x, y) in ((43, 182), (60, 182), (76, 195), (178, 190), (299, 197)) { varr(x, y, black) }
  varr(120, 182, c-mag)
  varr(265, 190, c-mag)
  varr(325, 198, black)
  for (x, y) in ((15, 255), (37, 255), (50, 255), (70, 255), (83, 255), (145, 255), (170, 255), (204, 255), (215, 255), (288, 255), (300, 255), (338, 255)) {
    varr(x, y, if x in (15, 37, 204, 288) { c-mag } else { black })
  }

  // ---------- 中部混合型树（Hybrid） ----------
  let big = ((596, 66), (506, 123), (681, 123), (592, 151), (774, 164))
  for (x, y) in big { node(x, y, 12.5) }
  let mid = ((449, 194), (506, 194), (578, 215), (465, 234), (616, 232), (677, 225), (748, 221), (528, 257))
  for (x, y) in mid { node(x, y, 7.5) }
  let mleaf = ((423, 248), (442, 259), (457, 293), (484, 296), (497, 296), (516, 292), (542, 295), (569, 295), (596, 270), (630, 270), (667, 267), (703, 268), (735, 273), (765, 252), (805, 279))
  for (x, y) in mleaf { node(x, y, 4.2) }
  let prim = (
    ((596, 66), (506, 123)), ((596, 66), (681, 123)), ((596, 66), (592, 151)),
    ((506, 123), (449, 194)), ((506, 123), (506, 194)), ((506, 123), (592, 151)),
    ((449, 194), (465, 234)), ((449, 194), (423, 248)), ((449, 194), (442, 259)),
    ((465, 234), (457, 293)), ((465, 234), (484, 296)), ((465, 234), (497, 296)),
    ((592, 151), (506, 194)), ((592, 151), (578, 215)), ((592, 151), (616, 232)), ((592, 151), (677, 225)),
    ((578, 215), (528, 257)), ((528, 257), (516, 292)), ((528, 257), (542, 295)), ((528, 257), (569, 295)),
    ((616, 232), (596, 270)), ((616, 232), (630, 270)),
    ((677, 225), (667, 267)), ((677, 225), (703, 268)),
    ((681, 123), (774, 164)), ((681, 123), (748, 221)),
    ((774, 164), (748, 221)), ((774, 164), (735, 273)), ((748, 221), (765, 252)), ((748, 221), (805, 279)),
  )
  edges(prim)
  let lateral = (
    ((506, 123), (774, 164)), ((506, 194), (616, 232)), ((578, 215), (748, 221)),
    ((465, 234), (528, 257)), ((528, 257), (667, 267)), ((630, 270), (735, 273)),
    ((748, 221), (765, 252)), ((449, 194), (506, 194)), ((677, 225), (748, 221)),
  )
  edges(lateral, col: c-lat, thick: 1pt, dash: "dashed")

  // ---------- 右侧网络（Network） ----------
  let rn = ((1071, 24), (973, 53), (1175, 50), (930, 100), (1057, 125), (1207, 134), (945, 160), (1116, 170), (1222, 197), (1147, 206), (972, 235), (1186, 269), (1028, 278))
  for (x, y) in rn { node(x, y, 12.5) }
  let rprim = (
    ((1071, 24), (973, 53)), ((1071, 24), (1175, 50)), ((973, 53), (1057, 125)),
    ((1175, 50), (1207, 134)), ((1057, 125), (972, 235)), ((1057, 125), (1116, 170)),
    ((1116, 170), (1147, 206)), ((1116, 170), (1186, 269)), ((1116, 170), (1028, 278)),
    ((1207, 134), (1222, 197)), ((1222, 197), (1147, 206)), ((1222, 197), (1186, 269)),
    ((1186, 269), (1028, 278)), ((1147, 206), (1186, 269)), ((1147, 206), (1222, 197)),
    ((972, 235), (1028, 278)), ((973, 53), (930, 100)), ((930, 100), (945, 160)),
    ((945, 160), (972, 235)), ((945, 160), (1057, 125)), ((945, 160), (1116, 170)),
  )
  edges(rprim)
  let rlat = (
    ((1071, 24), (1116, 170)), ((973, 53), (1057, 125)), ((1057, 125), (1147, 206)),
    ((1057, 125), (1222, 197)), ((1116, 170), (1207, 134)), ((972, 235), (1147, 206)),
    ((1147, 206), (1028, 278)), ((1071, 24), (1057, 125)), ((930, 100), (1057, 125)),
    ((930, 100), (1116, 170)), ((945, 160), (1028, 278)),
  )
  edges(rlat, col: c-lat, thick: 1pt, dash: "dashed")

  // ---------- 信息过滤 / 信息细化标签 ----------
  mag-arrow(314, 82, -1)
  draw.content(P(328, 87), text(size: 9.4pt)[Information Filtering], anchor: "west")
  mag-arrow(314, 104, 1)
  draw.content(P(328, 119), text(size: 9.4pt)[Information], anchor: "west")
  draw.content(P(328, 142), text(size: 9.4pt)[Detailing], anchor: "west")

  // ---------- 图例 ----------
  draw.line(P(330, 303), P(420, 303), stroke: (paint: c-edge, thickness: 1.4pt))
  draw.content(P(426, 303), text(size: 9.2pt)[Primary Connections], anchor: "west")
  draw.line(P(330, 328), P(420, 328), stroke: (paint: c-lat, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(426, 328), text(size: 9.2pt)[Lateral Connections], anchor: "west")

  // ---------- 底部结构名称与双向箭头 ----------
  draw.content(P(124, 375), text(size: 10.2pt)[Hierarchy], anchor: "center")
  draw.content(P(638, 375), text(size: 10.2pt)[Hybrid], anchor: "center")
  draw.content(P(1140, 375), text(size: 10.2pt)[Network], anchor: "center")
  // 左箭头（指向 Hierarchy）
  draw.line(P(520, 375), P(230, 375), stroke: (paint: rgb("#595959"), thickness: 2.6pt))
  draw.line(P(207, 375), P(236, 366), P(236, 384), fill: rgb("#595959"), stroke: none, close: true)
  // 右箭头（指向 Network）
  draw.line(P(702, 375), P(1000, 375), stroke: (paint: rgb("#595959"), thickness: 2.6pt))
  draw.line(P(1022, 375), P(994, 366), P(994, 384), fill: rgb("#595959"), stroke: none, close: true)

  // ---------- 原图双栏英文图注（底部第三行被原图边缘裁切） ----------
  draw.content(P(10, 419), [#strong[Fig. 27.4]  Three types of organisational structures.], anchor: "west")
  draw.content(P(10, 444), text(size: 8.4pt)[(Reproduced from Yaneer Bar-Yam (2002) Complexity], anchor: "west")
  draw.content(P(10, 483), text(size: 8.4pt)[volume 6, Encyclopedia of Life Support Systems.], anchor: "west")
  draw.content(P(590, 419), text(size: 8.4pt)[plexity profile. Encyclopedia of Life Support Systems.], anchor: "west")
  draw.content(P(590, 444), text(size: 8.4pt)[Oxford, UK: UNESCO Publishers)], anchor: "west")
})
