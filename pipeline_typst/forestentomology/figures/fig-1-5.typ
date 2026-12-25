// 图 1.5 不同目昆虫生态照片（a–e 五幅；矢量示意近似，保留标号与照片编号）
// 原图 1379×1648 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1379
#let PH = 1648
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

// 面板字母与照片编号
#let letter(x, y, s) = draw.content(P(x, y), anchor: "west", text(size: 34pt, weight: "bold")[#s])
#let num(x, y, s) = draw.content(P(x, y), anchor: "east", text(size: 15pt)[#s])

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 面板 a：蜚蠊（白网背景） =================
  let ay0 = 0
  let ay1 = 330
  draw.rect(P(0, ay0), P(PW, ay1), fill: rgb("#C9D2D8"), stroke: none)
  // 白色网纹（细线斜交）
  for k in range(28) {
    draw.line(P(k * 52, ay0), P(k * 52 + 140, ay1), stroke: 0.6pt + rgb("#EDF2F5"))
    draw.line(P(k * 52 + 140, ay0), P(k * 52, ay1), stroke: 0.6pt + rgb("#EDF2F5"))
  }
  // 蜚蠊（红褐色，体长椭圆 + 长触角 + 六足，朝左）
  let cx = 640
  let cy = 170
  // 足
  for (x, y, ex, ey) in ((540, 170, 430, 110), (560, 200, 450, 260), (640, 210, 620, 300),
    (700, 195, 760, 265), (730, 170, 830, 120), (640, 140, 660, 70)) {
    draw.line(P(x, y), P((x + ex) / 2 - 10, (y + ey) / 2 + 10), P(ex, ey), stroke: 5pt + rgb("#5A2A18"))
    draw.line(P(x, y), P((x + ex) / 2 - 10, (y + ey) / 2 + 10), P(ex, ey), stroke: 2.4pt + rgb("#8A4A2A"))
  }
  // 腹（长椭圆，红褐）
  draw.line(P(450, 155), P(520, 125), P(650, 120), P(760, 140), P(820, 170),
    P(770, 205), P(650, 215), P(520, 205), P(455, 185), close: true,
    fill: rgb("#7A3A22"), stroke: 1.2pt + rgb("#4A2010"))
  // 翅（半透明浅褐，带纹）
  draw.line(P(520, 150), P(690, 132), P(810, 160), P(660, 185), P(530, 180), close: true,
    fill: rgb("#A86848"), stroke: 0.8pt + rgb("#6A3A22"))
  for i in range(4) {
    draw.line(P(560 + i * 40, 148 + i * 2), P(620 + i * 40, 178 + i * 1), stroke: 0.7pt + rgb("#6A3A22"))
  }
  // 前胸（盾状）
  draw.line(P(430, 140), P(480, 120), P(510, 140), P(500, 190), P(455, 200), P(425, 170), close: true,
    fill: rgb("#9A4A28"), stroke: 1.2pt + rgb("#4A2010"))
  // 头 + 触角
  draw.circle(P(420, 168), radius: 26 * u, fill: rgb("#5A2A18"), stroke: 1pt + rgb("#3A1808"))
  draw.line(P(400, 160), P(330, 130), P(240, 120), stroke: 3pt + rgb("#5A2A18"))
  draw.line(P(400, 176), P(320, 180), P(230, 200), stroke: 3pt + rgb("#5A2A18"))
  letter(28, 40, "a")
  num(990, 300, "5512030")

  // ================= 面板 b：螳螂捕食草蛉（深色背景） =================
  let by0 = 340
  let by1 = 680
  draw.rect(P(0, by0), P(PW, by1), fill: rgb("#1E2A20"), stroke: none)
  // 背景暗绿/棕斑
  for (x, y, r) in ((200, 500, 120), (1050, 600, 150), (600, 640, 130), (1180, 420, 90)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#2A3A2A"), stroke: none)
  }
  // 螳螂（绿色，身体斜向右下，前足举起）
  let mx = 520
  let my = 510
  // 腹/胸（绿色长条）
  draw.line(P(mx - 120, my + 70), P(mx + 60, my + 50), P(mx + 220, my + 95), P(mx + 260, my + 135),
    P(mx + 150, my + 150), P(mx + 20, my + 115), P(mx - 100, my + 108), close: true,
    fill: rgb("#6E9E3A"), stroke: 1.2pt + rgb("#2E4A18"))
  // 翅（浅绿，带脉）
  draw.line(P(mx + 20, my + 55), P(mx + 200, my + 78), P(mx + 300, my + 120),
    P(mx + 180, my + 125), P(mx + 40, my + 95), close: true,
    fill: rgb("#8AB84A"), stroke: 0.8pt + rgb("#3A5A20"))
  for i in range(4) {
    draw.line(P(mx + 70 + i * 45, my + 68 + i * 8), P(mx + 100 + i * 45, my + 108 + i * 6),
      stroke: 0.7pt + rgb("#3A5A20"))
  }
  // 前胸（细长绿条，向左上）
  draw.line(P(mx - 120, my + 70), P(mx - 230, my + 20), P(mx - 300, my - 40),
    P(mx - 270, my - 55), P(mx - 180, my - 10), P(mx - 80, my + 35), close: true,
    fill: rgb("#7AAE42"), stroke: 1.2pt + rgb("#2E4A18"))
  // 头（三角，朝左上）与大复眼（黄绿）
  draw.circle(P(mx - 320, my - 55), radius: 42 * u, fill: rgb("#7AAE42"), stroke: 1pt + rgb("#2E4A18"))
  draw.circle(P(mx - 336, my - 70), radius: 18 * u, fill: rgb("#2E2A1A"), stroke: none)
  // 触角
  draw.line(P(mx - 350, my - 85), P(mx - 410, my - 120), stroke: 2.4pt + rgb("#6E9E3A"))
  // 捕捉前足（举起，夹住猎物）
  draw.line(P(mx - 190, my + 5), P(mx - 260, my - 110), P(mx - 350, my - 140),
    stroke: 7pt + rgb("#6E9E3A"))
  draw.line(P(mx - 350, my - 140), P(mx - 380, my - 190), stroke: 5pt + rgb("#6E9E3A"))
  draw.line(P(mx - 250, my - 95), P(mx - 380, my - 110), stroke: 5pt + rgb("#6E9E3A"))
  // 中后足
  for (x, y, ex, ey) in ((mx - 60, my + 90, mx - 130, my + 150), (mx + 90, my + 110, mx + 30, my + 190),
    (mx + 180, my + 130, mx + 170, my + 210)) {
    draw.line(P(x, y), P(ex, ey), stroke: 3.4pt + rgb("#4E7A2A"))
  }
  // 猎物（小型草蛉/蚜，浅灰绿色，位于前足间）
  draw.line(P(mx - 380, my - 145), P(mx - 400, my - 155), P(mx - 415, my - 140),
    P(mx - 400, my - 125), close: true, fill: rgb("#C8D8A8"), stroke: 1pt + rgb("#5A6A3A"))
  draw.line(P(mx - 390, my - 145), P(mx - 450, my - 170), stroke: 1pt + rgb("#C8D8A8"))
  letter(28, 380, "b")
  num(1330, 620, "5438946")

  // ================= 面板 c：蝗虫（浅色背景） =================
  let cy0 = 690
  let cy1 = 1020
  draw.rect(P(0, cy0), P(PW, cy1), fill: rgb("#ECECE4"), stroke: none)
  // 蝗虫（侧视，棕色，朝左）
  let cx = 650
  let cy = 860
  // 后足（长跳跃足）
  draw.line(P(cx + 40, cy + 10), P(cx + 210, cy + 70), P(cx + 330, cy - 30), P(cx + 360, cy - 55),
    stroke: 6pt + rgb("#4A3A22"))
  draw.line(P(cx + 350, cy - 40), P(cx + 430, cy + 65), P(cx + 450, cy + 140), stroke: 3.4pt + rgb("#4A3A22"))
  // 腹（长条）
  draw.line(P(cx - 40, cy - 10), P(cx + 120, cy - 20), P(cx + 250, cy + 15),
    P(cx + 280, cy + 45), P(cx + 140, cy + 50), P(cx - 20, cy + 35), close: true,
    fill: rgb("#8A6A3A"), stroke: 1pt + rgb("#4A3A22"))
  // 翅（浅棕，带斑）
  draw.line(P(cx - 10, cy - 10), P(cx + 140, cy - 45), P(cx + 300, cy - 20),
    P(cx + 330, cy + 15), P(cx + 150, cy + 15), close: true,
    fill: rgb("#A88A52"), stroke: 0.8pt + rgb("#4A3A22"))
  for i in range(4) {
    draw.line(P(cx + 60 + i * 55, cy - 28 + i * 3), P(cx + 80 + i * 55, cy + 10), stroke: 0.7pt + rgb("#4A3A22"))
  }
  // 前胸（盾状）
  draw.line(P(cx - 100, cy - 30), P(cx - 30, cy - 45), P(cx + 0, cy - 20), P(cx - 10, cy + 30),
    P(cx - 80, cy + 35), P(cx - 115, cy + 5), close: true,
    fill: rgb("#7A5A32"), stroke: 1pt + rgb("#4A3A22"))
  // 头 + 复眼 + 触角
  draw.circle(P(cx - 140, cy), radius: 32 * u, fill: rgb("#6E5030"), stroke: 1pt + rgb("#3A2A18"))
  draw.circle(P(cx - 150, cy - 15), radius: 13 * u, fill: rgb("#2E241A"), stroke: none)
  draw.line(P(cx - 165, cy - 25), P(cx - 230, cy - 70), stroke: 2.4pt + rgb("#6E5030"))
  // 前/中足
  draw.line(P(cx - 80, cy + 25), P(cx - 120, cy + 80), P(cx - 100, cy + 120), stroke: 3pt + rgb("#4A3A22"))
  draw.line(P(cx - 30, cy + 30), P(cx - 50, cy + 90), P(cx - 20, cy + 130), stroke: 3pt + rgb("#4A3A22"))
  letter(28, 730, "c")
  num(1330, 980, "5559965")

  // ================= 面板 d：虎甲（金属绿色） =================
  let dy0 = 1030
  let dy1 = 1340
  draw.rect(P(0, dy0), P(PW, dy1), fill: rgb("#E2E6E0"), stroke: none)
  // 虎甲（金属绿，朝左，长足）
  let dx = 620
  let dy = 1190
  // 足（细长）
  for (x, y, ex, ey) in ((dx - 80, dy + 20, dx - 170, dy - 10),
    (dx - 30, dy + 30, dx - 120, dy + 100),
    (dx + 20, dy + 35, dx + 30, dy + 115),
    (dx + 90, dy + 25, dx + 190, dy + 70),
    (dx + 130, dy + 10, dx + 230, dy - 20),
    (dx - 50, dy - 20, dx - 120, dy - 80)) {
    draw.line(P(x, y), P((x + ex) / 2, (y + ey) / 2 + 12), P(ex, ey), stroke: 3.4pt + rgb("#1E3A2A"))
  }
  // 腹（金属绿椭圆）
  draw.line(P(dx - 100, dy - 10), P(dx - 30, dy - 35), P(dx + 120, dy - 30), P(dx + 200, dy),
    P(dx + 130, dy + 30), P(dx - 20, dy + 30), close: true,
    fill: rgb("#2E7A5A"), stroke: 1pt + rgb("#123A2A"))
  // 鞘翅高光条纹
  for i in range(4) {
    draw.line(P(dx - 40 + i * 40, dy - 25 + i * 2), P(dx + 10 + i * 40, dy + 22), stroke: 0.8pt + rgb("#8AE0B8"))
  }
  // 前胸 + 头 + 大眼
  draw.circle(P(dx - 110, dy), radius: 34 * u, fill: rgb("#2E6A50"), stroke: 1pt + rgb("#123A2A"))
  draw.circle(P(dx - 140, dy - 4), radius: 26 * u, fill: rgb("#245A44"), stroke: 1pt + rgb("#123A2A"))
  draw.circle(P(dx - 152, dy - 10), radius: 10 * u, fill: rgb("#16241E"), stroke: none)
  // 上颚与触角
  draw.line(P(dx - 162, dy + 10), P(dx - 200, dy + 25), stroke: 3pt + rgb("#16241E"))
  draw.line(P(dx - 150, dy - 25), P(dx - 210, dy - 70), stroke: 2pt + rgb("#1E3A2A"))
  letter(28, 1070, "d")
  num(1330, 1300, "5369470")

  // ================= 面板 e：石蝇/蟋蟀（白底，棕色） =================
  let ey0 = 1350
  let ey1 = 1648
  draw.rect(P(0, ey0), P(PW, ey1), fill: rgb("#F0F0EC"), stroke: none)
  // 体（棕色，朝左上，翅平叠）
  let ex = 680
  let ey = 1500
  // 六足
  for (x, y, exx, eyy) in ((ex - 130, ey + 10, ex - 200, ey + 70),
    (ex - 70, ey + 25, ex - 140, ey + 105),
    (ex + 10, ey + 25, ex - 20, ey + 120),
    (ex + 100, ey + 20, ex + 150, ey + 105),
    (ex + 170, ey + 5, ex + 250, ey + 45),
    (ex - 110, ey - 10, ex - 170, ey - 60)) {
    draw.line(P(x, y), P((x + exx) / 2, (y + eyy) / 2 + 6), P(exx, eyy), stroke: 3pt + rgb("#4A3220"))
  }
  // 腹/翅（细长椭圆，带脉纹）
  draw.line(P(ex - 150, ey - 25), P(ex - 60, ey - 45), P(ex + 140, ey - 25),
    P(ex + 250, ey + 10), P(ex + 160, ey + 30), P(ex - 40, ey + 20), close: true,
    fill: rgb("#8A6A3E"), stroke: 1pt + rgb("#4A3220"))
  for i in range(5) {
    draw.line(P(ex - 100 + i * 55, ey - 25 + i * 2), P(ex - 60 + i * 55, ey + 15), stroke: 0.8pt + rgb("#4A3220"))
  }
  // 头/前胸 + 长触角
  draw.circle(P(ex - 170, ey - 10), radius: 30 * u, fill: rgb("#6E4E28"), stroke: 1pt + rgb("#3A2810"))
  draw.line(P(ex - 190, ey - 25), P(ex - 300, ey - 90), stroke: 2.6pt + rgb("#4A3220"))
  draw.line(P(ex - 195, ey - 10), P(ex - 320, ey - 20), stroke: 2.6pt + rgb("#4A3220"))
  letter(28, 1390, "e")
})
