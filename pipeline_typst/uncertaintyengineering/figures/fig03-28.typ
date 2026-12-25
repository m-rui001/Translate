// =====================================================================
// 图 3.28 —— 三种活塞/执行器几何：(a) 单腔、(b) 双腔串联、(c) 多腔
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-28.png（913×665 px）
// 画面：三幅剖面示意图，标出压力 p_e、p、体积 V、力 F、位移 z、
// 半径 r_p、r_1、r_o、r_l,1、r_l,2 与接地支承。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 913
#set page(width: 14cm, height: 665 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#cccccc")

// 接地阴影
#let ground(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.2pt + ink)
  for i in range(10) {
    draw.line(P(x0 + 4 + i * (x1 - x0 - 8) / 9, y), P(x0 - 4 + i * (x1 - x0 - 8) / 9, y + 14), stroke: 0.7pt + ink)
  }
}

// 箭头
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 9 * ux + 4 * uy, y1 - 9 * uy - 4 * ux),
            P(x1 - 9 * ux - 4 * uy, y1 - 9 * uy + 4 * ux),
            close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(913, 665), fill: white, stroke: none)

  // ============ (a) 单腔活塞 ============
  // 缸体
  draw.rect(P(180, 110), P(300, 310), stroke: 1.2pt + ink)
  draw.rect(P(185, 150), P(295, 300), fill: rgb("#e6e6e6"), stroke: 0.8pt + ink)
  // 活塞
  draw.rect(P(185, 185), P(295, 225), fill: g1, stroke: 1.1pt + ink)
  draw.line(P(240, 225), P(240, 380), stroke: 1.2pt + ink)
  // 端口
  draw.line(P(160, 140), P(180, 140), stroke: 1.0pt + ink)
  draw.content(P(140, 130), text(size: 8.5pt)[$p_e$], anchor: "center")
  draw.line(P(160, 270), P(180, 270), stroke: 1.0pt + ink)
  draw.content(P(140, 270), text(size: 8.5pt)[$p$], anchor: "center")
  // 半径标注
  draw.line(P(130, 110), P(180, 110), stroke: 0.8pt + ink)
  draw.line(P(130, 110), P(138, 105), stroke: 0.8pt + ink)
  draw.content(P(115, 95), text(size: 8.5pt)[$r_o$], anchor: "center")
  draw.line(P(130, 310), P(180, 310), stroke: 0.8pt + ink)
  draw.content(P(115, 325), text(size: 8.5pt)[$r_1$], anchor: "center")
  // 力与位移
  arr(240, 360, 240, 420)
  draw.content(P(280, 400), text(size: 8.5pt)[$F$], anchor: "center")
  arr(320, 240, 320, 140)
  draw.content(P(345, 195), text(size: 8.5pt)[$z$], anchor: "center")
  ground(190, 290, 390)
  draw.content(P(80, 470), text(size: 10.5pt)[(a)], anchor: "center")

  // ============ (b) 双腔串联 ============
  draw.rect(P(420, 90), P(540, 330), stroke: 1.2pt + ink)
  draw.rect(P(425, 130), P(535, 195), fill: rgb("#e6e6e6"), stroke: 0.8pt + ink)
  draw.rect(P(425, 230), P(535, 320), fill: rgb("#e6e6e6"), stroke: 0.8pt + ink)
  draw.rect(P(425, 155), P(535, 175), fill: g1, stroke: 1.1pt + ink)
  draw.rect(P(425, 205), P(535, 225), fill: g1, stroke: 1.1pt + ink)
  draw.line(P(480, 225), P(480, 390), stroke: 1.2pt + ink)
  draw.line(P(400, 145), P(420, 145), stroke: 1.0pt + ink)
  draw.content(P(380, 138), text(size: 8.5pt)[$p_e$], anchor: "center")
  draw.content(P(380, 310), text(size: 8.5pt)[$p$], anchor: "center")
  draw.line(P(400, 310), P(420, 310), stroke: 1.0pt + ink)
  arr(480, 370, 480, 430)
  draw.content(P(520, 405), text(size: 8.5pt)[$F$], anchor: "center")
  ground(430, 530, 400)
  draw.content(P(330, 470), text(size: 10.5pt)[(b)], anchor: "center")

  // ============ (c) 多腔/分段 ============
  draw.rect(P(660, 90), P(780, 340), stroke: 1.2pt + ink)
  for i in range(3) {
    let y = 110 + i * 75
    draw.rect(P(665, y), P(775, y + 65), fill: rgb("#e6e6e6"), stroke: 0.8pt + ink)
    draw.rect(P(665, y + 28), P(775, y + 40), fill: g1, stroke: 1.0pt + ink)
  }
  draw.line(P(720, 325), P(720, 420), stroke: 1.2pt + ink)
  // 标注 r_l
  draw.line(P(720, 60), P(720, 90), stroke: 0.8pt + ink)
  draw.line(P(700, 60), P(740, 60), stroke: 0.8pt + ink)
  draw.content(P(752, 55), text(size: 8.5pt)[$r_(l,1)$], anchor: "center")
  draw.content(P(752, 80), text(size: 8.5pt)[$r_(l,2)$], anchor: "center")
  arr(720, 400, 720, 460)
  draw.content(P(760, 440), text(size: 8.5pt)[$F$], anchor: "center")
  ground(670, 770, 430)
  draw.content(P(590, 520), text(size: 10.5pt)[(c)], anchor: "center")

  // 参数 p,V 标注
  draw.content(P(620, 370), text(size: 8.5pt)[$p, V$], anchor: "center")
  draw.content(P(390, 370), text(size: 8.5pt)[$p, V$], anchor: "center")
  draw.content(P(120, 370), text(size: 8.5pt)[$p, V$], anchor: "center")
})
