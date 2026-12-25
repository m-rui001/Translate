#import "../_vec_common.typ": *
// 乌克兰城市距离的 MDS 第二视图（PCo1 vs PCo2）
#fig(960, 640, 12 / 960, P => {
  gpanel(P, 80, 35, 930, 570, xg: (140, 230, 320, 410, 500, 590, 680, 770, 860, 925), yg: (60, 165, 270, 375, 480, 560))
  let blue = rgb("#1f5fb0")
  let pts = (("Uzhhorod", 105, 330), ("Lviv", 120, 240), ("Ternopil", 200, 235), ("Ivano-Frankivsk", 170, 280),
    ("Chernivtsi", 250, 225), ("Khmelnytskyi", 320, 240), ("Rivne", 290, 160), ("Lutsk", 270, 105),
    ("Vinnytsia", 430, 230), ("Zhytomyr", 430, 155), ("Chernihiv", 600, 80), ("Sumy", 700, 75), ("Kyiv", 490, 105),
    ("Hostomel", 470, 130), ("Cherkasy", 550, 150), ("Poltava", 620, 125), ("Kharkiv", 690, 110), ("Kropyvnytskyi", 490, 205),
    ("Dnipro", 670, 205), ("Zaporizhzhia", 590, 300), ("Melitopol", 720, 280), ("Mariupol", 810, 250),
    ("Volnovakha", 790, 190), ("Donetsk", 800, 125), ("Kramatorsk", 780, 155), ("Luhansk", 850, 150),
    ("Izium", 770, 95), ("Mykolaiv", 450, 340), ("Kherson", 520, 380), ("Odesa", 410, 420),
    ("ostriv Zmiinyi", 410, 470), ("Simferopol", 700, 440), ("Sevastopol", 640, 485))
  for (s, x, y) in pts {
    draw.circle(P(x, y), radius: 2.6pt, fill: black, stroke: none)
    t(P, x - 4, y - 14, s, size: 7.4pt, fill: blue)
  }
  t(P, 500, 615, [PCo1], size: 10pt, anchor: "center")
  t(P, 28, 300, [PCo2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((160, [-500]), (300, [-250]), (480, [0]), (660, [250]), (880, [500])) { t(P, x, 590, s, size: 8pt, anchor: "center") }
  for (y, s) in ((560, [-400]), (400, [-200]), (240, [0]), (80, [200])) { t(P, 70, y, s, size: 8pt, anchor: "end") }
})
