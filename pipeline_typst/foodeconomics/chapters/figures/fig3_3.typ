// 图 3.3 沿供给曲线的移动与资源退化、新技术引起的整条曲线移动
// 原图 924×647；按像素坐标绘制三条供给线与价格变动虚线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 924
#let H = 647
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(25, 18, [价格变化引起沿供给曲线移动。 \ 自然资源减少时整条曲线左移，采用新技术时右移], size: fs(24), anchor: "north-west")

  // ---- 坐标轴 ----
  txt(20, 195, [X 的价格 \ (\$/kg)], size: fs(24), anchor: "north-west")
  ln((145, 225), (145, 555), col: ink, t: 2.8pt)
  ln((145, 555), (545, 555), col: ink, t: 2.8pt)
  txt(125, 300, [2], size: fs(24))
  txt(125, 435, [1], size: fs(24))
  for (x, t) in ((215, "10"), (305, "20"), (395, "30"), (480, "40")) { txt(x, 570, t, size: fs(24)) }
  txt(370, 592, [X 的数量（吨/年）], size: fs(22))

  // ---- 三条供给曲线 ----
  ln((170, 535), (390, 270), col: soft, t: 2.8pt, dash: (9pt, 7pt))       // 资源退化后
  ln((185, 540), (470, 285), col: ink, t: 3.2pt)                           // 当前
  ln((195, 540), (520, 300), col: soft, t: 3.2pt)                          // 新技术后
  // 价格线
  ln((230, 300), (520, 300), col: soft, t: 2.0pt, dash: (2pt, 4pt))
  ln((200, 435), (450, 435), col: soft, t: 2.0pt, dash: (2pt, 4pt))

  // ---- 观测点 ----
  for p in ((258, 432), (385, 300)) { circle(p.at(0), p.at(1), 11, fill: white, stroke: (paint: soft, thickness: 3pt)) }
  dot(310, 435, r: 11, fill: ink)
  dot(460, 300, r: 11, fill: ink)
  dot(372, 432, r: 11, fill: soft)
  dot(515, 300, r: 11, fill: soft)

  // ---- 箭头 ----
  arr((530, 262), (618, 272), col: soft, t: 3.0pt, scale: 0.55)
  arr((470, 262), (432, 252), col: soft, t: 3.0pt, scale: 0.55)
  arr((505, 342), (398, 420), col: ink, t: 3.0pt, scale: 0.55)
  arr((390, 448), (505, 432), col: ink, t: 3.0pt, scale: 0.55)

  // ---- 文字 ----
  txt(290, 188, [资源耗减 \ （例如各价格下 \ 减少 20%）], size: fs(22), fill: soft, anchor: "north-west")
  txt(615, 188, [新技术 \ （例如各价格下 \ 增加 20%）], size: fs(22), anchor: "north-west")
  txt(545, 382, [价格变化引起 \ 沿各曲线 \ 移动], size: fs(23), anchor: "north-west")
})
