// 图 13.1b 介壳虫/成虫生态照片（j、k、l 三幅；矢量示意近似，保留标号与比例尺）
// 原图 1376×490 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 490
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 面板 j：枝条上的介壳/虫瘿 =================
  draw.content(P(22, 18), anchor: "west", text(size: 30pt, weight: "bold")[j])
  // 白底照片框
  draw.rect(P(20, 60), P(505, 472), fill: white, stroke: none)
  // 枝条（斜向木纹）
  let twig = ((40, 390), (120, 340), (250, 300), (420, 230), (500, 205),
    (505, 250), (430, 280), (280, 345), (150, 390), (50, 445))
  draw.line(..twig.map(p => P(p.at(0), p.at(1))), close: true,
    fill: rgb("#8A7A4E"), stroke: 1pt + rgb("#555030"))
  for i in range(5) {
    draw.line(P(60 + i * 15, 398 + i * 3), P(470, 222 + i * 6), stroke: 1.2pt + rgb("#6E623C"))
  }
  // 虫体/介壳（球形，橙褐色 + 浅色边缘 + 黑色斑点）
  draw.circle(P(320, 235), radius: 86 * u, fill: rgb("#D9C9A8"), stroke: 1.2pt + rgb("#888070"))
  draw.circle(P(318, 232), radius: 74 * u, fill: rgb("#B5643E"), stroke: 1pt + rgb("#7A3A20"))
  // 分块纹理与斑点
  for (x, y, r) in ((270, 205, 15), (310, 185, 18), (350, 200, 16),
    (265, 250, 14), (305, 240, 20), (350, 248, 18), (385, 232, 14),
    (285, 288, 16), (330, 285, 18), (372, 278, 14)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#8A3E2A"), stroke: 0.8pt + rgb("#5E2A1C"))
  }
  for (x, y) in ((290, 215), (335, 210), (360, 262), (300, 270), (325, 198), (275, 262)) {
    draw.circle(P(x, y), radius: 7 * u, fill: rgb("#1E1A18"), stroke: none)
  }

  // ================= 面板 k：瓢虫状成虫背面（灰底） =================
  draw.content(P(590, 18), anchor: "west", text(size: 30pt, weight: "bold")[k])
  draw.rect(P(600, 62), P(1170, 472), fill: rgb("#7E7E7E"), stroke: none)
  // 身体（橙红色椭圆，高光）
  let cx = 875
  let cy = 255
  // 六足
  for (x, y, ex, ey) in ((760, 185, 710, 150), (750, 240, 700, 235), (755, 310, 705, 330),
    (935, 175, 985, 150), (945, 245, 995, 245), (930, 320, 980, 340)) {
    draw.line(P(x, y), P((x + ex) / 2 + 6, (y + ey) / 2 - 8), P(ex, ey), stroke: 4pt + rgb("#8A4A2A"))
  }
  // 触角
  draw.line(P(730, 275), P(690, 268), P(660, 255), stroke: 3.4pt + rgb("#8A4A2A"))
  draw.line(P(730, 300), P(690, 305), P(660, 320), stroke: 3.4pt + rgb("#8A4A2A"))
  // 鞘翅（大椭圆）
  draw.circle(P(cx, cy), radius: 150 * u, fill: rgb("#C85A2E"), stroke: 1.4pt + rgb("#6E2A12"))
  // 头部半圆（左）
  draw.circle(P(cx - 140, cy + 20), radius: 55 * u, fill: rgb("#C85A2E"), stroke: 1.4pt + rgb("#6E2A12"))
  // 中缝与高光
  draw.line(P(cx - 35, cy - 148), P(cx - 10, cy + 148), stroke: 2pt + rgb("#8A3A1E"))
  for (x, y, w, h) in ((cx - 90, cy - 70, 46, 30), (cx + 25, cy - 75, 40, 26),
    (cx - 105, cy + 30, 44, 28), (cx + 30, cy + 35, 42, 28)) {
    draw.circle(P(x, y), radius: 26 * u, fill: rgb("#E8B08A"), stroke: none)
  }
  // 比例尺 1 mm
  draw.line(P(690, 425), P(790, 425), stroke: 3pt + rgb("#FFFFFF"))
  draw.line(P(690, 415), P(690, 435), stroke: 2.4pt + rgb("#FFFFFF"))
  draw.line(P(790, 415), P(790, 435), stroke: 2.4pt + rgb("#FFFFFF"))
  draw.content(P(740, 450), anchor: "center", text(fill: white, size: 20pt)[1 mm])

  // ================= 面板 l：白色纤维上的小蠹（白底） =================
  draw.content(P(1215, 18), anchor: "west", text(size: 30pt, weight: "bold")[l])
  // 白色纤维纹理（浅灰短线）
  for k in range(26) {
    let x = 1210 + calc.rem(k * 37, 150)
    let y = 70 + calc.rem(k * 53, 390)
    draw.line(P(x, y), P(x + 30, y + 12), stroke: 0.8pt + rgb("#D8D8D0"))
  }
  // 虫体（棕褐色，斜向，头朝左下）
  let body = ((1300, 130), (1345, 150), (1360, 200), (1345, 260), (1310, 285),
    (1280, 255), (1270, 200), (1278, 155))
  draw.line(..body.map(p => P(p.at(0), p.at(1))), close: true,
    fill: rgb("#7A5A32"), stroke: 1.2pt + rgb("#4A3418"))
  // 头/前胸
  draw.circle(P(1280, 270), radius: 26 * u, fill: rgb("#5A3E20"), stroke: 1pt + rgb("#3A2810"))
  // 腹部刻点与绒毛
  for i in range(5) {
    draw.line(P(1295 + i * 5, 160 + i * 8), P(1340 - i * 2, 180 + i * 10), stroke: 1pt + rgb("#4A3418"))
  }
  for (x, y) in ((1330, 140), (1352, 165), (1358, 200), (1348, 240), (1285, 145)) {
    draw.line(P(x, y), P(x + 12, y - 10), stroke: 1pt + rgb("#8A6A3A"))
  }
  // 下方黑色霉菌斑块
  for (x, y, r) in ((1290, 450, 38), (1330, 465, 44), (1360, 440, 30), (1265, 470, 24)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#1A1A1A"), stroke: none)
  }
  // 右侧白边
  draw.rect(P(1355, 60), P(1376, 490), fill: rgb("#F5F5F2"), stroke: none)
})
