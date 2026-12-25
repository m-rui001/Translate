// 图 18.12：CryptoCard 硬件令牌外观（矢量示意近似照片）
#set page(width: 18cm, height: 4.57cm, margin: 0pt)
#set text(font: "Arial", size: 6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18.0
#let u = W / 1127.0
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(1127, 286), fill: white, stroke: none)
  // 令牌外壳（略微倾斜的圆角矩形，近似照片透视）
  draw.line(
    P(445, 56), P(686, 48), P(689, 212), P(450, 223),
    close: true, fill: rgb(232, 232, 232), stroke: (paint: rgb(65, 65, 65), thickness: 1.6pt),
  )
  // 顶部半个灰阶高光
  draw.line(P(452, 58), P(682, 51), stroke: (paint: luma(200), thickness: 1.2pt))
  // 左上 LCD 屏
  draw.rect(P(475, 72), P(609, 97), fill: rgb(150, 180, 205), stroke: (paint: rgb(70, 95, 120), thickness: 1.2pt), radius: 0.04)
  draw.content(P(479, 84), text(font: "DejaVu Sans Mono", size: 8.5pt, fill: rgb(25, 35, 45))[#text("Xn6tK=%;*")], anchor: "west")
  // 左侧 CRYPTOCARD 标志
  draw.rect(P(468, 132), P(562, 151), fill: rgb(35, 55, 120), stroke: none, radius: 0.12)
  draw.content(P(515, 141), text(size: 7.5pt, fill: white)[*CRYPTOCard*], anchor: "center")
  // 键盘按键：3 列数字键 + 右列功能键
  let key(x1, y1, x2, y2, label, fs: 6pt) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: rgb(235, 235, 235), stroke: (paint: rgb(110, 115, 125), thickness: 1pt), radius: 0.05)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, fill: rgb(90, 95, 100), label), anchor: "center")
  }
  // 数字键 1-9、0
  let num = (("1", 567, 103), ("2", 598, 102), ("3", 629, 101), ("4", 567, 128), ("5", 598, 127), ("6", 629, 126), ("7", 567, 153), ("8", 598, 152), ("9", 629, 151), ("0", 598, 177))
  for (l, x, y) in num {
    key(x, y, x + 26, y + 20, text(size: 5.8pt)[#l])
  }
  key(567, 177, 593, 197, text(size: 4.6pt)[CHG #linebreak() PIN])
  key(629, 177, 655, 197, text(size: 5pt)[CLR])
  // 右侧功能键
  key(658, 100, 685, 121, text(size: 4.2pt)[PASS #linebreak() WORD])
  key(658, 126, 685, 147, text(size: 4.2pt)[DIG #linebreak() SIG])
  key(658, 152, 685, 173, text(size: 4.6pt)[MENU])
  key(658, 177, 685, 198, text(size: 4.8pt)[ENT])
  // 左下角状态指示灯
  for i in range(5) {
    draw.circle(P(463 + i * 6.5, 207), radius: 1.4 * u, fill: rgb(220, 200, 90), stroke: none)
  }
})
