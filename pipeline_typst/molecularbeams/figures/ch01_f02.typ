// 图 1.2：欧洲物理学会（EPS）历史遗址网页截图——法兰克福马克斯·玻恩研究所旧址
// 原图 2212×1082 px；左侧为 English / Deutsch 双语说明文字，右侧为蓝色欧洲地图与 EPS 标识。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 2212
#let H = 1082
#let w-cm = 20
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#let blue = rgb("#1f4e8c")
#let gray = rgb("#d0d0d0")

// 欧洲地图的简化多边形（像素坐标，定性近似轮廓）
#let scandi = ((1385, 20), (1520, 10), (1620, 45), (1655, 120), (1630, 210), (1540, 290), (1450, 330), (1400, 300), (1360, 230), (1330, 160), (1340, 90))
#let uk = ((1235, 270), (1280, 250), (1315, 300), (1330, 390), (1300, 480), (1255, 500), (1215, 440), (1205, 360))
#let iberia = ((1100, 620), (1180, 610), (1235, 640), (1245, 700), (1200, 760), (1140, 745), (1085, 700))
#let france = ((1215, 520), (1290, 490), (1350, 560), (1340, 630), (1270, 650), (1220, 600))
#let central = ((1330, 380), (1440, 360), (1520, 420), (1530, 510), (1440, 560), (1350, 540), (1325, 470))
#let italy = ((1355, 640), (1410, 630), (1445, 720), (1405, 790), (1375, 745), (1345, 700))
#let balkans = ((1450, 590), (1530, 560), (1580, 620), (1560, 700), (1480, 720), (1440, 660))
#let east = ((1520, 350), (1660, 300), (1800, 360), (1900, 480), (1880, 610), (1760, 680), (1650, 650), (1560, 560), (1520, 470))
#let turkey = ((1620, 690), (1720, 670), (1800, 700), (1780, 740), (1680, 760), (1620, 730))
#let iceland = ((1150, 100), (1200, 90), (1220, 140), (1180, 165), (1140, 140))
#let africa = ((980, 900), (1500, 800), (2050, 850), (2212, 1082), (900, 1082))
#let moldova = ((1640, 560), (1670, 560), (1680, 600), (1650, 610))

// 绘制地图块：逐个多边形填色
#let blob(pts, col) = {
  let q = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..q, close: true, fill: col, stroke: none)
}

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 右侧欧洲地图 ----
  blob(africa, gray)
  for pts in (scandi, uk, iberia, france, central, italy, balkans, east, turkey, iceland) {
    blob(pts, blue)
  }
  // 北非上缘与东北方向的灰色陆地边缘
  blob(((1500, 800), (2050, 850), (2212, 1082), (900, 1082), (980, 900)), gray)
  blob(((980, 900), (1500, 800), (1500, 850), (1000, 940)), gray)
  // 地图内部淡淡的国界线（浅蓝白细线，示意）
  for seg in (
    ((1215, 520), (1245, 700)), ((1350, 540), (1280, 620)), ((1440, 560), (1450, 650)),
    ((1520, 420), (1620, 440)), ((1660, 300), (1700, 520)), ((1560, 560), (1700, 560)),
    ((1760, 680), (1800, 760)), ((1440, 360), (1470, 290)),
  ) {
    draw.line(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), stroke: 0.6pt + rgb("#b8c8e0"))
  }
  // 摩尔多瓦/小区域用浅灰示意
  blob(moldova, gray)

  // ---- 右上角 EPS 圆形标识 ----
  let cx = 1990
  let cy = 150
  let r = 110
  draw.rect(P(cx - r, cy - r), P(cx + r, cy + r), fill: rgb("#e8eef7"), stroke: none)
  draw.circle(P(cx, cy), radius: r * 0.95 * u, stroke: 2.2pt + blue, fill: none)
  // 圆内经纬线
  draw.line(P(cx - r * 0.9, cy), P(cx + r * 0.9, cy), stroke: 2.2pt + blue)
  draw.line(P(cx, cy - r * 0.9), P(cx, cy + r * 0.9), stroke: 2.2pt + blue)
  ell(P(cx, cy), r * 0.55 * u, r * 0.9 * u, stroke: 2.2pt + blue, fill: none)
  ell(P(cx, cy), r * 0.9 * u, r * 0.55 * u, stroke: 2.2pt + blue, fill: none)
  // 中央 EPS 字母
  draw.content(P(cx, cy - 4), text(size: 21pt, font: "Arial", fill: blue)[EPS])

  // ---- 左侧英文说明 ----
  let lx = 12
  let tx(size, y, body, col: black, weight: "regular") = draw.content(
    P(lx, y), text(size: size, fill: col, weight: weight, font: "Arial")[#body]
  )
  let body(en, y0) = {
    for (i, line) in en.enumerate() {
      draw.content(P(lx, y0 + i * 22.5), text(size: 7.1pt, font: "Arial")[#line])
    }
  }
  tx(6.2pt, 44, [European Physical Society – EPS Historic Site], col: blue, weight: "bold")
  let en = (
    [This building housed Max Born’s Institute for Theoretical Physics where],
    [key discoveries were made during the period 1919-1922 that contributed],
    [decisively to the development of quantum mechanics. The Institute],
    [launched experiments in 1919 via the molecular beam technique by Otto],
    [Stern, for which he was awarded the 1943 Nobel Prize in Physics.],
    [Experiments done in 1920 by Max Born and Elisabeth Bormann sent a],
    [beam of silver atoms measuring the free-path length in gases and probing],
    [various gases to estimate sizes of molecules. An iconic experiment in 1922],
    [by Otto Stern and Walther Gerlach demonstrated space quantization of],
    [atomic magnetic moments and thereby also, for the first time, of the],
    [quantization of atomic angular momenta. In 1921, Alfred Landé postulated],
    [here the coupling of angular momenta as the basis of the electron],
    [dynamics within atoms. This building is the seat of the Physical Society of],
    [Frankfurt (the oldest in Germany, founded in 1824).],
  )
  // 英文段落（行距约 22px）
  for (i, line) in en.enumerate() {
    draw.content(P(lx, 80 + i * 22.4), text(size: 6.6pt, font: "Arial")[#line])
  }

  // ---- 左侧德文说明 ----
  draw.content(P(lx, 420), text(size: 6.2pt, font: "Arial", fill: blue, weight: "bold")[European Physical Society – EPS Historic Site])
  let de = (
    [In diesem Gebäude wurden in den Jahren 1919 bis 1922 im Institut von Max],
    [Born bahnbrechende physikalische Entdeckungen gemacht, die entscheidend],
    [zur Entwicklung der Quantenmechanik beigetragen haben. Das sind die],
    [Entwicklung der Molekularstrahlmethode im Jahre 1919 durch Otto Stern, für],
    [die er den Nobelpreis für Physik des Jahres 1943 erhielt, sowie der im Jahre],
    [1922 erbrachte experimentelle Nachweis der Richtungsquantelung atomarer],
    [magnetischer Momente durch Otto Stern und Walther Gerlach, die damit auch],
    [erstmals die Drehimpulsquantelung in Atomen nachgewiesen haben. Max Born],
    [zusammen mit Elisabeth Bormann haben hier 1920 erstmals die freie Weglänge],
    [von Atomen in Gasen und die Größe von Molekülen gemessen. Alfred Landé hat],
    [hier 1921 erstmals die Drehimpulskopplung als die Grundlage der],
    [inneratomaren Elektronendynamik postuliert. In diesem Gebäude ist der],
    [Physikalische Verein Frankfurt (der älteste Deutschlands, gegründet 1824), zu],
    [Hause.],
  )
  for (i, line) in de.enumerate() {
    draw.content(P(lx, 458 + i * 22.4), text(size: 6.6pt, font: "Arial")[#line])
  }
})
