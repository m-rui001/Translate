// 图 4.9 比较优势：社会与单个农场从贸易中获益（三种生产率）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 610
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 6, [“Comparative advantage” is the value of producing each thing, relative to other options. \ The level and shape of farmers’ production possibilities determines their country’s supply curves \ In this diagram, shifting from PPF to PPF’ and from S to S’ is a loss of absolute advantage that retains comparative advantage in selling X, whereas shifting to PPF’’ and S’’ is a switch in comparative advantage towards buying X. \ Lower PPFs imply lower farm income; in this diagram we hold the demand curve and consumption of X constant for simplicity, to show links between gains from trade in the market and the PPFs or indifference curves for individuals.], size: fs(20), anchor: "north-west")

  // ============ 左：社会市场 ============
  txt(195, 192, [社会在三种生产率水平、三条供给曲线下的 \ 贸易收益], size: fs(22), anchor: "north-west")
  txt(68, 198, [X 与其他人 \ 贸易的价格 \ （例如 \$/磅）], size: fs(21), anchor: "north-west")
  ln((190, 205), (190, 545), col: ink, t: 3pt)
  ln((190, 545), (480, 545), col: ink, t: 3pt)
  txt(240, 562, [本国 X 数量 \ （例如百万吨/年）], size: fs(22), anchor: "north-west")
  // 需求与三条供给
  ln((275, 280), (355, 490), col: ink, t: 3pt)
  ln((215, 430), (320, 280), col: gray, t: 3pt, dash: (2pt, 5pt))
  ln((285, 265), (365, 480), col: gray, t: 3pt, dash: (10pt, 7pt))
  ln((360, 280), (450, 480), col: gray, t: 3pt)
  ln((165, 382), (420, 382), col: ink, t: 3pt)
  dot(400, 382, r: 11, fill: g8)
  rect(337, 374, 353, 390, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  rect(241, 374, 257, 390, fill: white, stroke: (paint: gray, thickness: 2.6pt))
  txt(422, 370, [A], size: fs(22), weight: "bold")
  txt(343, 344, [B], size: fs(22), weight: "bold")
  txt(224, 360, [C], size: fs(22), weight: "bold")
  txt(268, 296, [D=WTP], size: fs(21), anchor: "north-west")
  txt(310, 255, [S''=MC''], size: fs(21), anchor: "north-west")
  txt(375, 265, [[S'=MC']], size: fs(21), fill: gray, anchor: "north-west")
  txt(425, 276, [S=MC], size: fs(21), fill: gray, anchor: "north-west")
  arr((385, 350), (385, 292), col: gray, t: 2.6pt, scale: 0.45)
  arr((330, 360), (330, 304), col: gray, t: 2.6pt, scale: 0.45)

  // ============ 右：单个农场的 PPF ============
  txt(840, 198, [单个农户在三种生产率水平下的 \ 贸易收益], size: fs(22), anchor: "north-west")
  txt(600, 198, [所有其他物品 \ 的数量], size: fs(21), anchor: "north-west")
  ln((680, 210), (680, 545), col: ink, t: 3pt)
  ln((680, 545), (1035, 545), col: ink, t: 3pt)
  txt(880, 566, [单个农场的 X 数量 \ （例如吨/年）], size: fs(22), anchor: "north-west")
  // 三条 PPF
  curve(((680, 220), (745, 232), (795, 255), (825, 300), (845, 370), (858, 460), (862, 538)), col: gray, t: 3.4pt)
  curve(((680, 220), (715, 270), (742, 340), (760, 420), (772, 500), (775, 538)), col: gray, t: 3.2pt, dash: (9pt, 7pt))
  curve(((680, 232), (693, 300), (702, 380), (708, 460), (710, 538)), col: gray, t: 3.0pt, dash: (2pt, 5pt))
  // 无差异曲线（黑）与切线
  curve(((830, 190), (845, 225), (870, 255), (905, 285), (940, 325)), col: ink, t: 3.0pt)
  curve(((775, 200), (805, 255), (835, 300), (870, 320), (900, 365)), col: ink, t: 3.0pt)
  curve(((730, 240), (785, 320), (830, 345), (880, 360), (905, 400)), col: ink, t: 3.0pt)
  ln((760, 230), (900, 430), col: ink, t: 2.6pt)
  ln((800, 200), (930, 380), col: ink, t: 2.6pt)
  ln((850, 175), (990, 340), col: ink, t: 2.6pt)
  dot(850, 222, r: 10, fill: ink)
  circle(742, 270, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  dot(840, 340, r: 10, fill: ink)
  dot(905, 368, r: 10, fill: g8)
  txt(725, 260, [c], size: fs(22), weight: "bold")
  txt(792, 332, [b], size: fs(22), weight: "bold")
  txt(900, 356, [a], size: fs(22), weight: "bold")
  txt(745, 512, [[PPF'']], size: fs(21), anchor: "north-west")
  txt(808, 500, [[PPF']], size: fs(21), fill: gray, anchor: "north-west")
  txt(860, 500, [PPF], size: fs(21), fill: gray, anchor: "north-west")
})
