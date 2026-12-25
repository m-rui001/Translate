// 图 6.1 按竞争性与排他性划分的四类物品与服务
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 286
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#7d7d7d")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 列标题
  txt(398, 28, [需求具有*竞争性*], size: fs(23), weight: "bold", anchor: "north-west")
  txt(398, 54, [（如果一人使用，会排挤其他使用者）], size: fs(21), anchor: "north-west")
  txt(704, 28, [需求具有*非竞争性*], size: fs(23), weight: "bold", anchor: "north-west")
  txt(704, 54, [（如果一人使用，其他人也可使用）], size: fs(21), anchor: "north-west")
  // 行标题
  txt(28, 104, [供给具有*排他性*], size: fs(23), weight: "bold", anchor: "north-west")
  txt(28, 130, [（提供者控制谁可以使用）], size: fs(21), anchor: "north-west")
  txt(28, 192, [供给具有*非排他性*], size: fs(23), weight: "bold", anchor: "north-west")
  txt(28, 218, [（一旦提供，任何人都可使用）], size: fs(21), anchor: "north-west")
  // 表格线
  ln((398, 112), (1000, 112), col: ink, t: 2.0pt)
  ln((398, 176), (1000, 176), col: ink, t: 2.0pt)
  ln((398, 242), (1000, 242), col: ink, t: 2.0pt)
  ln((398, 112), (398, 242), col: ink, t: 2.0pt)
  ln((700, 112), (700, 242), col: ink, t: 2.0pt)
  ln((1000, 112), (1000, 242), col: ink, t: 2.0pt)
  // 四个格子
  txt(408, 122, [*私人物品与服务* \ *例如食物与燃料*], size: fs(22), fill: soft, style: "italic", anchor: "north-west")
  txt(710, 122, [*俱乐部商品与服务* \ *例如软件与内容*], size: fs(22), fill: soft, style: "italic", anchor: "north-west")
  txt(408, 186, [*共有财产* \ *例如公共道路*], size: fs(22), fill: soft, style: "italic", anchor: "north-west")
  txt(710, 186, [*公共物品与服务* \ *例如气候与空气质量*], size: fs(22), fill: soft, style: "italic", anchor: "north-west")
})
