// =====================================================================
// 图 8.32 —— 2015 年 682,000 台 Android 设备下载量的市场份额（矩形树图）
// 原图：figures/8.32.png（760×757 px）
// 色块面积 ∝ 市场份额；大块为品牌（粗体），小块为型号/子品牌。
// 布局按原图主要品牌区域近似：左上方三星、右侧 LG/索尼/摩托罗拉，
// 底部华为/HTC/联想/asus/google/xiaomi 等。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 760
#set page(width: W*1cm, height: 757 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let SG = rgb("#b2a55c")   // 三星橄榄
#let LG = rgb("#7d78c8")   // LG 紫
#let IG = rgb("#5e70d0")   // ige 蓝
#let SN = rgb("#2f9e9e")   // 索尼青
#let MO = rgb("#a9a960")   // 摩托罗拉
#let TL = rgb("#2fa79a")   // 华为/青
#let GR = rgb("#74b87a")   // asus 绿
#let BL = rgb("#5c8fc4")   // verizon 蓝
#let TN = rgb("#c8a06a")   // zte 棕
#let YE = rgb("#d8c070")   // 黄
#let PK = rgb("#e090a0")   // 粉
#let RD = rgb("#d88090")   // 玫红
#let CYB = rgb("#78c8b8")  // 浅青
#let LB = rgb("#8fb8e0")   // 浅蓝
#let LAV = rgb("#c8a8d8")  // 淡紫
#let LEN = rgb("#7b93c8")  // 联想蓝

#let cell(x0, y0, x1, y1, col, lab: none, sub: none, size: 9) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: 1.0pt + rgb("#ffffff"))
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.5pt + rgb("#8a8a8a"))
  if lab != none and (x1 - x0) > 42 and (y1 - y0) > 20 {
    let cx = (x0 + x1) / 2; let cy = (y0 + y1) / 2
    if sub != none and (y1 - y0) > 46 {
      draw.content(P(cx, cy - 8), text(size: size * 1pt)[#lab], anchor: "center")
      draw.content(P(cx, cy + 9), text(size: 6.5pt)[#sub], anchor: "center")
    } else {
      draw.content(P(cx, cy), text(size: size * 1pt)[#lab], anchor: "center")
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(760, 757), fill: white, stroke: none)
  // ===== 左上方：三星大块（内部细分产品块） =====
  cell(20, 20, 350, 520, SG, lab: "三星", size: 18)
  // 三星内部小格（白色细线分隔，近似原图各型号区域）
  for (i, (xa, ya, xb, yb)) in (
    (20, 20, 150, 110), (20, 110, 150, 190), (20, 190, 150, 290), (20, 290, 150, 390),
    (20, 390, 150, 470), (20, 470, 150, 520), (150, 20, 260, 120), (150, 120, 260, 230),
    (150, 230, 260, 330), (150, 330, 260, 440), (150, 440, 260, 520), (260, 20, 350, 150),
    (260, 150, 350, 280), (260, 280, 350, 400), (260, 400, 350, 520),
  ).enumerate() {
    draw.rect(P(xa + 1, ya + 1), P(xb - 1, yb - 1), fill: if calc.rem(i, 2) == 0 { SG } else { rgb("#a89b54") }, stroke: 0.6pt + rgb("#ece8d0"))
  }
  for (x, y, t) in ((28, 40, "GT-I9300"), (28, 130, "SM-G900E"), (28, 235, "GT-I9505"),
                    (28, 330, "GT-I9500"), (28, 445, "SM-N9005"), (28, 495, "GT-N7100")) {
    draw.content(P(x, y), text(size: 8.5pt)[#t], anchor: "west")
  }
  // ===== 右侧：LG / ige / 索尼 / 摩托罗拉 =====
  cell(535, 20, 740, 175, LG, lab: "LG", size: 16)
  for (i, (xa, ya, xb, yb)) in ((535, 20, 640, 75), (535, 75, 640, 130), (640, 20, 740, 100), (640, 100, 740, 175)).enumerate() {
    draw.rect(P(xa + 1, ya + 1), P(xb - 1, yb - 1), fill: if calc.rem(i, 2) == 0 { LG } else { rgb("#726dc0") }, stroke: 0.6pt + rgb("#e6e4ff"))
  }
  draw.content(P(548, 38), text(size: 8pt)[LG-D855], anchor: "west")
  cell(535, 175, 740, 225, IG, lab: "ige", size: 13)
  cell(535, 225, 740, 420, SN, lab: "索尼", size: 16)
  draw.content(P(548, 245), text(size: 8pt)[D6503], anchor: "west")
  draw.content(P(600, 360), text(size: 8pt)[C6803], anchor: "west")
  cell(535, 420, 740, 520, MO, lab: "摩托罗拉", size: 13)
  draw.content(P(548, 445), text(size: 8pt)[XT1032], anchor: "west")
  draw.content(P(620, 470), text(size: 8pt)[XT1058], anchor: "west")
  // ===== 底部第一排 =====
  cell(20, 520, 155, 660, LEN, lab: "lenovo", size: 11)
  cell(20, 660, 155, 740, TL, lab: "huawei", size: 12)
  cell(155, 520, 265, 660, GR, lab: "asus", sub: "K012", size: 11)
  cell(155, 660, 240, 740, rgb("#2e9e8e"), lab: "HTC", size: 10)
  cell(240, 660, 265, 740, rgb("#3aa898"), lab: none)
  cell(265, 520, 370, 620, BL, lab: "verizon", size: 10)
  cell(370, 520, 465, 620, TN, lab: "zte", sub: "Z970", size: 11)
  cell(465, 520, 555, 620, rgb("#8fbf8f"), lab: "semc", sub: "LT26i", size: 11)
  cell(555, 520, 660, 620, YE, lab: "acer", size: 10)
  cell(660, 520, 740, 580, rgb("#c8b080"), lab: "oneplus", size: 8)
  // ===== 底部第二排 =====
  cell(265, 620, 370, 700, PK, lab: "google", sub: "Nexus 7", size: 10)
  cell(265, 700, 370, 740, RD, lab: "xiaomi", size: 9)
  cell(370, 620, 465, 700, rgb("#e09a9a"), lab: "tct", size: 11)
  cell(370, 700, 465, 740, RD, lab: "micromax", size: 8)
  cell(465, 620, 555, 680, rgb("#88b0d0"), lab: "nokia", size: 10)
  cell(465, 680, 555, 740, CYB, lab: "smartfren", size: 8)
  cell(555, 580, 600, 640, rgb("#80b8c8"), lab: none)
  cell(555, 640, 600, 700, LAV, lab: "alps", size: 8)
  cell(555, 700, 600, 740, rgb("#c888a8"), lab: "iris", size: 8)
  cell(600, 620, 660, 700, rgb("#8890e0"), lab: "blu", size: 9)
  cell(600, 580, 660, 620, LAV, lab: "wiki", size: 8)
  cell(660, 580, 740, 620, YE, lab: "高级", size: 9)
  // 右下角小品牌块
  let tiny = (
    (660, 620, 700, 660, rgb("#d8c070"), "intex"), (700, 620, 740, 660, rgb("#8890e0"), "po"),
    (660, 660, 700, 700, rgb("#e09a9a"), "gm"), (700, 660, 740, 700, rgb("#8fbf8f"), "hp"),
    (660, 700, 700, 740, rgb("#80b8c8"), "tecno"), (700, 700, 740, 740, rgb("#c8a06a"), "yu"),
  )
  for (xa, ya, xb, yb, col, t) in tiny {
    cell(xa, ya, xb, yb, col, lab: t, size: 6.5)
  }
})
