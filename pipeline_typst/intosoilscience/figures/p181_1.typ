// =====================================================================
// 图：同晶置换示意（+3 置换 +4，或 +2 置换 +3）导致净负电荷
// 原图：figures/p181_1.jpg（367×384 px）
// 上：四面体片中的 Si⁴⁺→Al³⁺ 置换；下：八面体片中的 Al³⁺→Mg²⁺ 置换。
// 蓝色半透明沙漏形表示被置换的离子位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.5
#let PW = 367
#let PH = 384
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

#let orange = rgb(255, 189, 163)
#let cream = rgb(255, 230, 210)
#let border = rgb(232, 149, 109)
// 置换位置的叠色（原图中：白底上为浅蓝，橙/米色片上偏灰蓝）
#let blue-top = rgb(142, 199, 242)
#let blue-top-t = rgb(144, 165, 191)
#let blue-top-c = rgb(141, 186, 219)
#let blue-bot = rgb(208, 234, 251)
#let blue-bot-t = rgb(210, 199, 203)
#let blue-bot-c = rgb(212, 221, 226)
#let ink = rgb(25, 25, 25)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 上：四面体片置换 =================
  // 顶部梯形（上宽下窄）
  draw.line(P(6, 25), P(213, 25), P(203, 63), P(14, 63), close: true, fill: orange, stroke: 0.9pt + border)
  // 中间八面体矩形
  draw.rect(P(13, 64), P(204, 101), fill: cream, stroke: 0.9pt + border)
  // 底部梯形（上窄下宽）
  draw.line(P(12, 102), P(203, 102), P(212, 139), P(4, 139), close: true, fill: orange, stroke: 0.9pt + border)

  // 蓝色沙漏（上、下两个三角形在中心相接）
  draw.line(P(79, 9), P(139, 9), P(109, 41), close: true, fill: blue-top, stroke: none)
  draw.line(P(79, 72), P(139, 72), P(109, 41), close: true, fill: blue-top, stroke: none)
  // 沙漏覆盖在橙色四面体片上时呈灰蓝色
  draw.clip({ draw.line(P(6, 25), P(213, 25), P(203, 63), P(14, 63), close: true) }, {
    draw.line(P(79, 9), P(139, 9), P(109, 41), close: true, fill: blue-top-t, stroke: none)
    draw.line(P(79, 72), P(139, 72), P(109, 41), close: true, fill: blue-top-t, stroke: none)
  })
  // 沙漏覆盖在米色八面体片上时呈浅灰蓝色
  draw.clip({ draw.rect(P(13, 64), P(204, 101)) }, {
    draw.line(P(79, 72), P(139, 72), P(109, 41), close: true, fill: blue-top-c, stroke: none)
  })

  // 上排离子标签
  draw.content(P(33, 42), text(size: 10pt, fill: ink)[硅#super[4+]], anchor: "center")
  draw.content(P(103, 41), text(size: 10pt, fill: ink)[铝#super[3+]], anchor: "center")
  draw.content(P(168, 42), text(size: 10pt, fill: ink)[硅#super[4+]], anchor: "center")
  // 下排离子标签
  draw.content(P(41, 121), text(size: 10pt, fill: ink)[硅#super[4+]], anchor: "center")
  draw.content(P(104, 121), text(size: 10pt, fill: ink)[硅#super[4+]], anchor: "center")
  draw.content(P(168, 121), text(size: 10pt, fill: ink)[硅#super[4+]], anchor: "center")

  // 右侧说明文字
  draw.content(P(231, 33), text(size: 10.5pt, fill: ink)[置换发生于], anchor: "west")
  draw.content(P(230, 58), text(size: 10.5pt, fill: ink, weight: "bold")[四面体], anchor: "west")
  draw.content(P(231, 82), text(size: 10.5pt, fill: ink)[片层], anchor: "west")

  // ================= 下：八面体片置换 =================
  draw.line(P(7, 248), P(213, 248), P(204, 285), P(13, 285), close: true, fill: orange, stroke: 0.9pt + border)
  draw.rect(P(13, 287), P(203, 324), fill: cream, stroke: 0.9pt + border)
  draw.line(P(12, 325), P(203, 325), P(212, 364), P(4, 364), close: true, fill: orange, stroke: 0.9pt + border)

  // 大型蓝色沙漏（跨越四面体—八面体—四面体片），白底上为极浅蓝
  draw.line(P(42, 232), P(183, 232), P(112, 306), close: true, fill: blue-bot, stroke: none)
  draw.line(P(43, 379), P(182, 379), P(112, 306), close: true, fill: blue-bot, stroke: none)
  // 覆盖在上下两个橙色四面体片上时呈灰紫色
  for (tr) in (
    (7, 248, 213, 248, 204, 285, 13, 285),
    (12, 325, 203, 325, 212, 364, 4, 364),
  ) {
    draw.clip({ draw.line(P(tr.at(0), tr.at(1)), P(tr.at(2), tr.at(3)), P(tr.at(4), tr.at(5)), P(tr.at(6), tr.at(7)), close: true) }, {
      draw.line(P(42, 232), P(183, 232), P(112, 306), close: true, fill: blue-bot-t, stroke: none)
      draw.line(P(43, 379), P(182, 379), P(112, 306), close: true, fill: blue-bot-t, stroke: none)
    })
  }
  // 覆盖在米色八面体片上时呈浅灰蓝
  draw.clip({ draw.rect(P(13, 287), P(203, 324)) }, {
    draw.line(P(42, 232), P(183, 232), P(112, 306), close: true, fill: blue-bot-c, stroke: none)
    draw.line(P(43, 379), P(182, 379), P(112, 306), close: true, fill: blue-bot-c, stroke: none)
  })

  // 八面体片中的离子标签
  draw.content(P(37, 307), text(size: 10pt, fill: ink)[铝#super[3+]], anchor: "center")
  draw.content(P(107, 307), text(size: 10pt, fill: ink)[镁#super[2+]], anchor: "center")
  draw.content(P(163, 307), text(size: 10pt, fill: ink)[铝#super[3+]], anchor: "center")

  // 右侧说明文字
  draw.content(P(243, 277), text(size: 10.5pt, fill: ink)[置换发生于], anchor: "west")
  draw.content(P(243, 302), text(size: 10.5pt, fill: ink, weight: "bold")[八面体], anchor: "west")
  draw.content(P(243, 328), text(size: 10.5pt, fill: ink)[片层], anchor: "west")
})
