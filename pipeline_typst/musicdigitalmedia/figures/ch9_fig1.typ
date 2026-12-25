// 图 9-1　原始 .microsound 链接页截图（1999）（CeTZ 重绘）
// 原图：ch9_fig1.png（1237×975 px）；纯网页文字页面，按原图版式重建。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 975 / 1237 * 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let W = 1237
#let H = 975
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")

#context canvas({
  // 页面底色与底部浅灰状态栏
  draw.rect(P(0, 0), P(W, H), fill: rgb("#fbfbfb"), stroke: none)
  draw.rect(P(0, 950), P(W, H), fill: rgb("#e4e4e4"), stroke: none)
  draw.line(P(0, 0), P(W, 0), stroke: 1pt + rgb("#888888"))
  // 顶部标题（灰蓝色加粗）
  draw.content(P(28, 52), anchor: "west", text(size: 10pt, weight: "bold", fill: rgb("#9a9a9a"))[.microsound related links])
  // 蓝色水平分隔线
  draw.line(P(12, 76), P(1228, 76), stroke: 1.6pt + rgb("#4a8fc7"))

  // 说明段落
  let intro = (
    (y: 131, s: "this is the list of related artist and labels as it was on the old website. in the next few"),
    (y: 164, s: "days we'll have a new updated list with the appropriate links."),
  )
  for it in intro {
    draw.content(P(22, it.y), anchor: "west", text(size: 7.2pt, fill: ink, it.s))
  }

  // 三列表头（加粗居中）
  draw.content(P(335, 245), anchor: "center", text(size: 7.6pt, weight: "bold", fill: ink)[artists])
  draw.content(P(678, 245), anchor: "center", text(size: 7.6pt, weight: "bold", fill: ink)[artist, cont'd])
  draw.content(P(950, 245), anchor: "center", text(size: 7.6pt, weight: "bold", fill: ink)[labels])

  // 三列条目（左对齐于各列起始 x，逐行等距 31.6px）
  let col1 = (
    "aube", "ramon bauer/general", "magic/rehberg & bauer", "francois bayle",
    "frank bretschneider/komet", "herbert brun", "kim cascone", "richard chartier",
    "farmers manual", "fennesz", "bernhard gunter", "hecker/cd_slopper",
    "christoph heeman", "ryoji ikeda", "infotron", "tetsu inoue",
    "zbigniew karkowski", "monolake/robert henke", "carsten nicolai/noto/produkt",
    "/signal", "oval", "bernard parmegiani",
  )
  let col2 = (
    "phoenecia", "peter rehberg/pita", "/rehberg & bauer", "jean-claude risset",
    "curtis roads", "snd/shirt trax", "tom steinle", "nobukazu takemura",
    "terre thaemlitz", "barry truax", "voice crack", "trevor wishart",
    "iannis xenakis",
  )
  let col3 = (
    "12k", "ina-grm", "mego", "microwave", "mille", "plateaux/ritornelle",
    "rastermusic", "touch",
  )
  let y0 = 286.5
  let dy = 31.6
  for (i, s) in col1.enumerate() {
    draw.content(P(143, y0 + i * dy), anchor: "west", text(size: 6.2pt, fill: ink, s))
  }
  for (i, s) in col2.enumerate() {
    draw.content(P(540, y0 + i * dy), anchor: "west", text(size: 6.2pt, fill: ink, s))
  }
  for (i, s) in col3.enumerate() {
    draw.content(P(821, y0 + i * dy), anchor: "west", text(size: 6.2pt, fill: ink, s))
  }
})
