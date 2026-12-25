// 图 9.8：孕期母鼠膳食补充（叶酸、维生素 B12、胆碱、甜菜碱）对 Agouti 子代表型的影响
#set page(width: 13cm, height: (13 * 633 / 1399) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1399
#let H = 633
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let yel = rgb("#f0e040")
#let yel-s = rgb("#c0b020")
#let org = rgb("#b86020")
#let org-s = rgb("#8a4010")
#let grey = rgb("#9a9a9a")

// 小鼠（头朝右），s 为缩放倍数
#let mouse(cx, cy, col, stroke-c, s: 1.0) = {
  draw.bezier(P(cx - 70 * s, cy + 4 * s), P(cx - 170 * s, cy - 55 * s), P(cx - 105 * s, cy + 25 * s), P(cx - 150 * s, cy - 20 * s), stroke: 7pt * s + grey)
  draw.circle(P(cx - 20 * s, cy), radius: (78 * s * u, 48 * s * u), fill: col, stroke: 4.5pt * s + stroke-c)
  draw.circle(P(cx + 55 * s, cy + 12 * s), radius: (40 * s * u, 32 * s * u), fill: col, stroke: 4.5pt * s + stroke-c)
  draw.circle(P(cx + 88 * s, cy + 22 * s), radius: 7 * s * u, fill: col, stroke: 4.5pt * s + stroke-c)
  draw.circle(P(cx + 38 * s, cy - 30 * s), radius: 14 * s * u, fill: col, stroke: 4.5pt * s + stroke-c)
  draw.circle(P(cx + 38 * s, cy - 30 * s), radius: 8 * s * u, fill: rgb("#d8b8a8"), stroke: 1.5pt * s + stroke-c)
  draw.circle(P(cx + 70 * s, cy + 2 * s), radius: 5 * s * u, fill: ink, stroke: none)
  draw.circle(P(cx - 20 * s, cy + 38 * s), radius: 12 * s * u, fill: col, stroke: 4pt * s + stroke-c)
  draw.circle(P(cx + 20 * s, cy + 40 * s), radius: 12 * s * u, fill: col, stroke: 4pt * s + stroke-c)
}

// 粗黑弯箭头
#let bigarrow(p0, p3, p1, p2) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: ink, thickness: 8pt), mark: (end: "stealth", scale: 2.4, fill: ink))
}

// 折行文字
#let lines(x, y0, step, strs, size: 14pt, weight: "regular", anchor: "west") = {
  for (i, s) in strs.enumerate() {
    draw.content(P(x, y0 + i * step), text(size: size, weight: weight, s), anchor: anchor)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：孕鼠与膳食 =================
  lines(250, 32, 42, ("膳食补充：", "叶酸、维生素 B12、", "胆碱、甜菜碱"), size: 9.5pt, anchor: "center")
  mouse(340, 330, yel, grey, s: 1.7)
  draw.content(P(300, 462), text(size: 12pt, "Agouti 孕鼠"), anchor: "center")
  draw.content(P(300, 528), text(size: 12pt, "普通小鼠饲料喂养"), anchor: "center")

  // 两个大弯箭头
  bigarrow((450, 200), (640, 105), (520, 145), (590, 90))
  bigarrow((448, 400), (645, 490), (520, 465), (590, 510))

  // ================= 右上：补充膳食的子代 =================
  draw.rect(P(650, 30), P(1100, 310), radius: 40 * u, fill: white, stroke: 5pt + rgb("#3a6a9a"))
  mouse(790, 125, org, grey, s: 0.62)
  mouse(1010, 120, org, grey, s: 0.62)
  mouse(810, 235, org, grey, s: 0.62)
  mouse(1000, 235, yel, grey, s: 0.62)
  lines(1250, 90, 42, ("子代主要", "为棕色，", "且健康"), size: 10.5pt, anchor: "center")

  // ================= 右下：普通饲料的子代 =================
  draw.rect(P(650, 345), P(1100, 620), radius: 40 * u, fill: white, stroke: 5pt + rgb("#d82020"))
  mouse(790, 435, yel, grey, s: 0.62)
  mouse(1010, 430, yel, grey, s: 0.62)
  mouse(810, 540, yel, grey, s: 0.62)
  mouse(1000, 545, org, grey, s: 0.62)
  lines(1250, 410, 42, ("子代多似", "母鼠，", "健康较差"), size: 10.5pt, anchor: "center")
})
