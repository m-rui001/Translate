// 图 13.17 航天飞机舱室扬声器布置：左侧载荷舱/乘员舱俯视轮廓与扬声器位置，右侧声学截面尺寸
#set page(width: 14cm, height: 7.68cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1111
#let H = 724
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左侧：航天飞机俯视轮廓（示意） =====
  // 机身外轮廓（细长，带机翼与尾翼）
  let body = (
    P(80, 320), P(140, 250), P(500, 230), P(760, 270), P(900, 310),
    P(900, 360), P(760, 400), P(500, 440), P(140, 420), P(80, 350)
  )
  draw.line(..body, close: true, fill: luma(245), stroke: 1.2pt + ink, smooth: true)
  // 机翼（两侧斜出）
  draw.line(..(P(480, 240), P(560, 110), P(680, 130), P(650, 250)), stroke: 1pt + ink)
  draw.line(..(P(480, 430), P(560, 560), P(680, 540), P(650, 420)), stroke: 1pt + ink)
  // 尾翼
  draw.line(..(P(870, 280), P(920, 220), P(950, 250), P(905, 320)), stroke: 1pt + ink)
  draw.line(..(P(870, 390), P(920, 450), P(950, 420), P(905, 350)), stroke: 1pt + ink)
  // 内部舱壁分隔线
  draw.line(P(170, 255), P(170, 415), stroke: 0.9pt + ink)
  draw.line(P(420, 238), P(420, 432), stroke: 0.9pt + ink)
  draw.line(P(700, 262), P(700, 408), stroke: 0.9pt + ink)
  // 载荷舱内壁长线
  draw.line(P(180, 285), P(690, 275), stroke: 0.7pt + ink)
  draw.line(P(180, 385), P(690, 395), stroke: 0.7pt + ink)
  // 乘员舱小圆（左侧）
  draw.circle(P(120, 330), radius: 30 * u, stroke: 1pt + ink)
  // 扬声器位置（小黑点）
  for (x, y) in ((240, 320), (360, 300), (520, 320), (640, 340), (760, 330), (840, 305)) {
    draw.circle(P(x, y), radius: 7 * u, fill: ink, stroke: none)
  }
  draw.content(P(520, 620), anchor: "center", text(size: 7pt)[建议的扬声器位置])
  // ===== 右侧：舱室横截面 =====
  draw.line(..(P(930, 120), P(1080, 120), P(1080, 260), P(1030, 360), P(980, 360), P(930, 260)), close: true, stroke: 1.2pt + ink)
  // 截面内声源点
  draw.circle(P(1005, 300), radius: 6 * u, fill: ink, stroke: none)
  // 尺寸标注
  draw.line(P(930, 95), P(1080, 95), stroke: 0.8pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.content(P(1005, 85), anchor: "center", text(size: 7pt)[A])
  draw.line(P(1095, 130), P(1095, 350), stroke: 0.8pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.content(P(1102, 240), anchor: "center", rotate(90deg, reflow: true, text(size: 7pt)[B]))
  // 下方说明
  draw.content(P(1005, 470), anchor: "center", text(size: 7pt)[声学截面])
})
