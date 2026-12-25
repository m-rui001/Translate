// 图 1.10 —— 婴儿玩耍场景、渲染图与“场所/智能体”贝叶斯模型（原图 907×658）
// (a) 真实照片与三维场景重建截图（照片用矢量示意近似）；
// (b) 对象动力学与图形渲染；(c) Places/Agents 跨层模型。
#import "_kit.typ": *
#let W = 907
#let H = 658
#let K = kit(W, H, wcm: 13.5)
#let (rect, txt, ln, arr, circle, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.pl)
#set page(width: 13.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) 照片示意：地板、爬行的婴儿与玩具
    txt(44, 66, [(一只)], size: 9.5pt)
    rect(86, 286, 286, 422, fill: rgb("#d8c8a8"), stroke: st(rgb("#b0a080"), 0.8pt))
    rect(86, 286, 286, 330, fill: rgb("#cdbfa2"), stroke: none)
    // 婴儿（简笔）：黑发、肤色头、深色衣、四肢
    circle(168, 330, 18, fill: rgb("#d9a882"), stroke: st(rgb("#8a6a50"), 0.8pt))
    pl(((152, 332), (160, 310), (174, 306), (188, 318), (186, 336)), stroke: st(rgb("#3a2a20"), 1.4pt))
    (K.ellipse)(190, 372, 42, 26, fill: rgb("#3c4858"), stroke: st(rgb("#222222"), 0.8pt))
    (K.ellipse)(232, 392, 26, 15, fill: rgb("#4a5a70"), stroke: st(rgb("#222222"), 0.8pt))
    circle(126, 374, 12, fill: rgb("#d9a882"), stroke: st(rgb("#8a6a50"), 0.8pt))
    rect(228, 344, 280, 358, fill: rgb("#8a7a5a"), stroke: st(rgb("#555555"), 0.6pt))
    circle(258, 344, 15, fill: rgb("#c8b898"), stroke: st(rgb("#666666"), 0.8pt))
    // 右上：三维场景重建截图（深灰底 + 绿色网格物体与红色箭头）
    rect(168, 42, 408, 256, fill: rgb("#4a4a4a"), stroke: st(rgb("#222222"), 1.2pt))
    rect(172, 46, 404, 148, fill: rgb("#3e3e3e"), stroke: st(rgb("#555555"), 0.6pt))
    // 透视网格
    for i in range(6) { ln((180 + i * 38, 52), (260 + i * 24, 144), stroke: st(rgb("#7a5a3a"), 0.5pt)) }
    for j in range(4) { ln((178, 70 + j * 22), (402, 60 + j * 26), stroke: st(rgb("#7a5a3a"), 0.5pt)) }
    // 绿色网格物体
    let green = rgb("#4fc04f")
    let gobj(cx, cy, r) = {
      circle(cx, cy, r, stroke: st(green, 1.0pt))
      for k in range(-2, 3) { ln((cx - r, cy + k * r / 3), (cx + r, cy + k * r / 3), stroke: st(green, 0.45pt)) }
      for k in range(-2, 3) { ln((cx + k * r / 3, cy - r), (cx + k * r / 3, cy + r), stroke: st(green, 0.45pt)) }
    }
    gobj(255, 110, 26); gobj(365, 110, 28)
    arr((285, 108), (330, 108), col: rgb("#e03020"), t: 1.0pt)
    // 下方三幅小截图
    for k in range(3) {
      rect(172 + k * 77, 152, 246 + k * 77, 252, fill: rgb("#3e3e3e"), stroke: st(rgb("#555555"), 0.6pt))
      gobj(200 + k * 77, 214, 20); gobj(232 + k * 77, 190, 15)
    }
    // (b) 对象层
    rect(70, 378, 498, 578, fill: white, stroke: st(rgb("#555555"), 1.0pt))
    txt(80, 566, [物体], size: 9pt, weight: "bold", anchor: "west")
    txt(28, 320, [(b)], size: 9.5pt)
    txt(76, 422, [世界状态 (t)], size: 8.6pt, fill: rgb("#666666"), anchor: "west")
    txt(280, 422, [世界状态 (t+1)], size: 8.6pt, fill: rgb("#666666"), anchor: "west")
    arr((194, 424), (274, 424), col: rgb("#e02020"), t: 1.4pt)
    txt(234, 400, [物理学], size: 9pt, fill: rgb("#e02020"), style: "italic")
    arr((118, 440), (118, 494), col: rgb("#1f5fb0"), t: 1.4pt)
    txt(136, 468, [Graphics], size: 9pt, fill: rgb("#1f5fb0"), style: "italic", anchor: "west")
    arr((336, 440), (336, 494), col: rgb("#1f5fb0"), t: 1.4pt)
    txt(82, 524, [图像 (t)], size: 8.6pt, anchor: "west")
    txt(288, 524, [图像 (t+1)], size: 8.6pt, anchor: "west")
    // (c) Places / Agents
    txt(458, 66, [(c)], size: 9.5pt)
    rect(500, 60, 792, 433, fill: white, stroke: st(ink, 1.1pt))
    rect(514, 300, 782, 590, fill: white, stroke: st(ink, 1.1pt))
    txt(514, 82, [位置], size: 9.5pt, weight: "bold", anchor: "west")
    txt(508, 586, [智能体], size: 9.5pt, weight: "bold", anchor: "west")
    txt(540, 122, [世界], size: 8.6pt, anchor: "west"); txt(540, 142, [状态], size: 8.6pt, anchor: "west")
    txt(610, 122, [智能体], size: 8.6pt, anchor: "west"); txt(610, 142, [状态], size: 8.6pt, anchor: "west")
    arr((514, 104), (514, 150), col: rgb("#e02020"), t: 1.2pt, dash: (4pt, 3pt))
    arr((600, 104), (600, 150), col: rgb("#e02020"), t: 1.2pt, dash: (4pt, 3pt))
    txt(690, 106, [物理学], size: 9pt, fill: rgb("#e02020"), style: "italic")
    // 红色虚线外层回路
    draw.line((K.P)(692, 76), (K.P)(844, 76), (K.P)(844, 548), (K.P)(790, 548), stroke: (paint: rgb("#e02020"), thickness: 1.4pt, dash: (5pt, 3pt)))
    txt(592, 176, [知觉], size: 9pt, fill: rgb("#5a2d82"), style: "italic")
    arr((552, 156), (566, 178), col: rgb("#5a2d82"), t: 1.0pt)
    arr((628, 156), (600, 178), col: rgb("#5a2d82"), t: 1.0pt)
    arr((580, 190), (586, 300), col: rgb("#5a2d82"), t: 1.2pt)
    txt(582, 348, [信念], size: 8.6pt, fill: rgb("#666666"))
    txt(690, 348, [目标], size: 8.6pt, fill: rgb("#666666"))
    txt(624, 438, [规划], size: 9pt, fill: rgb("#1f9a4c"), style: "italic")
    arr((588, 392), (616, 424), col: rgb("#1f9a4c"), t: 1.1pt)
    arr((688, 392), (650, 424), col: rgb("#1f9a4c"), t: 1.1pt)
    arr((624, 448), (624, 500), col: rgb("#1f9a4c"), t: 1.2pt)
    txt(590, 524, [动作], size: 8.6pt)
    draw.line((K.P)(648, 524), (K.P)(844, 524), stroke: (paint: rgb("#e02020"), thickness: 1.4pt, dash: (5pt, 3pt)))
  })
}
