// 图 14.4 瘿蜂（雌雄异型）在两种栎树间的转主生活史示意（照片为矢量示意近似）
// 原图 1377×763 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1377
#let PH = 763
#let W = 15cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 细蓝灰箭头
#let arrow(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: (paint: rgb("#9AA6C0"), thickness: 1.1pt),
  mark: (end: "stealth", fill: rgb("#9AA6C0"), scale: 0.7))

// 两性符号（圆圈 + 箭头/十字）
#let gender(cx, cy, female: true, male: true) = {
  let r = 27
  draw.circle(P(cx - 30, cy), radius: r * u, fill: white, stroke: 2.6pt + rgb("#111111"))
  if male {
    // 右侧雄性符号：右上箭头
    draw.line(P(cx + 4, cy), P(cx + 52, cy - 42), stroke: 2.6pt + rgb("#111111"))
    draw.line(P(cx + 52, cy - 42), P(cx + 52, cy - 18), stroke: 2.6pt + rgb("#111111"))
    draw.line(P(cx + 52, cy - 42), P(cx + 28, cy - 42), stroke: 2.6pt + rgb("#111111"))
  } else {
    draw.circle(P(cx + 32, cy), radius: r * u, fill: white, stroke: 2.6pt + rgb("#111111"))
  }
  if female {
    // 下方雌性符号：下十字
    draw.line(P(cx - 30, cy + r), P(cx - 30, cy + r + 30), stroke: 2.6pt + rgb("#111111"))
    draw.line(P(cx - 46, cy + r + 14), P(cx - 14, cy + r + 14), stroke: 2.6pt + rgb("#111111"))
  }
}

// 树剪影（云朵状树冠 + 树干）
#let tree(cx, cy) = {
  let c = rgb("#111111")
  // 树冠：多个重叠圆
  draw.circle(P(cx - 90, cy - 80), radius: 72 * u, fill: c, stroke: none)
  draw.circle(P(cx - 32, cy - 128), radius: 84 * u, fill: c, stroke: none)
  draw.circle(P(cx + 46, cy - 120), radius: 80 * u, fill: c, stroke: none)
  draw.circle(P(cx + 98, cy - 66), radius: 66 * u, fill: c, stroke: none)
  draw.circle(P(cx - 112, cy - 24), radius: 56 * u, fill: c, stroke: none)
  draw.circle(P(cx + 118, cy - 22), radius: 52 * u, fill: c, stroke: none)
  draw.circle(P(cx + 10, cy - 46), radius: 92 * u, fill: c, stroke: none)
  draw.circle(P(cx - 40, cy - 24), radius: 62 * u, fill: c, stroke: none)
  draw.circle(P(cx + 58, cy - 28), radius: 58 * u, fill: c, stroke: none)
  // 树干
  let trunk = ((cx - 18, cy + 140), (cx - 26, cy + 70), (cx - 8, cy + 20),
    (cx - 54, cy - 30), (cx - 40, cy - 34), (cx, cy + 12),
    (cx + 44, cy - 34), (cx + 58, cy - 30), (cx + 12, cy + 20),
    (cx + 26, cy + 70), (cx + 18, cy + 140))
  draw.line(..trunk.map(p => P(p.at(0), p.at(1))), close: true, fill: c, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左上角：虫瘿照片示意（深绿底 + 黄绿虫瘿团）
  draw.rect(P(6, 8), P(240, 190), fill: rgb("#1C2B12"), stroke: none)
  // 叶片
  draw.line(P(10, 150), P(230, 40), P(230, 170), P(20, 180), close: true,
    fill: rgb("#35511E"), stroke: none)
  // 虫瘿团（黄绿、黄色小球）
  for (x, y, rr, col) in (
    (92, 70, 22, rgb("#D9C43A")), (120, 55, 18, rgb("#E6D45C")),
    (66, 96, 15, rgb("#C9B83A")), (100, 98, 20, rgb("#B9C84A")),
    (135, 88, 15, rgb("#D3C44C")), (78, 128, 18, rgb("#8FAE3A")),
    (112, 126, 17, rgb("#A6BC4A")), (140, 122, 12, rgb("#C9B83A")),
  ) {
    draw.circle(P(x, y), radius: rr * u, fill: col, stroke: 0.5pt + rgb("#5C6B22"))
  }

  // 两棵树
  tree(430, 310)
  tree(1055, 320)
  // 树名
  draw.content(P(430, 520), anchor: "north", text(size: 15pt)[英国栎])
  draw.content(P(430, 578), anchor: "north", text(size: 8pt)[(Quercus])
  draw.content(P(442, 612), anchor: "north", text(size: 8pt)[robur])
  draw.content(P(1065, 512), anchor: "north", text(size: 13pt)[土耳其栎])
  draw.content(P(1065, 566), anchor: "north", text(size: 11pt)[cerris])

  // 顶部中间：双雌符号（无性世代）
  gender(700, 72, female: true, male: false)
  draw.circle(P(760, 72), radius: 27 * u, fill: white, stroke: 2.6pt + rgb("#111111"))
  draw.line(P(737, 99), P(737, 129), stroke: 2.6pt + rgb("#111111"))
  draw.line(P(721, 113), P(753, 113), stroke: 2.6pt + rgb("#111111"))

  // 右上：雌+雄（有性世代）
  gender(1300, 128, female: true, male: true)
  // 中间下方：雌+雄（有性世代）
  gender(760, 590, female: true, male: true)

  // 说明文字
  draw.content(P(420, 100), anchor: "center", text(size: 12pt, align(center)[无性 \ 世代 \ 羽化]))
  draw.content(P(985, 90), anchor: "center", text(size: 12pt, align(center)[无性 \ 世代 \ 春季产卵]))
  draw.content(P(1255, 230), anchor: "center", text(size: 13pt, align(center)[有性 \ 世代 \ 在小型 \ 水泡状虫瘿中发育]))
  draw.content(P(60, 330), anchor: "center", text(size: 13pt, align(center)[无性 \ 世代 \ 在大型 \ 明显的]))
  draw.content(P(44, 492), anchor: "west", text(size: 6.5pt)[虫瘿中发育])
  draw.content(P(635, 445), anchor: "center", text(size: 13pt, align(center)[有性 \ 世代 \ 秋季产卵]))
  draw.content(P(700, 700), anchor: "center", text(size: 13pt, align(center)[有性 \ 世代 \ 羽化并交配]))

  // 箭头（生活史流向）
  arrow((455, 210), (655, 75))    // 英国栎 → 顶部无性
  arrow((465, 455), (640, 545))   // 英国栎 → 下方有性
  arrow((850, 60), (925, 160))    // 顶部无性 → 土耳其栎
  arrow((1130, 220), (1265, 145)) // 土耳其栎 → 右上性别符号
  arrow((905, 575), (1145, 440))  // 下方有性 → 土耳其栎
  arrow((295, 360), (215, 250))   // 英国栎 → 左侧无性符号
  arrow((720, 600), (830, 470))   // 下方性别符号 → 土耳其栎? 原图指向右栎树
})
