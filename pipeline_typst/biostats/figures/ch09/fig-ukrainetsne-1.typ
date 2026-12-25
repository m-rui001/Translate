#import "../_vec_common.typ": *
// 乌克兰城市距离的 t-SNE 嵌入（PCo1 vs PCo2）
#fig(960, 640, 12 / 960, P => {
  gpanel(P, 300, 35, 760, 570, xg: (370, 480, 590, 700), yg: (60, 165, 270, 375, 480, 560))
  let blue = rgb("#1f5fb0")
  let pts = (("Donetsk", 560, 75), ("Mariupol", 640, 75), ("Volnovakha", 545, 105), ("Melitopol", 600, 115),
    ("Luhansk", 520, 125), ("Zaporizhzhia", 545, 140), ("Simferopol", 690, 135), ("Kramatorsk", 540, 170),
    ("Kherson", 630, 170), ("Sevastopol", 690, 170), ("Izium", 470, 200), ("Dnipro", 560, 200),
    ("ostriv Zmiinyi", 600, 200), ("Odesa", 640, 200), ("Kharkiv", 450, 215), ("Kropyvnytskyi", 520, 230),
    ("Mykolaiv", 610, 240), ("Sumy", 430, 265), ("Poltava", 480, 275), ("Cherkasy", 400, 310),
    ("Chernihiv", 390, 355), ("Kyiv", 470, 355), ("Hostomel", 400, 410), ("Vinnytsia", 330, 450),
    ("Zhytomyr", 440, 450), ("Khmelnytskyi", 330, 490), ("Rivne", 450, 490), ("Ternopil", 390, 520),
    ("Ivano-Frankivsk", 330, 550), ("Lutsk", 540, 520), ("Lviv", 530, 550), ("Chernivtsi", 340, 590),
    ("Uzhhorod", 480, 590))
  for (s, x, y) in pts {
    draw.circle(P(x, y), radius: 2.4pt, fill: black, stroke: none)
    t(P, x + 2, y - 8, s, size: 7pt, fill: blue)
  }
  t(P, 520, 615, [PCo1], size: 10pt, anchor: "center")
  t(P, 262, 300, [PCo2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((360, [-20]), (450, [0]), (560, [20])) { t(P, x, 590, s, size: 8pt, anchor: "center") }
  for (y, s) in ((75, [50]), (165, [25]), (270, [0]), (375, [-25]), (480, [-50])) { t(P, 290, y, s, size: 8pt, anchor: "end") }
})
