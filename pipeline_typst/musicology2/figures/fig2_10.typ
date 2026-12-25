// 图 2-10　带标注的歌词布局示例（CeTZ 重绘）
// 原图：fig2_10.jpeg（993×573 px）；歌词三语对照与英文注释浮窗。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 573 / 993 * 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#let W = 993
#let H = 573
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let blue = rgb("#2a7fb8")

// 粉灰织物纹样边带（矢量示意）
#let pattern(x0, w) = {
  draw.rect(P(x0, 0), P(x0 + w, H), fill: rgb("#e9d9de"), stroke: none)
  for r in range(25) {
    for c in range(2) {
      let x = x0 + 14 + c * 26
      let y = 6 + r * 23
      draw.rect(P(x, y), P(x + 18, y + 16), fill: none, stroke: 0.7pt + rgb("#c99aa8"))
      draw.line(P(x + 9, y), P(x + 18, y + 8), P(x + 9, y + 16), P(x, y + 8), close: true, fill: none, stroke: 0.6pt + rgb("#b88496"))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  pattern(0, 130)
  pattern(887, 106)

  // 主标题
  draw.content(P(140, 28), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[歌词：])
  draw.content(P(140, 80), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[Pantun 1：Mak Sawir])
  draw.content(P(140, 130), anchor: "west", text(size: 8.4pt, weight: "bold", fill: ink)[Batang])

  // Minangkabau 原文
  draw.content(P(140, 168), anchor: "west", text(size: 5.4pt, weight: "bold", fill: ink)[米南加保语：])
  let mgk = (
    "Oi.... Lagu Suntiang Patah Batikam",
    "Karangan anak di nagari oi uwo oi",
    "Tanang malah mandangakan",
    "oi mandangakan oi uwo oi",
  )
  for (i, s) in mgk.enumerate() {
    draw.content(P(140, 187 + i * 19), anchor: "west", text(size: 5.4pt, style: "italic", fill: ink, s))
  }

  // Indonesian 译文
  draw.content(P(140, 286), anchor: "west", text(size: 5.4pt, weight: "bold", fill: ink)[印度尼西亚语：])
  let ind = ("Lagu Suntiang Patah Batikam", "Karangan anak di nagari", "Tenang malah mendengarkan")
  for (i, s) in ind.enumerate() {
    draw.content(P(140, 305 + i * 19), anchor: "west", text(size: 5.4pt, fill: ink, s))
  }

  // English 译文
  draw.content(P(140, 384), anchor: "west", text(size: 5.4pt, weight: "bold", fill: ink)[英语：])
  draw.content(P(140, 403), anchor: "west", text(size: 5.4pt, fill: ink)[歌曲《Suntiang Patah Batikam》])
  draw.content(P(140, 421), anchor: "west", text(size: 5.4pt, fill: ink)[合成作品])
  draw.content(P(140, 440), anchor: "west", text(size: 5.4pt, fill: ink)[平静 1])

  // Isi 段
  draw.content(P(140, 488), anchor: "west", text(size: 7.8pt, weight: "bold", fill: ink)[Isi])
  draw.content(P(140, 526), anchor: "west", text(size: 5.4pt, weight: "bold", fill: ink)[米南加保语：])
  draw.content(P(140, 545), anchor: "west", text(size: 5.4pt, style: "italic", fill: ink)[Asa basuluah di nan kalam])
  draw.content(P(140, 563), anchor: "west", text(size: 5.4pt, style: "italic", fill: ink)[Pandai-pandai manjago api oi uwo oi])

  // 注释浮窗（浅灰圆角框 + 阴影）
  draw.rect(P(215, 424), P(542, 482), radius: 0.05, fill: rgb("#ececec"), stroke: 0.7pt + rgb("#b8b8b8"))
  draw.content(P(228, 432), anchor: "west", text(size: 5.2pt, weight: "bold", fill: ink)[注：提及歌名])
  draw.content(P(228, 448), anchor: "west", text(size: 4.9pt, fill: ink)[通常会在前两节 Pantun 中提及歌曲名称。])
  draw.content(P(228, 474), anchor: "west", text(size: 4.9pt, fill: blue)[转到注释])
})
