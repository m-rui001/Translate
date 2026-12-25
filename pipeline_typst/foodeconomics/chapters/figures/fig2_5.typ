// 图 2.5 吃太少没乐趣、吃太多反成负担（左侧与右侧原图均有裁切）
// 原图 568×481；按像素坐标绘制预算线和无差异曲线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 568
#let H = 481
#let wcm = 13.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左侧被裁切的纵轴标题 ----
  txt(-2, 15, [ity o \ er \ )], size: fs(18), anchor: "north-west")

  // ---- 顶部说明 ----
  txt(170, 8, [只吃一点没意思：如果价格过高， \ 不吃反而比只吃一点更好。], size: fs(19), weight: "bold", anchor: "north-west")

  // ---- 坐标轴与预算线 ----
  ln((78, 55), (78, 420), col: ink, t: 2.0pt)
  ln((78, 420), (330, 420), col: ink, t: 2.0pt)
  ln((25, 72), (330, 420), col: ink, t: 2.2pt)
  ln((20, 100), (285, 420), col: soft, t: 2.0pt)
  txt(225, 430, [冰淇淋数量 \ （杯/周）], size: fs(18), anchor: "north-west")

  // ---- 灰色构造虚线 ----
  ln((35, 60), (75, 110), col: soft, t: 1.4pt, dash: (2pt, 4pt))
  ln((60, 245), (185, 325), col: soft, t: 1.4pt, dash: (2pt, 4pt))
  ln((95, 235), (260, 285), col: soft, t: 1.4pt, dash: (2pt, 4pt))
  // 灰色虚线无差异曲线
  curve(((35, 52), (72, 78), (88, 130), (112, 205), (150, 255), (205, 283), (260, 285)), col: soft, t: 1.6pt, dash: (4pt, 4pt))

  // ---- 黑色无差异曲线（先增后减的福祉） ----
  curve(((25, 70), (65, 80), (68, 120), (82, 180), (108, 240), (145, 262), (185, 280), (245, 293), (300, 285), (340, 270)), col: ink, t: 2.6pt)
  curve(((30, 62), (70, 75), (85, 130), (100, 215), (130, 285), (180, 330), (245, 345)), col: ink, t: 2.4pt, dash: (5pt, 4pt))

  // ---- 标记点 ----
  for p in ((48, 65), (48, 90)) {
    circle(p.at(0), p.at(1), 7.5, fill: white, stroke: (paint: ink, thickness: 2.2pt))
  }
  circle(110, 240, 7.5, fill: white, stroke: (paint: ink, thickness: 2.2pt))
  dot(110, 240, r: 4, fill: ink)
  dot(135, 245, r: 7, fill: white, stroke: (paint: soft, thickness: 2pt))
  txt(290, 280, [吃得太多使好东西变成坏东西：价格下降时 \ 食用量达到无差异曲线所限的水平], size: fs(18), anchor: "north-west")

  // ---- 说明文字 ----
  txt(140, 55, [在这些数量下，每多一勺带来*递增*的享受 \ ……直到最终每多一勺带来的福利增量递减], size: fs(18), fill: soft, anchor: "north-west")
  txt(148, 205, [这是无差异曲线上 \ 发生消费的部分], size: fs(18), anchor: "north-west")
})
