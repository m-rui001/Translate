// =====================================================================
// 图 6.7 —— 两件式硅胶模具的生产流程
// 原图：figures/fig6.7.jpg（510×759）
// 结构：(a) 盒内下半填造型黏土、安放母模与浇道系统；(b) 固化后翻转，
//       制得上半模（阳模）；(c) 完成的两件式模具（含型腔与型芯）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 759
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let wood = rgb("#a9734a")
#let clay = rgb("#b59a7a")
#let silicone = rgb("#bfe4f4")
#let pattern = rgb("#f0e5a0")
#let boxst = 1.0pt + rgb("#3a2a1a")

#let moldbox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y1 - 20), P(x1, y1), fill: wood, stroke: boxst)
  draw.rect(P(x0, y0), P(x0 + 24, y1), fill: wood, stroke: boxst)
  draw.rect(P(x1 - 24, y0), P(x1, y1), fill: wood, stroke: boxst)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  moldbox(46, 178, 428, 386)
  // 造型黏土（下半棕褐色）
  pl(((70, 300), (160, 296), (184, 312), (240, 312), (300, 312), (320, 296), (404, 300), (404, 366), (70, 366)), close: true, fill: clay, stroke: st(rgb("#6a5a40"), 0.6pt))
  // 硅胶（上半浅蓝）
  pl(((70, 196), (404, 196), (404, 298), (320, 294), (300, 310), (240, 310), (184, 310), (160, 294), (70, 298)), close: true, fill: silicone, stroke: st(rgb("#7a9ab0"), 0.6pt))
  // 母模 + 浇道（在分型面处）
  pl(((186, 292), (300, 292), (306, 276), (290, 270), (286, 282), (198, 282), (190, 270), (174, 276)), close: true, fill: pattern, stroke: boxst)
  draw.rect(P(236, 200), P(244, 288), fill: pattern, stroke: boxst)
  // 排气管
  draw.rect(P(152, 206), P(160, 282), fill: white, stroke: boxst)
  draw.rect(P(322, 206), P(330, 282), fill: white, stroke: boxst)
  // 分型面小凸榫
  ln((70, 296), (160, 292), stroke: st(black, 1.4pt))
  ln((320, 292), (404, 296), stroke: st(black, 1.4pt))

  // 上方悬置的母模系统（示意“置入”）
  let ytop = 24
  draw.rect(P(236, ytop), P(244, ytop + 44), fill: pattern, stroke: boxst)
  draw.rect(P(152, ytop + 8), P(160, ytop + 48), fill: white, stroke: boxst)
  draw.rect(P(322, ytop + 8), P(330, ytop + 48), fill: white, stroke: boxst)
  pl(((190, ytop + 52), (300, ytop + 52), (306, ytop + 38), (290, ytop + 32), (286, ytop + 44), (198, ytop + 44), (190, ytop + 32), (174, ytop + 38)), close: true, fill: pattern, stroke: boxst)
  // 两枚向下箭头
  pl(((210, ytop + 50), (216, ytop + 50), (216, ytop + 66), (222, ytop + 66), (213, ytop + 78), (204, ytop + 66), (210, ytop + 66)), close: true, fill: black, stroke: none)
  pl(((270, ytop + 50), (276, ytop + 50), (276, ytop + 66), (282, ytop + 66), (273, ytop + 78), (264, ytop + 66), (270, ytop + 66)), close: true, fill: black, stroke: none)

  // 标注
  txt(216, 16, [流道系统], size: 11pt)
  txt(400, 18, [脱气], size: 11pt)
  txt(132, 106, [RTV 硅胶], size: 11pt)
  txt(132, 126, [橡胶], size: 11pt)
  txt(160, 100, [分型剂], size: 11pt)
  txt(340, 104, [母模], size: 11pt)
  txt(438, 200, [砂箱], size: 11pt)
  txt(438, 250, [分型], size: 11pt)
  txt(438, 270, [面], size: 11pt)
  txt(438, 340, [造型], size: 11pt)
  txt(438, 360, [黏土], size: 11pt)
  // 引线
  ln((236, 16), (236, 26), stroke: st(rgb("#333333"), 0.7pt))
  ln((330, 20), (330, 32), stroke: st(rgb("#333333"), 0.7pt))
  ln((120, 130), (120, 200), stroke: st(rgb("#333333"), 0.7pt))
  ln((174, 106), (140, 176), stroke: st(rgb("#333333"), 0.7pt))
  ln((330, 108), (330, 70), stroke: st(rgb("#333333"), 0.7pt))
  ln((428, 204), (404, 204), stroke: st(rgb("#333333"), 0.7pt))
  ln((428, 260), (404, 292), stroke: st(rgb("#333333"), 0.7pt))
  ln((428, 350), (404, 340), stroke: st(rgb("#333333"), 0.7pt))
  txt(240, 410, [(a)], size: 14pt, weight: "bold")

  // ================= (b) =================
  // 注释
  txt(200, 432, [成型的 RTV 硅胶芯], size: 10pt)
  ln((342, 440), (342, 492), stroke: st(rgb("#333333"), 0.7pt))
  // 盒体（上开口，底部有橙色垫块）
  moldbox(46, 464, 428, 630)
  draw.rect(P(76, 464), P(400, 566), fill: silicone, stroke: st(rgb("#7a9ab0"), 0.6pt))
  draw.rect(P(174, 566), P(310, 610), fill: rgb("#f08a1c"), stroke: st(rgb("#a85a00"), 0.8pt))
  // 母模系统（在硅胶中）
  pl(((186, 566), (300, 566), (306, 550), (290, 544), (286, 556), (198, 556), (190, 544), (174, 550)), close: true, fill: pattern, stroke: boxst)
  draw.rect(P(236, 476), P(244, 564), fill: pattern, stroke: boxst)
  draw.rect(P(152, 480), P(160, 556), fill: white, stroke: boxst)
  draw.rect(P(322, 480), P(330, 556), fill: white, stroke: boxst)
  // 两侧夹具（灰色螺栓）
  draw.rect(P(46, 530), P(88, 548), fill: rgb("#9a9a9a"), stroke: boxst)
  draw.rect(P(386, 530), P(428, 548), fill: rgb("#9a9a9a"), stroke: boxst)
  ln((46, 539), (30, 539), stroke: st(rgb("#555555"), 3pt))
  ln((428, 539), (444, 539), stroke: st(rgb("#555555"), 3pt))
  txt(240, 656, [(b)], size: 14pt, weight: "bold")

  // ================= (c) =================
  moldbox(50, 686, 424, 754)
  // 上模（深蓝型腔区）
  draw.rect(P(74, 688), P(400, 738), fill: rgb("#3a8ac0"), stroke: st(rgb("#2a5a80"), 0.6pt))
  // 下模型芯（浅蓝）
  draw.rect(P(74, 726), P(400, 752), fill: silicone, stroke: st(rgb("#7a9ab0"), 0.6pt))
  // 型腔/母模轮廓（淡黄）
  pl(((176, 726), (300, 726), (308, 712), (288, 706), (286, 718), (198, 718), (190, 706), (170, 712)), close: true, fill: pattern, stroke: boxst)
  draw.rect(P(236, 688), P(244, 726), fill: pattern, stroke: boxst)
  // 白色标签
  draw.rect(P(196, 698), P(282, 720), fill: white, stroke: none)
  txt(239, 709, [型腔], size: 10pt)
  txt(150, 764, [型芯], size: 11pt)
  ln((150, 752), (150, 758), stroke: st(rgb("#333333"), 0.7pt))
})
