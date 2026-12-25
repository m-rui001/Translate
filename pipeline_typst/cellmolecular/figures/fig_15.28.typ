// 图 15.28 PCR 产物的琼脂糖凝胶电泳（溴化乙锭染色照片示意）
#import "_kit.typ": *

#fig(632, 1032, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6223
  txtl(P(316, 18), (
    "琼脂糖凝胶",
    "PCR扩增的DNA",
    "产物",
  ), size: fs(48), lh: 1.08, weight: "bold")
  // 泳道编号
  for (i, n) in ("1", "2", "3", "4", "5").enumerate() {
    txt(P(170 + i * 76, 198), n, size: fs(38), weight: "bold")
  }
  // 凝胶黑色背景
  rect(P(130, 232), P(585, 1032), fill: rgb(15, 15, 15), color: rgb(15, 15, 15), lw: 0.5pt)
  // DNA ladder（泳道 1）：一系列亮带
  let ladder_y = (260, 300, 330, 345, 360, 375, 390, 405, 420, 435, 450, 465, 480, 495, 510, 525, 540, 555, 575, 600, 630, 660, 700, 750, 800, 850, 900, 960)
  for (i, y) in ladder_y.enumerate() {
    let w = if i < 3 { 40 } else { 46 }
    let h = if i == 3 { 26 } else if i < 3 { 14 } else { 5 }
    oval(P(190, y), w, h, fill: rgb(235, 235, 235), color: rgb(235, 235, 235), lw: 0.5pt)
  }
  // 左侧分子量标注与虚线
  let marks = ((770, "492"), (820, "369"), (895, "246"), (970, "123"))
  for (y, lab) in marks {
    txt(P(100, y), lab, size: fs(34), weight: "bold", anchor: "right")
    let q = ()
    for k in range(0, 12) {
      let x = 110 + k * 20
      seg(P(x, y), P(x + 11, y), lw: 2.5pt, color: black)
    }
  }
  // 各泳道样品带
  let band(x, y, w, h, br) = {
    oval(P(x, y), w, h, fill: rgb(br, br, br), color: rgb(br, br, br), lw: 0.5pt)
  }
  band(266, 895, 36, 8, 180)
  band(418, 815, 38, 9, 230)
  band(494, 970, 38, 8, 150)
  band(570, 895, 34, 8, 155)
  // 底部极淡带
  band(266, 1020, 34, 4, 40)
  band(342, 1020, 34, 4, 35)
  band(494, 1020, 34, 4, 40)
})
