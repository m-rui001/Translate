// 图 9.7：Agouti viable yellow（A^vy）小鼠中 IAP 甲基化状态与表型
#set page(width: 13cm, height: (13 * 536 / 1397) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1397
#let H = 536
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let yel = rgb("#f0e040")
#let yel-s = rgb("#b8a020")
#let org = rgb("#b86020")
#let org-s = rgb("#8a4010")
#let grn = rgb("#9ccf3a")
#let grey = rgb("#9a9a9a")
#let red = rgb("#d82020")

// 小鼠（头部朝右）：填色 + 轮廓 + 耳 + 眼 + 灰色尾巴
#let mouse(cx, cy, col, stroke-c) = {
  // 尾巴（灰色粗曲线，向左上方）
  draw.bezier(P(cx - 70, cy + 4), P(cx - 170, cy - 55), P(cx - 105, cy + 25), P(cx - 150, cy - 20), stroke: 7pt + grey)
  draw.circle(P(cx - 20, cy), radius: (78 * u, 48 * u), fill: col, stroke: 4.5pt + stroke-c)
  // 头
  draw.circle(P(cx + 55, cy + 12), radius: (40 * u, 32 * u), fill: col, stroke: 4.5pt + stroke-c)
  // 鼻尖
  draw.circle(P(cx + 88, cy + 22), radius: 7 * u, fill: col, stroke: 4.5pt + stroke-c)
  // 耳朵
  draw.circle(P(cx + 38, cy - 30), radius: 14 * u, fill: col, stroke: 4.5pt + stroke-c)
  draw.circle(P(cx + 38, cy - 30), radius: 8 * u, fill: rgb("#d8b8a8"), stroke: 1.5pt + stroke-c)
  // 眼睛
  draw.circle(P(cx + 70, cy + 2), radius: 5 * u, fill: ink, stroke: none)
  // 腿
  draw.circle(P(cx - 20, cy + 38), radius: 12 * u, fill: col, stroke: 4pt + stroke-c)
  draw.circle(P(cx + 20, cy + 40), radius: 12 * u, fill: col, stroke: 4pt + stroke-c)
}

// 棒棒糖（filled 黑/空心白）
#let lolli(x, y, filled) = {
  draw.line(P(x, y), P(x, y - 34), stroke: 2.2pt + ink)
  draw.circle(P(x, y - 44), radius: 10 * u, fill: if filled { ink } else { white }, stroke: 2.2pt + ink)
}

// 折线表达箭头
#let exarr(x, y0, ytop, x2, col: ink) = {
  draw.line(P(x, y0), P(x, ytop), P(x2, ytop), stroke: (paint: col, thickness: 3pt), mark: (end: "stealth", scale: 1.1, fill: col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：未甲基化 IAP（agouti 异位表达，黄色肥胖） =================
  // IAP
  draw.rect(P(45, 100), P(175, 148), fill: yel, stroke: 2.4pt + yel-s)
  draw.content(P(110, 180), text(size: 10.5pt, weight: "bold", "IAP"), anchor: "center")
  for x in (58, 84, 110, 136, 160) { lolli(x, 100, false) }
  // 双斜线
  draw.line(P(215, 146), P(228, 95), stroke: 3.4pt + ink)
  draw.line(P(228, 146), P(241, 95), stroke: 3.4pt + ink)
  // 橙色异位表达箭头
  draw.line(P(190, 146), P(190, 36), P(252, 36), stroke: (paint: rgb("#e06a20"), thickness: 3.6pt), mark: (end: "stealth", scale: 1.2, fill: rgb("#e06a20")))
  draw.content(P(345, 34), text(size: 10.5pt, style: "italic", "异位表达"), anchor: "center")
  // Hair-cycle promoter
  draw.rect(P(305, 105), P(325, 148), fill: rgb("#a8a8a8"), stroke: 1.8pt + ink)
  draw.content(P(290, 168), text(size: 10pt, fill: rgb("#777777"), "毛囊周期"), anchor: "center")
  draw.content(P(290, 204), text(size: 10pt, fill: rgb("#777777"), "启动子"), anchor: "center")
  // Agouti 基因
  draw.rect(P(330, 105), P(565, 148), fill: yel, stroke: 2.4pt + yel-s)
  draw.content(P(448, 126), text(size: 11pt, style: "italic", "Agouti"), anchor: "center")
  exarr(342, 105, 74, 392, col: rgb("#888888"))
  draw.content(P(525, 72), text(size: 10.5pt, style: "italic", "野生型表达"), anchor: "center")
  // 黄色小鼠（两只）
  mouse(260, 315, yel, grey)
  mouse(270, 420, yel, grey)
  // 表型列表
  for (y, s) in ((310, "黄色"), (365, "肥胖"), (420, "肿瘤")) {
    draw.circle(P(398, y), radius: 5 * u, fill: ink, stroke: none)
    draw.content(P(420, y), text(size: 12.5pt, s), anchor: "west")
  }

  // ================= 右侧：甲基化 IAP（棕色正常） =================
  draw.rect(P(760, 100), P(890, 148), fill: yel, stroke: 2.4pt + yel-s)
  draw.content(P(825, 180), text(size: 10.5pt, weight: "bold", "IAP"), anchor: "center")
  for x in (773, 799, 825, 851, 875) { lolli(x, 100, true) }
  // 红色 T 形（甲基化沉默）
  draw.line(P(895, 50), P(895, 100), stroke: 4pt + red)
  draw.line(P(880, 50), P(910, 50), stroke: 4pt + red)
  // 双斜线
  draw.line(P(930, 146), P(943, 95), stroke: 3.4pt + ink)
  draw.line(P(943, 146), P(956, 95), stroke: 3.4pt + ink)
  // promoter + Agouti
  draw.rect(P(1015, 105), P(1035, 148), fill: rgb("#a8a8a8"), stroke: 1.8pt + ink)
  draw.content(P(1000, 168), text(size: 10pt, fill: rgb("#777777"), "毛囊周期"), anchor: "center")
  draw.content(P(1000, 204), text(size: 10pt, fill: rgb("#777777"), "启动子"), anchor: "center")
  draw.rect(P(1045, 105), P(1280, 148), fill: yel, stroke: 2.4pt + yel-s)
  draw.content(P(1163, 126), text(size: 11pt, style: "italic", "Agouti"), anchor: "center")
  exarr(1057, 105, 74, 1108, col: rgb("#888888"))
  draw.content(P(1220, 72), text(size: 10.5pt, style: "italic", "野生型表达"), anchor: "center")
  // 棕色小鼠
  mouse(975, 315, org, grey)
  mouse(985, 420, org, grey)
  // 表型列表
  for (y, s) in ((322, "棕色"), (376, "正常")) {
    draw.circle(P(1085, y), radius: 5 * u, fill: ink, stroke: none)
    draw.content(P(1107, y), text(size: 12.5pt, s), anchor: "west")
  }
})
