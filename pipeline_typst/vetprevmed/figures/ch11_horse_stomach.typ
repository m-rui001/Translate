// =====================================================================
// 图 ch11_horse_stomach —— 马胃分区与食糜密度/酸碱度（非腺部、低/中/高密度层、十二指肠）
// 原图：ch11_horse_stomach.png（1124 × 1036 px）
// 灰度线描胃轮廓 + 4 个着色食糜区 + 6 处文字标注
// =====================================================================
#set page(width: 12cm, height: 1036 / 1124 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1124
#let P(x, y) = (x * u, -y * u)

// 配色
#let bd-green = rgb("#e6f0dc")
#let organ-fill = rgb("#d5d5d5")
#let organ-light = rgb("#ececec")
#let organ-dark = rgb("#bdbdbd")
#let organ-line = rgb("#666666")
#let non-gland = rgb("#9aa39a")
#let low-green = rgb("#57a862")
#let mid-green = rgb("#4aa42a")
#let high-tan = rgb("#c9a06a")
#let duo-grey = rgb("#8f8f8f")
#let yellow-txt = rgb("#ffd23f")
#let white = rgb("#ffffff")

// 白字标签（带深色细描边以贴近原图）
#let wlab(cx, cy, lines, size: 10pt) = {
  let s = lines.at(0)
  for l in lines.slice(1) { s = s + "#linebreak()" + l }
  let parts = lines
  let c = [#parts.at(0)]
  for p in parts.slice(1) { c = [#c#linebreak()#p] }
  draw.content(P(cx, cy), anchor: "center", text(size: size, weight: "bold", fill: white, stroke: 0.5pt + rgb("#333333"))[#c])
}
// 黄字标签（黑描边）
#let ylab(cx, cy, lines, size: 10pt) = {
  let parts = lines
  let c = [#parts.at(0)]
  for p in parts.slice(1) { c = [#c#linebreak()#p] }
  draw.content(P(cx, cy), anchor: "center", text(size: size, weight: "bold", fill: yellow-txt, stroke: 0.7pt + rgb("#111111"))[#c])
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1124, 1036), fill: white, stroke: none)

  // 浅绿外框 + 白色内底
  draw.rect(P(10, 10), P(1114, 1026), fill: bd-green, stroke: none)
  draw.rect(P(60, 44), P(1064, 952), fill: white, stroke: none)

  // ============ 食管（顶部小管） ============
  draw.catmull(P(468, 42), P(548, 42), P(576, 120), P(584, 210), P(540, 214), P(520, 140), P(480, 80), close: true, fill: organ-light, stroke: (paint: organ-line, thickness: 2.4pt))

  // ============ 胃主体（灰度轮廓） ============
  // 大弯侧 + 上部
  draw.catmull(
    P(150, 470), P(170, 340), P(220, 200), P(310, 100), P(420, 55), P(520, 75),
    P(590, 150), P(606, 260), P(580, 360), P(520, 420), P(480, 500),
    P(470, 590), P(520, 650), P(620, 690), P(700, 700), P(740, 760),
    P(720, 840), P(640, 900), P(520, 930), P(390, 930), P(270, 890),
    P(190, 800), P(150, 680), P(140, 570),
    close: true, fill: organ-fill, stroke: (paint: organ-line, thickness: 3.0pt),
  )
  // 内部浅色褶皱（上腔）
  draw.catmull(P(300, 180), P(400, 110), P(500, 120), P(550, 200), P(520, 300), P(430, 340), P(330, 300), P(280, 240), close: true, fill: organ-light, stroke: (paint: rgb("#8a8a8a"), thickness: 1.6pt))
  draw.catmull(P(340, 210), P(420, 160), P(490, 180), P(510, 250), P(450, 300), P(370, 280), close: true, fill: rgb("#f2f2f2"), stroke: (paint: rgb("#9a9a9a"), thickness: 1.2pt))
  // 下部褶皱阴影
  draw.catmull(P(200, 760), P(300, 850), P(440, 880), P(580, 860), P(650, 800), P(600, 880), P(460, 906), P(300, 880), P(210, 800), close: true, fill: organ-dark, stroke: none)

  // ============ 着色食糜区 ============
  // 非腺部（上，灰绿）：鳞状上皮cover
  draw.catmull(P(330, 130), P(420, 95), P(510, 110), P(560, 180), P(548, 280), P(500, 330), P(420, 340), P(350, 300), P(320, 220), close: true, fill: non-gland, stroke: none)
  // 低密度食糜（中上，浅绿）
  draw.catmull(P(235, 330), P(300, 290), P(390, 280), P(440, 310), P(460, 380), P(450, 440), P(390, 470), P(300, 460), P(240, 420), close: true, fill: low-green, stroke: none)
  // 中密度食糜（左下，深绿）
  draw.catmull(P(190, 500), P(260, 460), P(350, 470), P(440, 480), P(480, 540), P(500, 620), P(470, 690), P(390, 720), P(290, 710), P(210, 650), P(180, 570), close: true, fill: mid-green, stroke: none)
  // 高密度液体（右下，棕黄）
  draw.catmull(P(490, 580), P(550, 550), P(620, 580), P(660, 630), P(650, 700), P(590, 740), P(510, 720), P(480, 660), close: true, fill: high-tan, stroke: none)
  // 少量棕色底缘（左侧底部）
  draw.catmull(P(200, 720), P(260, 760), P(330, 780), P(350, 840), P(280, 850), P(205, 800), close: true, fill: high-tan, stroke: none)

  // ============ 十二指肠（右侧弯曲管） ============
  draw.catmull(
    P(600, 330), P(660, 290), P(720, 320), P(740, 400), P(800, 440),
    P(900, 420), P(980, 340), P(1040, 380), P(1060, 470), P(1010, 560),
    P(930, 600), P(850, 570), P(790, 520), P(740, 480), P(710, 540),
    P(700, 600), P(660, 640), P(630, 620), P(670, 570), P(690, 510),
    P(690, 440), P(660, 380), P(620, 380),
    close: true, fill: rgb("#c9c9c9"), stroke: (paint: organ-line, thickness: 2.6pt),
  )
  // 十二指肠内腔阴影
  draw.catmull(P(640, 350), P(690, 340), P(720, 400), P(750, 440), P(830, 470), P(900, 460), P(970, 410), P(1010, 430), P(980, 500), P(920, 540), P(850, 520), P(790, 470), P(720, 430), P(700, 490), P(680, 520), P(650, 500), P(680, 450), P(680, 400), close: true, fill: rgb("#dedede"), stroke: none)

  // ============ 标签色块与文字 ============
  // 非腺部（灰绿底 + 黄字）
  draw.rect(P(318, 238), P(520, 370), fill: rgb("#9aa39a"), stroke: none)
  ylab(419, 303, ("非腺部", "（鳞状上皮）"), size: 11pt)

  // 低密度食糜（浅绿底 + 白字）
  draw.rect(P(240, 388), P(450, 474), fill: low-green, stroke: none)
  wlab(345, 430, ("低密度食糜", "pH 6~7"), size: 10.5pt)

  // 中密度食糜（白字直接写在深绿区上）
  wlab(338, 585, ("中密度食糜", "pH 4~5"), size: 10.5pt)

  // 高密度液体（棕黄底 + 白字）
  draw.rect(P(300, 690), P(612, 802), fill: high-tan, stroke: none)
  wlab(456, 745, ("高密度液体", "pH 1~2"), size: 10.5pt)

  // 十二指肠（灰底 + 黄字）
  draw.rect(P(666, 386), P(834, 448), fill: duo-grey, stroke: none)
  ylab(750, 417, ("十二指肠",), size: 11pt)

  // 正常充盈（底部绿色文字）
  draw.content(P(420, 922), anchor: "center", text(size: 11.5pt, weight: "bold", fill: rgb("#2f7d32"))[正常充盈])
})
