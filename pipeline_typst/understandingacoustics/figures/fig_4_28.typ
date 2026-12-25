// =====================================================================
// 图 4.28 —— 高聚物黏弹性五个区域的储能模量与损耗因子随温度/频率变化示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_28.png（874×742 px）
// 虚线：储能模量（随温度升高逐级下降）；实线：损耗因子（玻璃化转变处出现主峰）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 874
#let Hp = 742
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(25)
#let ax = 1.4pt + ink
#let dash = (paint: ink, thickness: 2.0pt, dash: (10pt, 5pt))
#let thino = 0.7pt + ink

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 坐标框（仅左、下、右边线 + 顶边） ----------
  draw.rect(P(48, 6), P(822, 640), stroke: ax, fill: none)

  // ---------- 区域分界竖直虚线 ----------
  // 顶部分界（GLASSY 与 GLASS RUBBER TRANSITION）
  draw.line(P(270, 6), P(270, 238), stroke: (paint: ink, thickness: 1.6pt, dash: (9pt, 5pt)))
  // 玻璃化转变右界（贯穿全高）
  draw.line(P(411, 6), P(411, 640), stroke: (paint: ink, thickness: 1.6pt, dash: (9pt, 5pt)))
  // RUBBERY 与 FLOW 分界（贯穿全高）
  draw.line(P(685, 6), P(685, 640), stroke: (paint: ink, thickness: 1.6pt, dash: (9pt, 5pt)))

  // ---------- 区域标题 ----------
  // 用显式 content 定位（原图各区域标题居中）
  draw.content(P(172, 30), anchor: "center", text(size: 10.5pt, weight: "medium")[玻璃态区])
  draw.content(P(340, 44), anchor: "center", text(size: 10.5pt, weight: "medium")[玻璃–橡胶 #linebreak() 转变区])
  draw.content(P(548, 44), anchor: "center", text(size: 10.5pt, weight: "medium")[橡胶态区])
  draw.content(P(742, 44), anchor: "center", text(size: 10.5pt, weight: "medium")[流动区])

  // ---------- 储能模量曲线（虚线，经玻璃化转变的 S 形下降） ----------
  let storage = (
    (52, 46), (100, 58), (150, 66), (195, 74), (222, 92),
    (252, 100), (272, 112), (294, 135), (310, 165), (330, 200),
    (350, 232), (372, 262), (400, 288), (430, 302), (470, 310),
    (520, 312), (575, 310), (630, 314), (662, 318), (682, 326),
    (700, 342), (720, 366), (742, 396), (768, 432), (790, 468),
    (806, 498), (818, 518),
  )
  draw.line(..storage.map(((x, y)) => P(x, y)), stroke: dash, smooth: true)

  // ---------- 损耗因子曲线（实线，主峰在玻璃化转变区） ----------
  let loss = (
    (52, 528), (90, 506), (128, 495), (156, 498), (176, 508),
    (190, 495), (205, 460), (225, 405), (248, 345), (272, 312),
    (292, 304), (312, 312), (332, 340), (350, 386), (372, 438),
    (398, 492), (430, 534), (470, 562), (515, 576), (560, 580),
    (605, 578), (645, 568), (685, 552), (722, 532), (758, 508),
    (788, 486), (812, 472),
  )
  draw.line(..loss.map(((x, y)) => P(x, y)), stroke: 2.0pt + ink, smooth: true)

  // ---------- 曲线标注与引线 ----------
  draw.line(P(196, 168), P(242, 106), stroke: 1.6pt + ink)
  draw.content(P(155, 212), anchor: "center", text(size: 10.5pt, weight: "medium")[储能模量])
  draw.line(P(168, 566), P(200, 506), stroke: 1.6pt + ink)
  draw.content(P(176, 590), anchor: "center", text(size: 10.5pt, weight: "medium")[损耗因子])

  // ---------- 纵轴标题（左右两侧竖排） ----------
  draw.content(P(16, 330), anchor: "center", {
    text(size: 9pt, weight: "medium", rotate(-90deg, reflow: true)[对数储能模量])
  })
  draw.content(P(856, 330), anchor: "center", {
    text(size: 9pt, weight: "medium", rotate(-90deg, reflow: true)[损耗角正切])
  })

  // ---------- 底部趋势箭头与说明 ----------
  draw.content(P(420, 682), anchor: "center", text(size: 10.5pt, weight: "medium")[温度升高])
  draw.line(P(562, 680), P(622, 680), stroke: 1.8pt + ink, mark: (end: "stealth", scale: 0.7))
  draw.content(P(430, 724), anchor: "center", text(size: 10.5pt, weight: "medium")[低频])
  draw.line(P(312, 722), P(250, 722), stroke: 1.8pt + ink, mark: (end: "stealth", scale: 0.7))
})
