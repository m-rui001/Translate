#import "../_vec_common.typ": *
// 乌克兰城市距离的 MDS 排序图（PCo1 vs PCo2）
#fig(960, 640, 12 / 960, P => {
  gpanel(P, 80, 35, 930, 570, xg: (140, 230, 320, 410, 500, 590, 680, 770, 860, 925), yg: (60, 165, 270, 375, 480, 560))
  let blue = rgb("#1f5fb0")
  // MDS 坐标（由原图量取）
  let pts = (("Uzhhorod", 100, 250), ("Lviv", 105, 365), ("Ternopil", 190, 305), ("Ivano-Frankivsk", 180, 280),
    ("Chernivtsi", 215, 250), ("Khmelnytskyi", 280, 305), ("Rivne", 270, 365), ("Lutsk", 220, 410),
    ("Vinnytsia", 400, 270), ("Zhytomyr", 340, 360), ("Chernihiv", 420, 460), ("Sumy", 520, 460), ("Kyiv", 400, 310),
    ("Hostomel", 380, 430), ("Cherkasy", 500, 330), ("Poltava", 550, 330), ("Kharkiv", 640, 460), ("Kropyvnytskyi", 510, 270),
    ("Dnipro", 620, 290), ("Zaporizhzhia", 610, 240), ("Melitopol", 650, 200), ("Mariupol", 780, 220),
    ("Volnovakha", 760, 260), ("Donetsk", 760, 310), ("Kramatorsk", 730, 330), ("Luhansk", 740, 390),
    ("Izium", 640, 370), ("Mykolaiv", 480, 200), ("Kherson", 520, 220), ("Odesa", 400, 180),
    ("ostriv Zmiinyi", 380, 115), ("Simferopol", 740, 110), ("Sevastopol", 705, 75))
  for (s, x, y) in pts {
    draw.circle(P(x, y), radius: 2.6pt, fill: black, stroke: none)
    t(P, x - 4, y - 14, s, size: 7.4pt, fill: blue)
  }
  t(P, 500, 615, [PCo1], size: 10pt, anchor: "center")
  t(P, 28, 300, [PCo2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((160, [-500]), (300, [-250]), (480, [0]), (660, [250]), (880, [500])) { t(P, x, 590, s, size: 8pt, anchor: "center") }
  for (y, s) in ((560, [-200]), (400, [0]), (240, [200]), (75, [400])) { t(P, 70, y, s, size: 8pt, anchor: "end") }
})
