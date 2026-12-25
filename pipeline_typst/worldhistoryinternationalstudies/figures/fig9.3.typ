// 图 9.3 政治漫画《未作准备——不必战斗》（手工 CeTZ 重绘）
// 身着清朝官服的人物坐在石块上，身负重链与铁球；各处悬挂标签标明列强。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 372
#let H = 472
#let width = 13cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "zh", region: "cn", size: 9pt)

#let ink = rgb("#222222")
#let paper = rgb("#F1EFE7")
#let robered = rgb("#E6E0D2")
#let skin = rgb("#E8D2BE")
#let chainc = rgb("#3A3A3A")

#let tag(x0, y0, x1, y1, body, fs: 8pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#FBF8EE"), stroke: (paint: ink, thickness: 0.9pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: fs, fill: ink, weight: "bold")[#body])
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: paper, stroke: none)

  // ---- 地面与石块 ----
  draw.line(P(20, 410), P(355, 410), stroke: (paint: ink, thickness: 1.2pt))
  // 左侧石块
  draw.rect(P(32, 322), P(138, 410), fill: rgb("#CFCFCB"), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(32, 356), P(138, 356), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(66, 322), P(66, 410), stroke: (paint: ink, thickness: 1.0pt))
  // 右侧石块
  draw.rect(P(232, 326), P(346, 410), fill: rgb("#CFCFCB"), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(232, 362), P(346, 362), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(288, 326), P(288, 410), stroke: (paint: ink, thickness: 1.0pt))
  // 人物坐的中间石块
  draw.rect(P(140, 330), P(236, 386), fill: rgb("#BDBDB8"), stroke: (paint: ink, thickness: 1.3pt))

  // ---- 人物：长袍与腿部 ----
  let robe = (
    (146, 126), (124, 160), (110, 224), (104, 290), (122, 334), (168, 346),
    (214, 340), (262, 330), (290, 292), (286, 246), (268, 186), (244, 132),
    (214, 114), (180, 110),
  )
  draw.line(..robe.map(p => P(..p)), close: true, fill: robered, stroke: (paint: ink, thickness: 1.5pt))
  // 衣褶与袖口
  draw.line(P(150, 140), P(140, 220), P(158, 308), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(242, 146), P(264, 220), P(250, 300), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(180, 190), P(196, 250), P(190, 322), stroke: (paint: ink, thickness: 0.9pt))
  // 双手拢在袖中
  draw.line(P(160, 244), P(196, 238), P(232, 248), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(168, 254), P(198, 250), P(224, 258), stroke: (paint: ink, thickness: 1.1pt))
  // 鞋子
  draw.line(P(150, 338), P(136, 350), P(160, 352), close: true, fill: ink, stroke: none)
  draw.line(P(218, 338), P(212, 352), P(238, 352), close: true, fill: ink, stroke: none)

  // ---- 头部与帽子 ----
  // 辫子
  draw.line(P(200, 118), P(228, 150), P(250, 190), stroke: (paint: ink, thickness: 4pt, cap: "round"))
  // 脸部
  draw.circle(P(185, 96), radius: 27 * u, fill: skin, stroke: (paint: ink, thickness: 1.4pt))
  // 五官
  draw.line(P(170, 90), P(180, 88), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(190, 88), P(200, 90), stroke: (paint: ink, thickness: 1.0pt))
  draw.circle(P(174, 92), radius: 1.4 * u, fill: ink, stroke: none)
  draw.circle(P(195, 92), radius: 1.4 * u, fill: ink, stroke: none)
  draw.line(P(185, 94), P(182, 104), P(188, 105), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(176, 110), P(185, 108), P(196, 110), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(185, 115), P(185, 122), stroke: (paint: ink, thickness: 0.9pt))
  // 帽子（锥形官帽）
  let hat = ((132, 68), (166, 44), (204, 40), (232, 50), (214, 72), (172, 82))
  draw.line(..hat.map(p => P(..p)), close: true, fill: rgb("#EDE7D5"), stroke: (paint: ink, thickness: 1.5pt))
  draw.line(P(160, 54), P(212, 60), stroke: (paint: ink, thickness: 0.9pt))
  draw.content(P(184, 58), anchor: "center", text(size: 13pt, fill: ink, weight: "bold")[中国])

  // ---- 铁链 ----
  let chain(pts) = {
    draw.line(..pts.map(p => P(..p)), stroke: (paint: chainc, thickness: 1.5pt, dash: (2.2pt, 1.6pt)))
  }
  // 从左侧铁球到颈部，再横过胸前到右侧铁球
  chain(((72, 328), (92, 280), (120, 224), (138, 180), (150, 156)))
  chain(((150, 156), (176, 166), (206, 190), (232, 228), (252, 268), (272, 310), (290, 338)))
  // 额外垂链
  chain(((138, 180), (126, 212), (120, 246)))
  chain(((232, 228), (250, 220), (270, 226)))
  // 双链
  for (a, b) in (((64, 322), (84, 338)), ((278, 332), (302, 348))) {
    draw.line(P(..a), P(..b), stroke: (paint: chainc, thickness: 1.2pt))
  }

  // ---- 铁球 ----
  draw.circle(P(68, 352), radius: 26 * u, fill: rgb("#6D6D6D"), stroke: (paint: ink, thickness: 1.5pt))
  draw.circle(P(60, 344), radius: 8 * u, fill: rgb("#9A9A9A"), stroke: none)
  draw.circle(P(308, 354), radius: 25 * u, fill: rgb("#6D6D6D"), stroke: (paint: ink, thickness: 1.5pt))
  draw.circle(P(300, 346), radius: 7 * u, fill: rgb("#9A9A9A"), stroke: none)

  // ---- 标签 ----
  // 左上：来自日本的铁轭
  tag(26, 16, 112, 74, [这根铁枷#linebreak()来自#linebreak()日本], fs: 7pt)
  // 左侧：通往英国之环
  tag(18, 152, 100, 200, [通往英格兰#linebreak()的铁环], fs: 6.8pt)
  // 中央：俄国“厚意”的象征
  tag(140, 166, 214, 240, [聊表#linebreak()俄罗斯的#linebreak()善意], fs: 7pt)
  // 左球标签
  tag(38, 364, 104, 402, [俄罗斯的#linebreak()感激], fs: 6.5pt)
  // 右球标签
  tag(278, 364, 344, 402, [英国的#linebreak()礼遇], fs: 6.5pt)

  // ---- 标题与签名 ----
  draw.content(P(186, 444), anchor: "center", text(size: 11.5pt, fill: ink, weight: "bold")[尚未准备好——不必作战。])
  draw.content(P(354, 464), anchor: "mid-east", text(size: 5.5pt, fill: ink, style: "italic")[W. A. ROGERS])
})
