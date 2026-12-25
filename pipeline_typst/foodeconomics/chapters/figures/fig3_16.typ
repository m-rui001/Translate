// 图 3.16 数量限制（许可证/配额）对餐馆的影响
// 原图比例按 1160×656 量取；左右两幅许可限制图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1160
#let H = 656
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let blue2 = rgb("#2b5f8e")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(25, 14, [数量限制下，市场中弹性较小的一方承受更大价格变化], size: fs(23), anchor: "north-west")
  txt(25, 72, [相对弹性决定谁受许可影响最大], size: fs(24), weight: "bold", anchor: "north-west")
  txt(25, 102, [弹性之和决定每张许可证的价值], size: fs(23), anchor: "north-west")
  txt(155, 162, [餐馆许可（配额或数量限制）的影响], size: fs(24), weight: "bold", anchor: "north-west")

  // ============ 左：富有弹性的需求 ============
  txt(150, 190, [弹性需求], size: fs(22), fill: soft, anchor: "north-west")
  ln((140, 228), (140, 560), col: ink, t: 2.8pt)
  ln((140, 560), (470, 560), col: ink, t: 2.8pt)
  txt(68, 316, [$P_c$], size: fs(26))
  txt(118, 366, [P], size: fs(26), fill: soft)
  txt(62, 396, [$P_p$], size: fs(26))
  ln((140, 510), (330, 265), col: soft, t: 3.0pt)
  ln((145, 290), (355, 380), col: soft, t: 3.0pt)
  ln((140, 370), (330, 370), col: ink, t: 2.8pt)
  ln((140, 330), (270, 330), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((140, 410), (270, 410), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((270, 255), (270, 560), col: ink, t: 2.8pt, dash: (9pt, 6pt))
  ln((340, 365), (340, 560), col: ink, t: 2.8pt)
  rect(255, 315, 285, 345, stroke: (paint: ink, thickness: 3pt))
  pl(((255, 424), (270, 392), (285, 424)), stroke: (paint: ink, thickness: 3pt), close: true)
  circle(340, 370, 15, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(258, 558, [$Q'$], size: fs(24), fill: blue2)
  txt(328, 558, [Q], size: fs(24), fill: soft)
  txt(350, 362, [弹性较高时， \ 许可证价值不高], size: fs(22), fill: soft, anchor: "north-west")

  // ============ 右：缺乏弹性的需求 ============
  txt(750, 190, [非弹性需求], size: fs(22), fill: soft, anchor: "north-west")
  ln((750, 228), (750, 560), col: ink, t: 2.8pt)
  ln((750, 560), (1080, 560), col: ink, t: 2.8pt)
  txt(680, 290, [$P_c$], size: fs(26))
  txt(720, 350, [P], size: fs(26), fill: soft)
  txt(680, 385, [$P_p$], size: fs(26))
  ln((750, 510), (930, 290), col: soft, t: 3.0pt)
  ln((930, 255), (1015, 420), col: soft, t: 3.0pt)
  ln((750, 350), (930, 350), col: ink, t: 2.8pt)
  ln((750, 295), (920, 295), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((750, 390), (920, 390), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((920, 275), (920, 560), col: ink, t: 2.8pt, dash: (9pt, 6pt))
  ln((950, 345), (950, 560), col: ink, t: 2.8pt)
  rect(905, 260, 935, 290, stroke: (paint: ink, thickness: 3pt))
  pl(((905, 404), (920, 372), (935, 404)), stroke: (paint: ink, thickness: 3pt), close: true)
  circle(950, 350, 15, fill: none, stroke: (paint: ink, thickness: 3pt))
  txt(908, 558, [$Q'$], size: fs(24), fill: blue2)
  txt(938, 558, [Q], size: fs(24), fill: soft)
  txt(975, 276, [弹性较低时，限制数量 \ 可产生大量配额租金， \ 因为每个许可证持有者 \ 能以 Pc 出售， \ 而边际成本为 Pp], size: fs(22), fill: soft, anchor: "north-west")
})
