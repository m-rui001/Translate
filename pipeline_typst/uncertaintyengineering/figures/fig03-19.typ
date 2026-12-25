// =====================================================================
// 图 3.19 —— 阀门功能分离与功能集成设计
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-19.png（1000×759 px）
// 画面：(a) 铸铁阀体（一体式）集成 6 项功能：
//   f1 支承压力、f2 静密封、f3 连接管路、f4 节流口流量、f5 截止流量、f6 动密封；
//   (b) 无缝钢管 + 插入式阀芯，左侧钢管承担 f1/f2/f3，右侧阀芯承担 f4/f5；
//   标有 节流口、铸铁阀体 等。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1000
#set page(width: 14cm, height: 759 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#d2d2d2")
#let g2 = rgb("#9a9a9a")

#let lab(x, y, txt) = draw.content(P(x, y), text(size: 8.5pt)[#txt], anchor: "center")

#canvas({
  draw.rect(P(0, 0), P(1000, 759), fill: white, stroke: none)

  // ================= (a) 铸铁阀体 =================
  // 阀体（大块铸铁轮廓）
  let body = (
    (110, 150), (250, 150), (270, 110), (430, 110), (450, 150), (590, 150),
    (590, 230), (520, 230), (520, 330), (590, 330), (590, 410), (450, 410),
    (430, 450), (270, 450), (250, 410), (110, 410), (110, 330), (180, 330),
    (180, 230), (110, 230), (110, 150),
  )
  draw.line(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: g1, stroke: 1.2pt + ink)
  // 内流道
  draw.line(P(130, 280), P(250, 280), P(280, 250), P(430, 250), P(460, 280),
            P(560, 280), stroke: 1.0pt + ink)
  // 铸铁纹理点
  for i in range(36) {
    let x = 130 + calc.rem(i * 53, 420)
    let y = 170 + calc.rem(i * 37, 240)
    draw.circle(P(x, y), radius: 2.2 * u, fill: g2, stroke: none)
  }

  // 功能编号圆圈
  let fn = ((210, 170, "f1"), (300, 185, "f2"), (170, 250, "f3"), (300, 265, "f4"),
            (500, 270, "f5"), (500, 180, "f6"))
  for (x, y, t) in fn {
    draw.circle(P(x, y), radius: 17 * u, fill: white, stroke: 1.0pt + ink)
    draw.content(P(x, y), text(size: 8pt)[#t], anchor: "center")
  }
  // 标注
  draw.content(P(330, 500), text(size: 10.5pt)[(a) 功能分离], anchor: "center")
  draw.content(P(80, 560), text(size: 8.5pt)[节流口], anchor: "center")
  draw.line(P(115, 545), P(170, 500), stroke: 0.9pt + ink)
  draw.content(P(290, 600), text(size: 8.5pt)[铸铁阀体], anchor: "center")
  draw.line(P(290, 580), P(290, 520), stroke: 0.9pt + ink)
  // 功能说明
  draw.content(P(700, 130), text(size: 9pt)[支承压力 $f_1$], anchor: "center")
  draw.content(P(700, 170), text(size: 9pt)[静密封 $f_2$], anchor: "center")
  draw.content(P(700, 210), text(size: 9pt)[连接管路 $f_3$], anchor: "center")
  draw.content(P(700, 250), text(size: 9pt)[节流口 流量 $f_4$], anchor: "center")
  draw.content(P(700, 290), text(size: 9pt)[截止 流量 $f_5$], anchor: "center")
  draw.content(P(700, 330), text(size: 9pt)[动密封 $f_6$], anchor: "center")
  // 引出线
  for (i, y) in (170, 210, 250, 290, 330, 370).enumerate() {
    draw.line(P(330 + i * 15, 170 + i * 25), P(570, y), stroke: 0.7pt + ink)
  }

  // ================= (b) 钢管 + 阀芯 =================
  // 水平钢管
  draw.rect(P(80, 470), P(420, 530), fill: g1, stroke: 1.2pt + ink)
  draw.line(P(80, 500), P(420, 500), stroke: 0.8pt + ink)
  // 管道法兰
  draw.rect(P(80, 455), P(105, 545), fill: g2, stroke: 1.1pt + ink)
  draw.rect(P(395, 455), P(420, 545), fill: g2, stroke: 1.1pt + ink)
  // 插入式阀芯
  draw.rect(P(520, 440), P(720, 560), fill: rgb("#efefef"), stroke: 1.2pt + ink)
  draw.circle(P(620, 500), radius: 42 * u, fill: white, stroke: 1.1pt + ink)
  draw.line(P(590, 500), P(650, 500), stroke: 1.0pt + ink)
  draw.line(P(620, 470), P(620, 530), stroke: 1.0pt + ink)
  // 连接线
  draw.line(P(420, 500), P(520, 500), stroke: 1.1pt + ink)
  // 功能标签
  draw.content(P(170, 620), text(size: 9pt)[支承压力 $f_1$], anchor: "center")
  draw.content(P(170, 655), text(size: 9pt)[静密封 $f_2$], anchor: "center")
  draw.content(P(170, 690), text(size: 9pt)[连接管路 $f_3$], anchor: "center")
  draw.line(P(240, 610), P(250, 545), stroke: 0.8pt + ink)
  draw.content(P(800, 470), text(size: 9pt)[节流口], anchor: "center")
  draw.content(P(800, 505), text(size: 9pt)[流量 $f_4$], anchor: "center")
  draw.content(P(800, 560), text(size: 9pt)[截止], anchor: "center")
  draw.content(P(800, 595), text(size: 9pt)[流量 $f_5$], anchor: "center")
  draw.line(P(730, 480), P(660, 485), stroke: 0.8pt + ink)
  draw.line(P(730, 575), P(680, 535), stroke: 0.8pt + ink)
  draw.content(P(450, 690), text(size: 10.5pt)[(b) 功能集成], anchor: "center")
})
