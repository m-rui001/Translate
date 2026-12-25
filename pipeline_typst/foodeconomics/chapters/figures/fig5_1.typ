// 图 5.1 食品供应链的“沙漏”：少数投入品企业、众多农户、少数加工企业、众多消费者
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 929
#let H = 494
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#8f8f8f")

#let striped(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e9e9e9"), stroke: (paint: rgb("#a8a8a8"), thickness: 1.4pt))
  let x = x0 + 5
  while x < x1 { ln((x, y0), (x, y1), col: rgb("#b0b0b0"), t: 1.1pt); x += 6 }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 沙漏外轮廓：连接段（浅灰）
  for seg in (((56, 90), (100, 90), (132, 148), (28, 148)), ((18, 205), (138, 205), (106, 250), (62, 250)), ((62, 300), (106, 300), (132, 342), (30, 342)), ((18, 406), (138, 406), (148, 474), (20, 474))) {
    pl(((seg.at(0)), seg.at(1), seg.at(2), seg.at(3)), fill: rgb("#f4f4f4"), close: true, stroke: rgb("#9a9a9a"))
  }
  // 四个条纹块
  striped(56, 16, 100, 90)
  striped(18, 148, 138, 205)
  striped(62, 250, 106, 300)
  striped(18, 342, 138, 406)
  striped(20, 406, 148, 474)
  // 文字标签
  txt(118, 30, [投入品供应企业很少], size: fs(31), anchor: "north-west")
  txt(146, 68, [示例：先正达、陶氏、拜耳（种子）；雅苒、OCI（肥料）], size: fs(22), fill: soft, anchor: "north-west")
  txt(170, 180, [许多农户], size: fs(31), anchor: "north-west")
  txt(172, 254, [示例：嘉吉、ADM（粮食）、JBS-Swift、泰森、史密斯菲尔德（肉类）], size: fs(22), fill: soft, anchor: "north-west")
  txt(118, 292, [食品营销/加工企业很少], size: fs(31), anchor: "north-west")
  txt(170, 328, [示例：康尼格拉、联合利华（食品）；帝斯曼、味之素（配料）], size: fs(22), fill: soft, anchor: "north-west")
  txt(172, 418, [许多消费者家庭], size: fs(31), anchor: "north-west")
})
