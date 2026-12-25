// =====================================================================
// 图 3.31 —— 双波纹气囊液压执行器：左为剖面 CAD 示意，右为实物照片
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-31.png（868×1225 px）
// 画面：左图标注 液压接头、上活塞、上波纹气囊、活塞杆、下活塞、
// 下波纹气囊、外导向、液压接头，标尺 640 mm；
// 右图实物照片以灰度示意，标出 z 向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 868
#set page(width: 14cm + 0.50 * 1cm, height: 1225 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#bbbbbb")

// 标注引出线
#let leader(x0, y0, x1, y1, txt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 0.8pt + ink)
  draw.content(P(x1 + 8, y1), text(size: 8.5pt)[#txt], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(868, 1225), fill: white, stroke: none)

  // ==================== 左：剖面示意 ====================
  // 外导向筒
  draw.line(P(70, 390), P(70, 1080), stroke: 1.3pt + ink)
  draw.line(P(250, 390), P(250, 1080), stroke: 1.3pt + ink)
  draw.line(P(70, 390), P(250, 390), stroke: 1.2pt + ink)
  draw.line(P(70, 1080), P(250, 1080), stroke: 1.2pt + ink)
  // 顶部液压接头
  draw.rect(P(150, 250), P(195, 330), fill: rgb("#e6e6e6"), stroke: 1.1pt + ink)
  draw.line(P(150, 250), P(172, 220), P(195, 250), stroke: 1.1pt + ink)
  draw.line(P(172, 330), P(172, 390), stroke: 1.2pt + ink)
  // 上活塞
  draw.rect(P(95, 400), P(225, 470), fill: rgb("#e0e0e0"), stroke: 1.2pt + ink)
  draw.line(P(110, 408), P(210, 408), stroke: 0.8pt + ink)
  // 上波纹气囊
  for i in range(5) {
    draw.arc(P(130 + i * 24, 430), start: 180deg, stop: 360deg, radius: 12 * u, stroke: 0.9pt + ink)
  }
  // 活塞杆
  draw.rect(P(145, 470), P(175, 900), fill: rgb("#f2f2f2"), stroke: 1.1pt + ink)
  for i in range(0, 16) {
    draw.line(P(160, 480 + i * 26), P(160, 492 + i * 26), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  }
  // 下活塞
  draw.rect(P(95, 900), P(225, 970), fill: rgb("#e0e0e0"), stroke: 1.2pt + ink)
  // 下波纹气囊
  for i in range(5) {
    draw.arc(P(130 + i * 24, 930), start: 180deg, stop: 360deg, radius: 12 * u, stroke: 0.9pt + ink)
  }
  // 底部
  draw.rect(P(95, 1000), P(225, 1090), fill: rgb("#d8d8d8"), stroke: 1.2pt + ink)
  draw.rect(P(140, 1090), P(180, 1150), fill: rgb("#e6e6e6"), stroke: 1.1pt + ink)
  draw.line(P(70, 1130), P(250, 1130), stroke: 1.0pt + ink)

  // 左侧标注
  leader(150, 300, 20, 300, "液压接头")
  leader(105, 430, 20, 400, "上活塞")
  leader(200, 455, 300, 420, "上波纹气囊")
  leader(165, 700, 300, 640, "活塞杆")
  leader(105, 930, 20, 950, "下活塞")
  leader(200, 945, 300, 960, "下波纹气囊")
  leader(245, 700, 300, 720, "外导向")
  leader(110, 1050, 20, 1040, "液压接头")
  // 标尺 640 mm
  draw.line(P(60, 390), P(60, 1130), stroke: 0.9pt + ink)
  draw.line(P(54, 390), P(66, 390), stroke: 0.8pt + ink)
  draw.line(P(54, 1130), P(66, 1130), stroke: 0.8pt + ink)
  draw.content(P(35, 760), text(size: 8.5pt, rotate(-90deg, reflow: true)[640 mm]), anchor: "center")

  // ==================== 右：实物照片示意 ====================
  draw.rect(P(420, 380), P(800, 1160), fill: rgb("#ededed"), stroke: rgb("#cccccc"))
  // 外筒阴影
  draw.rect(P(470, 400), P(750, 1140), fill: rgb("#d2d2d2"), stroke: 1.0pt + ink)
  // 顶部接头/阀块
  draw.rect(P(520, 330), P(640, 400), fill: g1, stroke: 1.0pt + ink)
  // 中部波纹段（同心波纹）
  for i in range(9) {
    draw.line(P(485, 540 + i * 46), P(735, 540 + i * 46), stroke: 1.0pt + rgb("#999999"))
  }
  // 底部端盖
  draw.rect(P(490, 1020), P(730, 1120), fill: rgb("#c4c4c4"), stroke: 1.1pt + ink)
  draw.rect(P(560, 1120), P(660, 1180), fill: rgb("#d8d8d8"), stroke: 1.0pt + ink)
  // z 向箭头
  draw.line(P(840, 500), P(840, 900), stroke: 1.2pt + ink)
  draw.line(P(840, 500), P(834, 515), P(846, 515), close: true, fill: ink, stroke: none)
  draw.line(P(840, 900), P(834, 885), P(846, 885), close: true, fill: ink, stroke: none)
  draw.content(P(858, 700), text(size: 10pt, style: "italic")[$z$], anchor: "center")
  draw.content(P(610, 1220), text(size: 8.5pt)[实物照片（示意）], anchor: "center")
})
