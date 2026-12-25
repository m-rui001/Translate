// 图 18.8：两种一次性口令（OTP）令牌：(a) RSA SecurID 硬件令牌；(b) Google Authenticator 手机应用
// 照片类插图，用矢量示意近似
#set page(width: 16cm, height: 4.19cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let u = W / 1127.0
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(1127, 295), fill: white, stroke: none)
  // ===== (a) RSA SecurID 令牌 =====
  let body = rgb(210, 218, 226)
  let edge = luma(90)
  // 钥匙圈与连接环
  draw.circle(P(201, 137), radius: 18 * u, stroke: (paint: luma(120), thickness: 1.6pt), fill: none)
  draw.circle(P(201, 137), radius: 14 * u, stroke: (paint: luma(170), thickness: 0.8pt), fill: none)
  draw.line(P(217, 128), P(238, 122), stroke: (paint: luma(120), thickness: 2pt))
  draw.line(P(217, 146), P(238, 150), stroke: (paint: luma(120), thickness: 2pt))
  // 主体：左侧圆形头部 + 右侧圆角机身
  draw.circle(P(281, 135), radius: 55 * u, fill: body, stroke: (paint: edge, thickness: 1.2pt))
  draw.rect(P(300, 90), P(470, 180), fill: body, stroke: (paint: edge, thickness: 1.2pt), radius: 0.35)
  draw.rect(P(310, 92), P(470, 100), fill: rgb(228, 234, 240), stroke: none, radius: 0.05)
  // 蓝色圆形标志
  draw.circle(P(281, 135), radius: 40 * u, fill: rgb(45, 55, 130), stroke: none)
  draw.circle(P(275, 124), radius: 35 * u, fill: rgb(75, 95, 165), stroke: none)
  draw.rect(P(252, 116), P(310, 138), fill: rgb(220, 40, 45), stroke: none)
  draw.content(P(281, 125), text(font: "Arial", size: 10pt, fill: white)[*RSA*], anchor: "center")
  draw.content(P(281, 160), text(font: "Arial", size: 7.5pt, fill: white)[SecurID], anchor: "center")
  // 液晶屏
  draw.rect(P(344, 118), P(452, 151), fill: rgb(190, 215, 200), stroke: (paint: luma(80), thickness: 1pt), radius: 0.02)
  draw.content(P(398, 135), text(font: "DejaVu Sans Mono", size: 10pt, fill: luma(40))[159 759], anchor: "center")
  // 机身小标志
  draw.rect(P(390, 158), P(432, 170), fill: rgb(45, 55, 130), stroke: none, radius: 0.02)
  draw.rect(P(418, 158), P(432, 170), fill: rgb(220, 40, 45), stroke: none)
  draw.content(P(425, 164), text(font: "Arial", size: 4.5pt, fill: white)[RSA], anchor: "center")
  // 图注 (a)
  draw.content(P(255, 236), text(size: 10pt)[(a) RSA SecurID 令牌], anchor: "center")

  // ===== (b) Google Authenticator 手机界面 =====
  draw.rect(P(790, 30), P(947, 220), fill: rgb(235, 235, 235), stroke: (paint: luma(180), thickness: 0.8pt), radius: 0.03)
  // 状态栏
  draw.rect(P(790, 30), P(947, 44), fill: luma(25), stroke: none)
  draw.content(P(800, 37), text(font: "Arial", size: 4pt, fill: white)[•••], anchor: "west")
  draw.content(P(868, 37), text(font: "Arial", size: 4.5pt, fill: white)[16:13], anchor: "center")
  draw.content(P(938, 37), text(font: "Arial", size: 4.5pt, fill: white)[100%], anchor: "east")
  // 标题栏
  draw.rect(P(790, 44), P(947, 76), fill: rgb(245, 245, 245), stroke: none)
  draw.content(P(850, 60), text(font: "Arial", size: 7pt, fill: luma(35))[身份验证器], anchor: "center")
  draw.line(P(795, 60), P(810, 60), stroke: (paint: luma(60), thickness: 1pt))
  draw.line(P(928, 56), P(940, 68), stroke: (paint: luma(60), thickness: 1.2pt))
  // 账户卡片
  let card(y1, y2, name, code) = {
    draw.rect(P(797, y1), P(940, y2), fill: white, stroke: (paint: luma(205), thickness: 0.6pt), radius: 0.02)
    draw.content(P(805, y1 + 8), text(font: "Arial", size: 4pt, fill: luma(60))[#name], anchor: "west")
    draw.content(P(805, y1 + 28), text(font: "Arial", size: 10pt, fill: rgb(65, 130, 230))[#code], anchor: "west")
    draw.rect(P(805, y2 - 11), P(863, y2 - 6), fill: luma(220), stroke: none)
    draw.circle(P(931, y2 - 9), radius: 3.5 * u, fill: luma(60), stroke: none)
  }
  card(88, 145, "Google", "022904")
  card(152, 208, "Facebook", "334277")
  // 图注 (b)
  draw.content(P(866, 236), text(size: 10pt)[(b) Google 身份验证器], anchor: "center")
})
