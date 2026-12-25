// 图 2-9　歌曲演绎版本页面示例（CeTZ 重绘）
// 原图：fig2_9.jpeg（993×569 px）；网站页面：标题、元数据、表演者列表、音频播放器与标注标签页。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 569 / 993 * 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#let W = 993
#let H = 569
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let blue = rgb("#2a7fb8")

// 两侧的粉灰色织物纹样边带（矢量示意）
#let pattern(x0, w) = {
  draw.rect(P(x0, 0), P(x0 + w, H), fill: rgb("#e9d9de"), stroke: none)
  for r in range(24) {
    for c in range(3) {
      let x = x0 + 6 + c * 20
      let y = 8 + r * 24
      draw.rect(P(x, y), P(x + 16, y + 16), fill: none, stroke: 0.7pt + rgb("#c99aa8"))
      draw.line(P(x + 8, y), P(x + 16, y + 8), P(x + 8, y + 16), P(x, y + 8), close: true, fill: none, stroke: 0.6pt + rgb("#b88496"))
    }
  }
}
#let field(x, y, label, body) = {
  draw.content(P(x, y), anchor: "west", text(size: 6pt, weight: "bold", fill: ink, label))
  draw.content(P(x + 62, y), anchor: "west", body)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  pattern(0, 106)
  pattern(887, 106)

  // 标题
  draw.content(P(140, 30), anchor: "west", text(size: 12.5pt, weight: "bold", fill: ink)[演绎版本："Suntiang Patah Batikam,"])
  draw.content(P(140, 68), anchor: "west", text(size: 12.5pt, weight: "bold", fill: ink)[02/06/04])

  // 元数据
  field(140, 145, [歌曲：], text(size: 5.8pt, fill: blue)["Suntiang Patah Batikam"])
  field(140, 163, [演出：], text(size: 5.8pt, fill: blue)[Malam Suntuak，Radio Republik Indonesia，Bukittinggi])
  field(140, 181, [地点：], text(size: 5.8pt, fill: blue)[Radio Republik Indonesia, Bukittinggi])
  field(140, 200, [日期：], text(size: 5.8pt, fill: ink)[2004 年 2 月 6 日])

  // 人物
  draw.content(P(140, 240), anchor: "west", text(size: 6.2pt, weight: "bold", fill: ink)[人物：])
  draw.content(P(140, 260), anchor: "west", text(size: 6.2pt, weight: "bold", fill: ink)[Padendang:])
  for (i, name) in ("Mak Sawir", "Reni Agam", "Upiak Malai").enumerate() {
    draw.content(P(140, 298 + i * 19), anchor: "west", text(size: 5.8pt, fill: ink, str(i + 1) + ". "))
    draw.content(P(167, 298 + i * 19), anchor: "west", text(size: 5.8pt, fill: blue, name))
  }
  draw.content(P(140, 362), anchor: "west", text(size: 5.8pt, weight: "bold", fill: ink)[Tukang Saluang: ] + text(size: 5.8pt, fill: blue)[Djalaluddin St. Malelo])
  draw.content(P(140, 382), anchor: "west", text(size: 5.8pt, weight: "bold", fill: ink)[Janang: ] + text(size: 5.8pt, fill: blue)[Inladora])

  // 音频播放器（灰色圆角条）
  draw.rect(P(140, 428), P(645, 455), radius: 0.06, fill: rgb("#5f6a6a"), stroke: none)
  draw.circle(P(180, 441.5), radius: 5 * u, fill: none, stroke: 1pt + rgb("#e8ecec"))
  draw.line(P(179, 438), P(179, 445), stroke: 1.2pt + rgb("#e8ecec"))
  draw.rect(P(196, 437), P(200, 446), fill: rgb("#e8ecec"), stroke: none)
  draw.content(P(212, 441.5), anchor: "center", text(size: 4.6pt, fill: rgb("#e8ecec"))[1:59])
  draw.line(P(240, 441.5), P(580, 441.5), stroke: 1.2pt + rgb("#8b9696"))
  draw.line(P(240, 441.5), P(360, 441.5), stroke: 1.8pt + rgb("#e8ecec"))
  draw.circle(P(360, 441.5), radius: 2.4 * u, fill: rgb("#e8ecec"), stroke: none)
  draw.content(P(594, 441.5), anchor: "center", text(size: 4.6pt, fill: rgb("#e8ecec"))[-5:01])
  draw.content(P(625, 441.5), anchor: "center", text(size: 5pt, fill: rgb("#e8ecec"))[🔊])

  // 标签栏
  let tabs = (("描述", 177), ("标注", 260), ("详情", 350), ("引用", 390), ("源文件", 460))
  draw.rect(P(140, 465), P(645, 488), fill: rgb("#f3f3f3"), stroke: none)
  for (t, x) in tabs {
    draw.content(P(x, 476), anchor: "west", text(size: 4.6pt, fill: if t == "标注" { ink } else { rgb("#555555") }, t))
  }
  draw.rect(P(240, 464), P(340, 488), radius: 0.02, fill: rgb("#9aa0a0"), stroke: none)
  draw.content(P(290, 476), anchor: "center", text(size: 4.6pt, fill: white, weight: "bold")[标注])

  // 标注列表
  draw.rect(P(140, 498), P(645, 569), fill: white, stroke: 0.6pt + rgb("#bbbbbb"))
  draw.rect(P(140, 498), P(645, 520), fill: rgb("#eef0f0"), stroke: 0.5pt + rgb("#cccccc"))
  draw.content(P(148, 509), anchor: "west", text(size: 4.5pt, fill: ink)[0:01:27])
  draw.content(P(268, 509), anchor: "west", text(size: 4.5pt, fill: ink)[标注：Pantun 2 Batang])
  draw.content(P(148, 538), anchor: "west", text(size: 4.5pt, fill: blue)[0:01:58])
  draw.content(P(268, 531), anchor: "west", text(size: 4.5pt, fill: blue, weight: "bold")[标注：Pantun 2 Isi])
  draw.content(P(268, 548), anchor: "west", text(size: 4.5pt, fill: ink)[Pantun 2 Isi，Padendang：Upiak Malai] + text(fill: blue)[ 更多 »])
  // 右侧滚动条
  draw.rect(P(638, 520), P(644, 569), fill: rgb("#cccccc"), stroke: none)
})
