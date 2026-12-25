// 图 2.13 脱水缩合与水解反应
#import "_kit.typ": *

// 单体方块
#let block(P, x, y, w, h, fill, label: none) = {
  rect(P(x, y), P(x + w, y + h), fill: fill, color: black, lw: 3pt, r: 5)
  if label != none {
    txt(P(x + w / 2, y + h / 2), label, size: 19.67pt, weight: "bold")
  }
}

#fig(1209, 418, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5176
  let blue = rgb(20, 40, 220)
  // 上排：聚合物 + H + 单体
  txt(P(35, 55), "HO-", size: fs(70), weight: "bold", anchor: "left")
  block(P, 115, 22, 185, 55, rgb(160, 160, 160))
  seg(P(300, 50), P(345, 50), lw: 4pt, color: black)
  block(P, 345, 22, 185, 55, rgb(185, 185, 185))
  seg(P(530, 50), P(560, 50), lw: 4pt, color: black)
  block(P, 560, 22, 185, 55, rgb(205, 205, 205))
  // 末端 H + 加号 + 单体
  txt(P(800, 50), "H", size: fs(68), weight: "bold", fill: blue)
  txt(P(853, 50), "+", size: fs(68), weight: "bold", fill: blue)
  seg(P(900, 50), P(925, 50), lw: 4pt, color: black)
  rect(P(925, 22), P(1175, 77), fill: rgb(235, 235, 235), color: black, lw: 4pt)
  txt(P(1050, 50), "单体", size: fs(50), weight: "bold")
  // 中间双向箭头
  let axt = 650
  seg(P(axt, 110), P(axt, 320), lw: 5pt, color: black)
  poly((P(axt, 350), P(axt - 16, 315), P(axt + 16, 315)), close: true, fill: black, color: black, lw: 0.5pt)
  let axb = 675
  seg(P(axb, 320), P(axb, 110), lw: 5pt, color: black)
  poly((P(axb, 85), P(axb - 16, 120), P(axb + 16, 120)), close: true, fill: black, color: black, lw: 0.5pt)
  // 左说明
  txtl(P(130, 130), ("凝结，或", "脱水合成", "（除水）反应"), size: fs(46), lh: 1.08, weight: "bold", style: "italic")
  txt(P(130, 130), "缩合，", size: fs(46), weight: "bold", style: "italic")
  txt(P(130, 180), "脱水合成", size: fs(46), weight: "bold", style: "italic")
  // 右说明
  txtl(P(790, 145), ("水解（水", "加成）反应"), size: fs(46), lh: 1.08, weight: "bold", style: "italic")
  txt(P(790, 145), "水解", size: fs(46), weight: "bold", style: "italic")
  // 下排：四聚体 + H + HOH
  txt(P(35, 365), "HO-", size: fs(70), weight: "bold", anchor: "left")
  block(P, 115, 335, 185, 55, rgb(160, 160, 160))
  seg(P(300, 362), P(345, 362), lw: 4pt, color: black)
  block(P, 345, 335, 185, 55, rgb(175, 175, 175))
  seg(P(530, 362), P(560, 362), lw: 4pt, color: black)
  block(P, 560, 335, 185, 55, rgb(185, 185, 185))
  seg(P(745, 362), P(775, 362), lw: 4pt, color: black)
  block(P, 775, 335, 185, 55, rgb(200, 200, 200))
  txt(P(1005, 362), "H", size: fs(68), weight: "bold", fill: blue)
  txt(P(1068, 362), "+", size: fs(68), weight: "bold")
  txt(P(1130, 362), "HOH", size: fs(68), weight: "bold", fill: blue)
})
