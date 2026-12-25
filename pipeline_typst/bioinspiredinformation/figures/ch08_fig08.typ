// =====================================================================
//  图 ch08_fig08 —— 波数字单元 C_κ 内部电路：两只忆阻器 W'_κ、W''_κ 与
//  一对晶体管构成的差分对，端口 j_κ、v_κ、Σ'_κ、Σ''_κ
//  原图：figures/ch08_fig08.png（472×583），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 472
#let kit = kit(472, 583, wcm: 12.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 12.0cm, height: 583 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, lang: "zh", region: "cn")

// 忆阻器元件：外框 + 折线 + 黑色电极条（top: true 表示上电极为黑色）
#let memristor(x0, y0, x1, y1, top: false) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(ink, 1.8pt))
  if top {
    draw.rect(P(x0, y0), P(x1, y0 + 11), fill: ink, stroke: none)
  } else {
    draw.rect(P(x0, y1 - 11), P(x1, y1), fill: ink, stroke: none)
  }
  // 内部折线
  let xm = (x0 + x1) / 2
  let yt = y0 + (if top { 15 } else { 10 })
  let yb = y1 - (if top { 10 } else { 15 })
  draw.line(
    P(x0 + 8, yt), P(x0 + 8, yt + 18), P(x1 - 8, yt + 18), P(x1 - 8, yt + 34), P(x0 + 14, yt + 34),
    P(x0 + 14, yt + 50), P(x1 - 8, yt + 50), P(x1 - 8, yb),
    stroke: st(ink, 1.4pt),
  )
  draw.line(P(xm, yt + 18), P(xm, yt + 34), stroke: st(ink, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 583), fill: white, stroke: none)

  // ================= 灰色虚线背景块 C_κ =================
  draw.rect(P(8, 94), P(388, 476), fill: rgb("#c9c9c9"), stroke: st(rgb("#6f6f6f"), 3.0pt, dash: "dashed"))

  // ================= 上下端口 =================
  circle(203, 8, 5, fill: white, stroke: st(ink, 1.8pt))
  ln((203, 13), (203, 146), stroke: st(ink, 1.8pt))
  arr((203, 44), (203, 72), col: ink, t: 1.8pt, scale: 0.4)
  txt(226, 62, [$j_κ$], size: 17pt, style: "italic")
  circle(203, 576, 5, fill: white, stroke: st(ink, 1.8pt))
  ln((203, 444), (203, 571), stroke: st(ink, 1.8pt))

  // 顶部节点
  circle(203, 146, 5, fill: ink)
  // 顶部节点到两忆阻器
  pl(((203, 146), (145, 146), (145, 155)), stroke: st(ink, 1.8pt))
  pl(((203, 146), (263, 146), (263, 155)), stroke: st(ink, 1.8pt))

  // ================= 两只忆阻器 =================
  memristor(118, 155, 170, 268, top: false)
  memristor(221, 155, 274, 268, top: true)
  txt(92, 220, [$W'_κ$], size: 17pt, style: "italic")
  txt(300, 220, [$W''_κ$], size: 17pt, style: "italic")

  // 忆阻器下端至晶体管集电极
  pl(((145, 268), (145, 306)), stroke: st(ink, 1.8pt))
  pl(((263, 268), (263, 306)), stroke: st(ink, 1.8pt))

  // ================= 左晶体管 =================
  ln((145, 300), (145, 362), stroke: st(ink, 2.6pt))
  // 发射极（斜向下 + 箭头）
  draw.line(P(145, 344), P(166, 366), stroke: st(ink, 1.8pt))
  arr((150, 350), (163, 362), col: ink, t: 1.8pt, scale: 0.35)
  pl(((166, 366), (166, 408), (202, 408)), stroke: st(ink, 1.8pt))

  // ================= 右晶体管 =================
  ln((263, 300), (263, 362), stroke: st(ink, 2.6pt))
  draw.line(P(263, 344), P(242, 366), stroke: st(ink, 1.8pt))
  arr((257, 350), (245, 362), col: ink, t: 1.8pt, scale: 0.35)
  pl(((242, 366), (242, 408), (203, 408)), stroke: st(ink, 1.8pt))

  // 底部节点
  ln((203, 408), (203, 444), stroke: st(ink, 1.8pt))
  circle(203, 444, 5, fill: ink)

  // ================= 基极端口 Σ' / Σ'' =================
  circle(60, 348, 5, fill: white, stroke: st(ink, 1.8pt))
  ln((65, 348), (145, 348), stroke: st(ink, 1.8pt))
  txt(44, 336, [$Σ'_κ$], size: 17pt, style: "italic")
  circle(358, 348, 5, fill: white, stroke: st(ink, 1.8pt))
  ln((263, 348), (353, 348), stroke: st(ink, 1.8pt))
  txt(372, 336, [$Σ''_κ$], size: 17pt, style: "italic")

  // ================= 端口电压 v_κ =================
  arr((436, 96), (436, 490), col: ink, t: 1.8pt, scale: 0.4)
  txt(456, 300, [$v_κ$], size: 19pt, style: "italic")

  // 块标签
  txt(326, 442, [$C_κ$], size: 32pt, style: "italic")
})
