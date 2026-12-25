// ch03_03：渲染后的 R Markdown HTML 文档（含代码块、输出与散点图）
// 原图 565×693 px；按原图排版重现标题、正文、代码块与 R pressure 数据散点图。
#set page(width: 12.5cm, height: 12.5cm * 693 / 565, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, fill: rgb("#222222"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12.5cm / 565
#let P(x, y) = (x * u, -y * u)
#let mono = ("DejaVu Sans Mono", "Consolas")
#let pts = ((0,0.0002), (20,0.0012), (40,0.006), (60,0.03), (80,0.09), (100,0.27), (120,0.75), (140,2.06), (160,5.08), (180,11.1), (200,20.2), (220,35.5), (240,60.2), (255,94.6), (270,155), (285,301), (300,380), (310,440), (320,520), (330,620), (340,700), (350,800))
#context canvas({
  draw.rect(P(0, 0), P(565, 693), fill: white, stroke: none)
  draw.content(P(8, 16), anchor: "west", text(size: 14pt, "An Example Document"))
  draw.content(P(8, 42), anchor: "west", text(size: 8pt, "2023-09-14"))
  draw.content(P(8, 68), anchor: "west", text(size: 12pt, "R Markdown"))
  draw.content(P(8, 90), anchor: "west", text(size: 7.2pt, "This is an R Markdown document. Markdown is a simple formatting syntax for authoring HTML, PDF, and MS Word documents."))
  draw.content(P(8, 102), anchor: "west", text(size: 7.2pt, "For more details on using R Markdown see "))
  draw.content(P(214, 102), anchor: "west", text(size: 7.2pt, fill: rgb("#1a73c9"), "http://rmarkdown.rstudio.com"))
  draw.content(P(8, 124), anchor: "west", text(size: 7.2pt, "When you click the Knit button a document will be generated that includes both content as well as the output of any embedded"))
  draw.content(P(8, 136), anchor: "west", text(size: 7.2pt, "R code chunks within the document. You can embed an R code chunk like this:"))
  // 代码输入块
  draw.rect(P(10, 156), P(552, 178), fill: rgb("#f7f7f7"), stroke: 0.5pt + rgb("#dddddd"))
  draw.content(P(18, 167), anchor: "west", text(font: mono, size: 6.4pt, "summary(cars)"))
  // 输出块
  draw.rect(P(10, 190), P(552, 286), fill: rgb("#fbfbfb"), stroke: 0.5pt + rgb("#dddddd"))
  let out = (
    ("    speed           dist", "b"),
    ("Min.   : 4.0   Min.   :  2.00", "n"),
    ("1st Qu.:12.0   1st Qu.: 26.00", "n"),
    ("Median :15.0   Median : 36.00", "n"),
    ("Mean   :15.4   Mean   : 42.98", "n"),
    ("3rd Qu.:19.0   3rd Qu.: 56.00", "n"),
    ("Max.   :25.0   Max.   :120.00", "n"))
  for (i, (ln, st)) in out.enumerate() {
    draw.content(P(18, 200 + i * 12.4), anchor: "west", text(font: mono, size: 6.0pt, fill: if st == "b" { rgb("#222222") } else { rgb("#555555") }, ln))
  }
  // Including Plots 小节
  draw.content(P(8, 322), anchor: "west", text(size: 12pt, "Including Plots"))
  draw.content(P(8, 346), anchor: "west", text(size: 7.2pt, "You can also embed plots, for example:"))
  // 散点图（x: temperature 0–360，y: pressure 0–800）
  let gx0 = 80.0; let gx1 = 400.0; let gy0 = 380.0; let gy1 = 610.0
  draw.rect(P(gx0, gy0), P(gx1, gy1), fill: white, stroke: 0.9pt + black)
  for (v, y) in ((0, 610), (200, 552.5), (400, 495), (600, 437.5), (800, 380)) {
    draw.line(P(gx0, y), P(gx1, y), stroke: 0.45pt + rgb("#e6e6e6"))
    draw.content(P(gx0 - 6, y), anchor: "east", rotate(-90deg, text(size: 6.4pt, str(v))))
  }
  for (v, y) in ((100, 610), (105, 580), (110, 550), (115, 520), (120, 490)) {
    draw.content(P(gx0, y), anchor: "east", text(size: 5.6pt, ""))
  }
  for (v, x) in ((0, 90), (50, 131), (100, 173), (150, 214), (200, 255), (250, 296), (300, 337), (350, 378)) {
    draw.content(P(x, gy1 + 8), anchor: "north", text(size: 6.4pt, str(v)))
  }
  draw.content(P(22, 495), anchor: "center", rotate(-90deg, text(size: 7.6pt, "pressure")))
  draw.content(P(236, 648), anchor: "center", text(size: 7.6pt, "temperature"))
  for (t, pr) in pts {
    let px = 90 + t / 360 * 288
    let py = 610 - pr / 800 * 230
    draw.circle(P(px, py), radius: 2.6 * u, fill: none, stroke: 1.1pt + black)
  }
  draw.content(P(8, 682), anchor: "west", text(size: 6.6pt, "Note that the echo = FALSE parameter was added to the code chunk to prevent printing of the R code that generated the plot."))
})
