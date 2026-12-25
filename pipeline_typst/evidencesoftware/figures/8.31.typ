// =====================================================================
// 图 8.31 —— 2000 年 7 月 12 日 NASA Orbview-2 单粒子翻转时的地球相对位置
// 原图：figures/8.31.png（757×443 px）
// 世界地图轮廓（青色海岸线）+ 经纬网格 + 蓝色“+”标记卫星星下点。
// 大陆轮廓为手工简化折线（近似原图位置）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 11.0
#let u = W / 757
#set page(width: W*1cm, height: 443 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let CY = rgb("#66CCCC")
#let BL = rgb("#0000FF")

// 经度 lon(-180..180) -> x(60..700)，纬度 lat(-90..90) -> y(380..60)
#let range3(a, b, s) = {
  let out = ()
  let n = int((b - a + s - 1) / s)
  for i in range(n) { out.push(a + i * s) }
  out
}
#let pt(lon, lat) = (60 + (lon + 180) / 360 * 640, 380 - (lat + 90) / 180 * 320)
#let poly(pts, close: false) = {
  for i in range(pts.len() - 1) {
    let a = pt(pts.at(i).at(0), pts.at(i).at(1))
    let b = pt(pts.at(i + 1).at(0), pts.at(i + 1).at(1))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.9pt + CY)
  }
  if close {
    let a = pt(pts.at(-1).at(0), pts.at(-1).at(1))
    let b = pt(pts.at(0).at(0), pts.at(0).at(1))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.9pt + CY)
  }
}

#let continents = (
  ((-165,68),(-155,71),(-140,70),(-125,70),(-110,69),(-95,68),(-80,63),(-65,60),(-55,52),(-60,45),(-70,42),(-75,35),(-81,25),(-90,29),(-97,26),(-105,22),(-110,24),(-115,31),(-124,40),(-125,49),(-135,58),(-150,60),(-160,58),(-165,68)),
  ((-80,10),(-70,12),(-60,8),(-50,0),(-35,-5),(-38,-15),(-45,-23),(-55,-30),(-65,-45),(-72,-53),(-75,-40),(-70,-20),(-80,-5),(-80,10)),
  ((-10,36),(-9,43),(-2,48),(5,52),(10,58),(5,60),(18,70),(30,70),(60,68),(90,75),(140,72),(170,68),(180,65),(170,60),(160,60),(140,55),(135,45),(125,40),(120,30),(110,20),(105,10),(100,5),(98,15),(90,22),(80,10),(75,8),(70,22),(60,25),(50,30),(45,40),(35,45),(28,40),(15,40),(5,38),(-5,36),(-10,36)),
  ((30,30),(35,35),(40,40),(50,45),(55,55),(45,60),(35,62),(25,60),(20,50),(15,45),(20,38),(30,30)),
  ((115,-20),(130,-12),(145,-15),(150,-25),(145,-38),(135,-38),(125,-33),(115,-35),(113,-25),(115,-20)),
  ((-50,60),(-45,70),(-25,75),(-20,82),(-30,84),(-50,82),(-60,78),(-55,70),(-50,60)),
)

#context canvas({
  draw.rect(P(0, 0), P(757, 443), fill: white, stroke: none)
  draw.rect(P(60, 60), P(700, 380), stroke: 0.8pt + CY)
  // 经线（每 30°）与纬线（每 30°）
  for lon in range3(-150, 180, 30) {
    let p = pt(lon, -90); let q = pt(lon, 90)
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: rgb("#B0E0E0"), thickness: 0.4pt))
  }
  for lat in range3(-60, 90, 30) {
    let p = pt(-180, lat); let q = pt(180, lat)
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: rgb("#B0E0E0"), thickness: 0.4pt))
  }
  for c in continents { poly(c, close: true) }
  // 星下点（示意：经度约 -60，纬度约 10 附近）
  let sp = pt(10, 10)
  draw.line(P(sp.at(0) - 10, sp.at(1)), P(sp.at(0) + 10, sp.at(1)), stroke: 2.4pt + BL)
  draw.line(P(sp.at(0), sp.at(1) - 10), P(sp.at(0), sp.at(1) + 10), stroke: 2.4pt + BL)
  for lon in range3(-180, 181, 60) {
    let p = pt(lon, -90)
    draw.content(P(p.at(0), 398), text(size: 7pt)[#lon], anchor: "center")
  }
  for lat in range3(-90, 91, 30) {
    let p = pt(-180, lat)
    draw.content(P(52, p.at(1)), text(size: 7pt)[#lat], anchor: "east")
  }
})
