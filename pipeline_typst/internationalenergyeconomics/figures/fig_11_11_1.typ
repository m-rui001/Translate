// ============================================================
// 图 11.1：地热能按储层温度分类及对应技术（表格）
// 原图 884×333 px；四列表格
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.03cm, margin: 0pt)
#set text(font: font, size: 7.6pt)
#let W = 884
#let H = 333

#canvas(length: 16cm / 884, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1a1a1a")
  // 外框与行列线
  draw.rect((8, -8), (876, -325), stroke: (paint: rgb("#bfbfbf"), thickness: 1.1pt), fill: none)
  seg(8, 56, 876, 56, col: rgb("#bfbfbf"), w: 1pt)
  seg(8, 160, 876, 160, col: rgb("#bfbfbf"), w: 1pt)
  seg(8, 250, 876, 250, col: rgb("#bfbfbf"), w: 1pt)
  for x in (198, 330, 570) { seg(x, 8, x, 325, col: rgb("#bfbfbf"), w: 1pt) }

  // 表头
  let hd = ((100, "储层温度"), (264, "流体类型"), (450, "应用"), (723, "技术"))
  for (x, s) in hd { txt(x, 32, s, size: 7.8pt, fill: nv, weight: "bold") }

  // 第一行：高温
  txt(100, 112, "高温", size: 7.8pt, fill: nv, weight: "bold")
  txt(100, 132, ">150°C", size: 7.8pt, fill: nv, weight: "bold")
  txt(264, 86, "水、蒸汽", size: 7.6pt, fill: nv, weight: "bold")
  txt(450, 66, "发电", size: 7.4pt, fill: nv, weight: "bold")
  txt(450, 132, "直接供热", size: 7.4pt, fill: nv, weight: "bold")
  txt(586, 64, "▪  干蒸汽轮机", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")
  txt(586, 82, "▪  单/双/三闪蒸", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")
  txt(586, 122, "❖  换热器", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")

  // 第二行：中温
  txt(100, 192, "中温", size: 7.8pt, fill: nv, weight: "bold")
  txt(100, 212, "90-150°C", size: 7.8pt, fill: nv, weight: "bold")
  txt(264, 198, "水", size: 7.6pt, fill: nv, weight: "bold")
  txt(450, 178, "发电", size: 7.4pt, fill: nv, weight: "bold")
  txt(450, 222, "直接供热", size: 7.4pt, fill: nv, weight: "bold")
  txt(586, 170, "▪  双循环", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")
  txt(586, 206, "❖  换热器", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")
  txt(586, 222, "❖  地源热泵", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")

  // 第三行：低温
  txt(100, 274, "低温", size: 7.8pt, fill: nv, weight: "bold")
  txt(100, 294, "<90°C", size: 7.8pt, fill: nv, weight: "bold")
  txt(264, 286, "水", size: 7.6pt, fill: nv, weight: "bold")
  txt(450, 286, "直接供热", size: 7.4pt, fill: nv, weight: "bold")
  txt(586, 266, "❖  换热器", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")
  txt(586, 282, "❖  地源热泵", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")
  txt(586, 298, "❖  直接供热", size: 7.4pt, fill: nv, weight: "bold", anchor: "west")
})
