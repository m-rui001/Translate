// ============================================================
// 图 4.9：不同研究对电动汽车属性支付意愿（WTP）的比较
// 原图 883×518 px；横向条形图，分三组 15 行
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 9.64cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 883
#let H = 532

#canvas(length: 16cm / 883, {
  rect(0, 0, W, H, fill: white)
  let x0 = 310.0
  let x1 = 850.0
  let kx = (x1 - x0) / 5000.0
  let blue = rgb("#2e75b6")
  let orange = rgb("#ed7d31")
  let green = rgb("#70ad47")

  // 横向比例网格与刻度（0–5000，每 500）
  for i in range(0, 11) {
    let x = x0 + i * 500 * kx
    seg(x, 8, x, 385, col: rgb("#e4e4e4"), w: 0.5pt)
    seg(x, 385, x, 390, col: ink, w: 0.5pt)
    txt(x, 400, str(i * 500), size: 7.2pt, fill: ink)
  }
  txt(580, 418, "支付意愿 [欧元 / 消费者效用*]", size: 8.5pt, fill: ink, weight: "bold")

  // 三个分组的边框、左侧竖条与竖排组名
  let grp(yb0, yb1, gcol, gname) = {
    seg(40, yb0, 862, yb0, col: gcol, w: 1.2pt)
    seg(40, yb1, 862, yb1, col: gcol, w: 1.2pt)
    seg(40, yb0, 40, yb1, col: gcol, w: 1.2pt)
    seg(862, yb0, 862, yb1, col: gcol, w: 1.2pt)
    seg(42, yb0, 42, yb1, col: gcol, w: 1pt)
    seg(54, yb0, 54, yb1, col: gcol, w: 1pt)
    rtxt(48, (yb0 + yb1) / 2, gname, size: 7pt, fill: gcol, weight: "bold")
  }
  grp(8, 143, blue, "环境关注")
  grp(148, 238, orange, "减少时间")
  grp(243, 385, green, "续驶里程")

  // 行数据：分组色、国家、文献、条形起止值、上标号
  let rows = (
    (blue, 26, "德国", "Hackbarth 与 Madlener（2016）", 0, 1460, "1"),
    (blue, 62, "美国与日本", "Tanaka 等（2014）", 0, 56, "1"),
    (blue, 98, "美国", "Hindrue 等（2011）", 0, 3310, "2"),
    (blue, 134, "加拿大", "Potoglou 与 Kanaroglou（2007）", 1800, 4500, "3"),
    (orange, 176, "美国", "Hidrue 等（2011）", 500, 2890, "4"),
    (orange, 205, "德国", "Hackbarth 与 Madlener（2016）", 76, 132, "5"),
    (orange, 230, "荷兰", "Hoen 与 Koetse（2014）", 79, 131, "5"),
    (green, 258, "美国", "Hidrue 等（2011）", 0, 16, "6"),
    (green, 287, "德国", "Hackbarth 与 Madlener（2016）", 24, 56, "6"),
    (green, 316, "荷兰", "Hoen 与 Koetse（2014）", 38, 56, "6"),
    (green, 345, "美国", "Parsons 等（2014）", 25, 56, "6"),
    (green, 374, "丹麦", "Jensen 等（2013）", 33, 56, "6"),
  )
  for (col, yc, ctry, auth, v0, v1, sup) in rows {
    txt(58, yc - 5, ctry, size: 7pt, fill: ink, weight: "bold", anchor: "west")
    txt(300, yc - 5, auth, size: 6.6pt, fill: ink, anchor: "east")
    let xa = x0 + v0 * kx
    let xb = x0 + v1 * kx
    rect(xa, yc - 10, calc.max(2.5, xb - xa), 9, fill: col)
    txt(xb + 5, yc - 14, sup, size: 6pt, fill: ink, anchor: "west")
  }

  // 底部灰色脚注框
  rect(255, 432, 615, 95, fill: rgb("#dddddd"))
  txt(266, 448, "*消费者效用：", size: 7pt, fill: ink, weight: "bold", anchor: "west")
  txt(338, 463, "1 二氧化碳减排1%", size: 7pt, fill: ink, anchor: "west")
  txt(338, 481, "2 污染减排95%", size: 7pt, fill: ink, anchor: "west")
  txt(338, 499, "3 二氧化碳减排90%", size: 7pt, fill: ink, anchor: "west")
  txt(530, 463, "4 缩短加注时间（小时）", size: 7pt, fill: ink, anchor: "west")
  txt(530, 481, "5 缩短加注时间（分钟）", size: 7pt, fill: ink, anchor: "west")
  txt(530, 499, "6 边际公里", size: 7pt, fill: ink, anchor: "west")
})
