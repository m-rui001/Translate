// =====================================================================
// 图 11.10 —— met-tRNA 与 f-met-tRNA 的甲酰甲硫氨酸结构（CeTZ 手工重绘）
// 原图：fig_11.10.png（1448×1009 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1448
#let H = 1009
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AC8")
#let red = rgb("#E01A1A")
// 结构式文字（化学式用直立无衬线，与图一致）
#let chem(x, y, s, sz: 20pt) = draw.content(P(x, y), text(size: sz, weight: "bold", fill: ink, s), anchor: "center")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(724, 45), text(size: 7.61pt, weight: "bold", fill: ink)[一个编码甲硫氨酸的密码子，但Marcker和], anchor: "center")
  draw.content(P(724, 112), text(size: 7.61pt, weight: "bold", fill: ink)[Sanger 发现 2 个 tRNA，附着于以下任一：], anchor: "center")
  // 两个标题
  draw.content(P(430, 220), text(size: 9.62pt, weight: "bold", fill: blue)[met-tRNA#sub[Met]], anchor: "center")
  draw.content(P(675, 220), text(size: 8.02pt, weight: "bold", fill: ink)[vs], anchor: "center")
  draw.content(P(1020, 220), text(size: 9.62pt, weight: "bold", fill: blue)[f-met-tRNA#sub[fmet]], anchor: "center")
  // ============ 左：甲硫氨酸（未甲酰化） ============
  // 羧基
  chem(405, 360, [O])
  draw.line(P(405, 390), P(405, 420), stroke: 2pt)
  draw.line(P(397, 390), P(397, 420), stroke: 2pt)
  chem(460, 460, [C])
  draw.line(P(435, 460), P(485, 460), stroke: 2pt)
  chem(525, 460, [OH])
  chem(310, 460, [H#sub[2]N])
  chem(215, 460, [H#sub[2]N])
  draw.line(P(355, 460), P(380, 460), stroke: 2pt)
  // α 碳
  chem(420, 530, [CH])
  draw.line(P(430, 488), P(430, 505), stroke: 2pt)
  // 侧链
  draw.line(P(384, 530), P(384, 575), stroke: 2pt)
  chem(410, 610, [(CH#sub[2])#sub[2]])
  draw.line(P(384, 635), P(384, 680), stroke: 2pt)
  chem(392, 712, [S])
  draw.line(P(384, 740), P(384, 785), stroke: 2pt)
  chem(410, 820, [CH#sub[3]])
  // ============ 右：N-甲酰甲硫氨酸 ============
  // 甲酰基红框
  draw.rect(P(830, 320), P(1010, 540), radius: 18 * u, stroke: stroke(paint: red, thickness: 4pt))
  chem(900, 360, [O])
  draw.line(P(900, 390), P(900, 420), stroke: 2pt)
  draw.line(P(892, 390), P(892, 420), stroke: 2pt)
  chem(970, 360, [H])
  draw.line(P(970, 388), P(970, 470), stroke: 2pt)
  chem(880, 520, [HC])
  chem(970, 520, [N])
  draw.line(P(905, 520), P(945, 520), stroke: 2pt)
  draw.line(P(985, 520), P(1075, 520), stroke: 2pt)
  // 右侧主链
  chem(1140, 450, [O])
  draw.line(P(1140, 480), P(1140, 510), stroke: 2pt)
  draw.line(P(1132, 480), P(1132, 510), stroke: 2pt)
  chem(1200, 550, [C])
  draw.line(P(1175, 550), P(1225, 550), stroke: 2pt)
  chem(1270, 550, [OH])
  chem(1120, 550, [CH])
  draw.line(P(1090, 520), P(1110, 528), stroke: 2pt)
  draw.line(P(1120, 578), P(1120, 620), stroke: 2pt)
  chem(1145, 655, [(CH#sub[2])#sub[2]])
  draw.line(P(1120, 680), P(1120, 725), stroke: 2pt)
  chem(1128, 757, [S])
  draw.line(P(1120, 785), P(1120, 830), stroke: 2pt)
  chem(1145, 865, [CH#sub[3]])
  // formyl group 标注与引线
  draw.content(P(920, 680), text(size: 8.02pt, weight: "bold", fill: ink)[甲酰基], anchor: "center")
  draw.content(P(920, 745), text(size: 8.02pt, weight: "bold", fill: ink)[基团], anchor: "center")
  draw.line(P(950, 600), P(920, 548), stroke: 2pt)
  // 底部文字
  draw.content(P(724, 925), text(size: 7.61pt, weight: "bold", fill: ink)[Both tRNAs have #text(style: "italic")[不同] base sequences…,], anchor: "center")
  draw.content(P(724, 975), text(size: 7.61pt, weight: "bold", fill: ink)[but the #text(style: "italic")[相同] anticodon!], anchor: "center")
})
