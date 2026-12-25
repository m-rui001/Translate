// 图 2-5　歌曲列表示例。Te E 是一位著名歌手，她保存着自己的曲目清单（CeTZ 重绘）
// 原图：fig2_5.png（1398×922 px）；数字化的活页歌曲清单页面。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 922 / 1398 * 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1398
#let H = 922
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#2a2a2a")
#let blue = rgb("#1d7fb5")

// 页面两侧的灰色活页装订环
#let rings(x0) = {
  for i in range(29) {
    let y = 12 + i * 31.5
    draw.line(P(x0 - 22, y), P(x0 + 22, y), stroke: 3.2pt + rgb("#b8b8b8"))
    draw.line(P(x0 - 22, y + 6), P(x0 + 22, y + 6), stroke: 1.2pt + rgb("#8a8a8a"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧编号带与装订孔
  draw.rect(P(112, 0), P(190, H), fill: rgb("#eeeeee"), stroke: none)
  rings(133)
  for (i, n) in range(17, 36).enumerate() {
    draw.content(P(151, 42 + i * 43.5), anchor: "center", text(size: 8pt, fill: rgb("#888888"), str(n)))
  }
  // 右侧装订环
  rings(1235)

  // 页眉小标题与主标题
  draw.content(P(254, 50), anchor: "west", text(size: 4pt, fill: rgb("#666666"))[歌曲清单（2/3）])
  draw.content(P(254, 92), anchor: "west", text(size: 13pt, weight: "bold", fill: ink)[Te E 的歌曲清单])

  // 说明段落
  let para = (
    "2016 年 Te E 与我分享的歌曲清单共收录 233 首曲目。它们被分为两个有标签的类别：",
    "Namo-Namo Lagu Daerah（地方歌曲名称，指与特定地方相关的歌曲）和",
    "Lagu Satangah Tiang（Satangah Tiang 类歌曲），不过其中许多歌曲也与特定地方相关。",
    "在 Te E 的清单上，大多数歌曲按地区排列，与来自同一地方的歌曲列在一起。下面则按字母顺序排列，便于查找。",
    "拼写偶尔经过调整，以采用最规范的米南加保语拼写。",
  )
  for (i, ln) in para.enumerate() {
    draw.content(P(254, 181 + i * 24), anchor: "west", text(size: 4.6pt, fill: ink, ln))
  }

  // 左栏：编号歌曲标题（蓝色链接）
  let songs = (
    "1. \"Aia Bangih\"",
    "2. \"Alai\"",
    "3. \"Alang Babega\"",
    "4.  \"Ambun Pagi\"",
    "（另见完整标题）",
    "\"Lawang Ambun Pagi\"",
    "5. \"Amin Urai\"",
    "6. \"Ampaian Santo\"",
    "7. \"Ampek Sajalan\"",
    "8. \"Anak Gubalo\"",
    "9.  \"Antaran Dama\"",
    "（另见完整标题）",
    "\"Koto Tuo Antaran Dama\"",
    "10. \"Apo Boleh\"",
    "11. \"Arau Lamo\"",
    "12. \"Balam jo Rantiang\"",
    "13. \"Banda Guntuang\"",
    "14. \"Banda Sapuluah\"",
    "15. \"Baruah Andiang\"",
    "16. \"Baso Lamo\"",
    "17. \"Batang Hari\"",
    "18. \"Batang Kampar\"",
    "19. \"Batang Tabik\"",
  )
  let sy = 372
  for (i, s) in songs.enumerate() {
    let yy = sy + i * 23.6
    if i == 6 or i == 13 or i == 19 { yy += 0 }
    draw.content(P(254, yy), anchor: "west", text(size: 6.2pt, fill: if i >= 1 and (i == 1 or i == 2 or i == 5 or i == 6 or i == 11 or i == 12 or i == 13 or i == 14 or i == 15 or i == 17 or i == 18 or i == 20 or i == 21) { blue } else { ink }, s))
  }

  // 右侧表格：序号 + 地区歌曲名称
  let tx0 = 588
  let tx1 = 942
  let ty0 = 372
  let rh = 14.0
  let rows = (
    "Ratok Baso", "Baso Lamo", "Sungai Janiah", "Ratok Canduang", "Pandakian Canduang",
    "Ratok Koto Ilalang", "Ratok sariak", "sariak mangayam", "Batu Palano", "Amin Urai",
    "Ratok Kurai", "Kurai batagak Rumah", "Ranggo malai", "Gaduik Manuia", "Ratok Kamang",
    "Kamang bakayu", "Kamang patah Tigo", "Kamang Basiriah", "Titiang sejati", "Ratok Sianok",
    "Ratok Lambah", "Ratok Koto Gadang", "Panta Basiang", "Ratok balingka", "Guguak manitik Ameh",
    "Guguak Randah", "Ratok Batagak", "ratok pik bawang", "Sawah Rakan", "Sari aji",
    "Ladang Piriang", "Pinang sabatang", "Gaek Rangkik", "Anak Gubalo", "Ampaian Santo",
    "Parambahan", "Indopuro",
  )
  draw.rect(P(tx0, ty0), P(tx1, ty0 + rh * (rows.len() + 1)), fill: white, stroke: 1pt + ink)
  draw.line(P(tx0, ty0 + rh), P(tx1, ty0 + rh), stroke: 0.8pt + ink)
  draw.line(P(tx0 + 48, ty0), P(tx0 + 48, ty0 + rh * (rows.len() + 1)), stroke: 0.8pt + ink)
  draw.content(P(tx0 + 24, ty0 + rh / 2), anchor: "center", text(size: 3.2pt, weight: "bold", fill: ink)[序号])
  draw.content(P((tx0 + 48 + tx1) / 2, ty0 + rh / 2), anchor: "center", text(size: 3.2pt, weight: "bold", fill: ink)[地方歌曲名称])
  for (i, r) in rows.enumerate() {
    let yy = ty0 + rh * (i + 1)
    if i > 0 { draw.line(P(tx0, yy), P(tx1, yy), stroke: 0.5pt + ink) }
    draw.content(P(tx0 + 24, yy + rh / 2), anchor: "center", text(size: 2.9pt, fill: ink, str(i + 1)))
    draw.content(P(tx0 + 54, yy + rh / 2), anchor: "west", text(size: 2.9pt, fill: ink, r))
  }
  // 底部被裁切的第 38 行提示
  draw.line(P(tx0, ty0 + rh * (rows.len() + 1) + 13), P(tx1, ty0 + rh * (rows.len() + 1) + 13), stroke: 0.5pt + ink)
})
