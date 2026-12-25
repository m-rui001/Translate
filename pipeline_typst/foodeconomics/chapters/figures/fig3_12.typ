// 图 3.12 收入弹性：按支出份额变化对商品分类
// 原图比例按 1150×606 量取；左侧需求移动图与右侧定义。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1150
#let H = 606
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(18, 14, [收入弹性是价格每变动 1% 时消费量变动的百分比], size: fs(23), anchor: "north-west")
  txt(35, 70, [消费者收入或购买力的变化可能使需求曲线左移或右移], size: fs(22), fill: soft, anchor: "north-west")
  txt(35, 96, [弹性以百分比表示，因此单位相消以便比较：e = %ΔQ / %Δ收入], size: fs(22), anchor: "north-west")
  txt(35, 122, [对某些商品，收入上升会降低消费，因此 e 可正可负], size: fs(22), fill: soft, anchor: "north-west")

  // ============ 左：收入提高引起的需求移动 ============
  txt(100, 184, [收入提高 \ 可能推动的需求移动], size: fs(21), fill: soft, anchor: "north-west")
  txt(30, 244, [价格 \ (\$/kg)], size: fs(21), anchor: "north-west")
  ln((102, 270), (102, 495), col: ink, t: 2.8pt)
  ln((102, 495), (365, 495), col: ink, t: 2.8pt)
  ln((120, 290), (190, 460), col: ink, t: 3.0pt)                          // D''（劣等品）
  ln((145, 280), (255, 475), col: ink, t: 3.0pt)                          // D（正常品）
  ln((185, 270), (290, 480), col: soft, t: 3.0pt, dash: (8pt, 6pt))        // D'（奢侈品）
  ln((245, 310), (355, 465), col: ink, t: 3.0pt, dash: (3pt, 4pt))         // D'''（需求下降）
  // 价格水平线与交点
  ln((78, 340), (350, 340), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  for x in (158, 195, 220, 278) { ln((x, 340), (x, 495), col: soft, t: 2.0pt, dash: (2pt, 4pt)) }
  circle(158, 340, 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(195, 340, r: 11, fill: ink)
  circle(220, 340, 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  circle(278, 340, 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  txt(68, 332, [P], size: fs(21))
  txt(106, 262, [D''], size: fs(21))
  txt(148, 254, [D], size: fs(21))
  txt(180, 248, [D'], size: fs(21))
  txt(246, 256, [D'''], size: fs(21))
  txt(150, 504, [$Q''$], size: fs(21))
  txt(204, 504, [Q], size: fs(21))
  txt(228, 504, [$Q'$], size: fs(21))
  txt(318, 504, [$Q'''$], size: fs(21))
  txt(115, 524, [低档 \ 商品], size: fs(18), fill: soft, anchor: "north-west")
  txt(212, 524, [正常 \ 商品], size: fs(18), fill: soft, anchor: "north-west")
  txt(295, 524, [奢侈品], size: fs(18), fill: soft, anchor: "north-west")
  arr((180, 520), (208, 520), col: soft, t: 2.0pt, scale: 0.35)
  arr((252, 520), (288, 520), col: soft, t: 2.0pt, scale: 0.35)

  // ============ 右侧：定义与分类 ============
  txt(415, 184, [收入弹性用于按商品在总支出中的份额随收入上升的变化 \ 来划分商品和服务类别：], size: fs(21), weight: "bold", anchor: "north-west")
  txt(430, 228, [“奢侈品”的 e > 1，因需求大幅增加（如 D 到 D’）， \ 所以收入上升时该商品在总支出中的份额上升。], size: fs(21), fill: soft, anchor: "north-west")
  txt(430, 278, [“正常商品”的 0 < e < 1，因需求小幅增加（如 D 到 D''）， \ 所以收入上升时该商品在总支出中的份额下降。], size: fs(21), fill: soft, anchor: "north-west")
  txt(430, 328, [“低档”商品的 e \< 0，因需求减少（如 D 到 D'''）， \ 所以收入上升时该商品支出水平下降。], size: fs(21), fill: soft, anchor: "north-west")
  txt(410, 390, [其他有用定义：], size: fs(21), anchor: "north-west")
  txt(430, 422, [“单位弹性”商品的 e = 1，因此该商品在总支出中的份额保持不变。], size: fs(21), fill: soft, anchor: "north-west")
  txt(430, 474, [“完全收入无弹性”商品的 e = 0， \ 收入变化时数量不变。], size: fs(21), fill: soft, anchor: "north-west")
})
