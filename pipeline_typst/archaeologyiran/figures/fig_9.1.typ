// =====================================================================
// 图 9.1 —— 伊朗与中亚主要文化区、遗址与青金石路线图
// 原图：figures/fig_9.1.jpg（1136×808）
// 原图版式为横置（地图旋转 90°）：左侧为地形晕渲底图、遗址点 61–103
// 与青金石贸易路线；右侧为编号 61–103 的遗址名列表（竖排），
// 顶部为图例（North-east sites 粉红、South-east sites 绿、Lapis sources 蓝、
// Major routes 粗虚线、Lapis routes 蓝色虚线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1136
#let H = 808
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.4pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let land = rgb("#eeeeee")
#let sea = rgb("#9e9e9e")
#let pink = rgb("#c76b9a")
#let green = rgb("#3f9e7a")
#let blue = rgb("#2b6cb0")
#let thin = (paint: ink, thickness: 0.45pt)

#let dot(x, y, col, n, r: 6) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: (paint: white, thickness: 0.5pt))
  draw.content(P(x, y), text(size: 5.2pt, fill: white)[#n], anchor: "center")
}
#let site_txt(x, y, s) = draw.content(P(x, y), text(size: 5.4pt)[#s], anchor: "west")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：地图（旋转 90°，北在左） =================
  // 海（左侧/下方）
  draw.line(P(0, 0), P(600, 0), P(600, 808), P(0, 808), close: true, fill: rgb("#d8d8d8"), stroke: thin)
  // 里海（左中，竖长）
  draw.line(P(46, 330), P(70, 250), P(100, 190), P(130, 170), P(150, 210), P(142, 300), P(120, 390), P(84, 430), P(54, 400), close: true, fill: sea, stroke: thin)
  // 波斯湾（左下至下中）
  draw.line(P(160, 540), P(230, 570), P(320, 640), P(400, 700), P(470, 760), P(450, 800), P(360, 760), P(280, 690), P(200, 620), close: true, fill: sea, stroke: thin)
  // 阿曼海（右下）
  draw.line(P(460, 700), P(560, 690), P(600, 720), P(590, 808), P(480, 808), P(450, 760), close: true, fill: sea, stroke: thin)
  // 陆地大块（伊朗高原/中亚）
  draw.line(P(120, 20), P(590, 20), P(595, 560), P(560, 680), P(470, 700), P(400, 660), P(310, 590), P(220, 520), P(160, 420), P(130, 300), P(100, 150), close: true, fill: land, stroke: thin)
  // 山地阴影（灰线带）
  for i in range(7) {
    draw.line(P(180 + i * 12, 110), P(230 + i * 10, 180), P(290 + i * 12, 270), P(350 + i * 10, 360), P(420 + i * 8, 440), stroke: (paint: rgb("#bdbdbd"), thickness: 1.4pt))
    draw.line(P(320 + i * 10, 520), P(380 + i * 8, 580), P(440 + i * 8, 620), stroke: (paint: rgb("#c8c8c8"), thickness: 1.2pt))
  }
  // 文本：海名（竖排）
  draw.content(P(100, 300), rotate(-90deg, reflow: true, text(size: 8.0pt, fill: rgb("#444444"))[里海]), anchor: "center")
  draw.content(P(310, 680), rotate(-90deg, reflow: true, text(size: 8.0pt, fill: rgb("#444444"))[波斯湾]), anchor: "center")
  draw.content(P(530, 770), rotate(-90deg, reflow: true, text(size: 7.2pt, fill: rgb("#444444"))[阿曼湾]), anchor: "center")
  // 印度河（左下）
  draw.line(P(70, 80), P(60, 140), P(44, 200), P(30, 260), stroke: (paint: rgb("#4a7fa5"), thickness: 1.0pt))
  draw.content(P(40, 170), rotate(-90deg, reflow: true, text(size: 5.4pt)[Indus]), anchor: "center")

  // ================= 路线 =================
  // 青金石路线（蓝色虚线）
  let bdash = (paint: blue, thickness: 0.9pt, dash: (5pt, 3pt))
  draw.line(P(250, 220), P(300, 260), P(360, 300), P(420, 350), P(470, 390), P(520, 420), stroke: bdash)
  draw.line(P(470, 390), P(500, 340), P(510, 280), P(500, 240), stroke: bdash)
  draw.line(P(500, 240), P(520, 180), P(540, 140), stroke: bdash)
  draw.line(P(420, 350), P(400, 420), P(400, 480), stroke: bdash)
  // 主要路线（灰色虚线）
  draw.line(P(180, 360), P(260, 340), P(340, 330), P(430, 340), P(510, 360), stroke: (paint: rgb("#777777"), thickness: 1.0pt, dash: (6pt, 4pt)))
  draw.line(P(300, 440), P(360, 400), P(430, 380), P(500, 360), stroke: (paint: rgb("#777777"), thickness: 1.0pt, dash: (6pt, 4pt)))
  draw.line(P(360, 240), P(430, 270), P(500, 300), stroke: (paint: rgb("#777777"), thickness: 1.0pt, dash: (6pt, 4pt)))

  // ================= 遗址点（按原图大致位置） =================
  // 东北组（粉红）61–75
  dot(210, 380, pink, "61"); dot(196, 350, pink, "62"); dot(220, 340, pink, "63"); dot(240, 360, pink, "64"); dot(230, 310, pink, "65")
  dot(270, 360, pink, "66"); dot(285, 350, pink, "67"); dot(300, 345, pink, "68"); dot(315, 350, pink, "69"); dot(330, 360, pink, "70")
  dot(350, 340, pink, "71"); dot(370, 350, pink, "72"); dot(430, 320, pink, "73"); dot(450, 320, pink, "74"); dot(480, 310, pink, "75")
  // 东南组（绿）85–96
  dot(360, 420, green, "85"); dot(380, 440, green, "86"); dot(400, 430, green, "87"); dot(420, 420, green, "88"); dot(440, 430, green, "89")
  dot(460, 420, green, "90"); dot(480, 430, green, "91"); dot(500, 440, green, "92"); dot(520, 450, green, "93"); dot(540, 440, green, "94")
  dot(560, 450, green, "95"); dot(520, 490, green, "96")
  // 其他组 76–84（粉/绿）
  dot(480, 400, pink, "76"); dot(500, 400, pink, "77"); dot(520, 400, pink, "78"); dot(540, 400, pink, "79"); dot(560, 400, pink, "80")
  dot(420, 480, green, "81"); dot(440, 500, green, "82"); dot(460, 520, green, "83"); dot(480, 540, green, "84")
  // 97–103（上方/左）
  dot(250, 180, blue, "97"); dot(280, 200, blue, "98"); dot(310, 160, green, "99"); dot(330, 190, green, "100"); dot(350, 170, green, "101"); dot(380, 200, green, "102"); dot(360, 230, green, "103")

  // ================= 右侧：图例与遗址列表（竖排，自下而上） =================
  // 图例
  let legend_y = 760
  draw.circle(P(640, 300), radius: 7 * u, fill: pink, stroke: none)
  draw.circle(P(640, 320), radius: 7 * u, fill: green, stroke: none)
  draw.circle(P(640, 340), radius: 7 * u, fill: blue, stroke: none)
  draw.line(P(640, 360), P(640, 390), stroke: (paint: rgb("#777777"), thickness: 1.0pt, dash: (6pt, 4pt)))
  draw.line(P(640, 400), P(640, 430), stroke: (paint: blue, thickness: 1.0pt, dash: (5pt, 3pt)))
  // 图例文字（竖排）
  let vtext(x, y, s, sz: 6.4pt) = draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: sz)[#s]), anchor: "center")
  vtext(612, 330, "东北部遗址")
  vtext(590, 330, "东南部遗址")
  vtext(568, 330, "青金石 sources")
  vtext(544, 330, "Major 路线")
  vtext(520, 330, "青金石 路线")

  // 列表（4 列竖排，x 坐标递增，y 从下往上）
  let col1 = ("61 Rud-i Biyaban", "62 Samarra", "63 Sange-e Chakhmāq", "64 Sarzān", "65 Sari-Sang", "66 沙赫达德", "67 沙赫达德", "68 沙赫里·索赫塔", "69 沙赫里·索赫塔", "70 沙赫里·索赫塔", "71 沙赫里·索赫塔", "72 Shortughai")
  let col2 = ("73 Spidej", "74 苏萨", "75 塔勒·伊布利斯", "76 塔勒·马利扬", "77 Tarut", "78 Tell Abraq", "79 Tell Brak", "80 Tellum el-Marra", "81 Tepe Bori", "82 Tepe Chalow", "83 Tepe Damghani", "84 Tepe Dambani")
  let col3 = ("85 Tepe Dasht", "86 Tepe Eshgh", "87 Tepe Gawra", "88 泰佩·吉延", "89 Tepe Graziani", "90 泰佩·希萨尔", "91 Tepe Kharqush", "92 Tepe Masuyan", "93 Tepe Salak", "94 泰佩·叶海亚", "95 Tepeh Fetzi", "96 Thebes")
  let col4 = ("97 Troy", "98 Tureng Tepe", "99 Ugari", "100 乌尔", "101 乌鲁克", "102 Yarim Tepe", "103 扎格赫")
  let colx = (700, 800, 900, 1000)
  for (ci, lst) in (col1, col2, col3, col4).enumerate() {
    for (ri, item) in lst.enumerate() {
      let yy = 730 - ri * 44
      draw.content(P(colx.at(ci) + 20, yy), rotate(-90deg, reflow: true, text(size: 6.2pt)[#item]), anchor: "start")
    }
  }
  // 边框
  draw.rect(P(2, 2), P(594, 806), stroke: thin)
  draw.rect(P(600, 2), P(1134, 806), stroke: thin)

  // 比例尺（左下）
  draw.line(P(40, 760), P(140, 760), stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(90, 748), text(size: 5.0pt)[500 km], anchor: "center")
})