// =====================================================================
// 图 ch12_dog_bcs —— 犬体况评分系统（1–9 分，雀巢普瑞纳）
// 原图：ch12_dog_bcs.png（850 × 1099 px）
// 左侧 9 行判读文字，右侧 5 组（1/3/5/7/9）俯视+侧视犬示意图
// =====================================================================
#set page(width: 12cm, height: 1099 / 850 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 850
#let P(x, y) = (x * u, -y * u)

// 配色
#let blue-hd = rgb("#1b5a8a")
#let blue-hd-dark = rgb("#144a73")
#let bg = rgb("#dfe7ef")
#let txt = rgb("#4f6f88")
#let num-col = rgb("#4f7fa5")
#let ideal-col = rgb("#1b5a8a")
#let thin-col = rgb("#a53a4a")
#let orange = rgb("#e07830")
#let white = rgb("#ffffff")
#let dog-tan = rgb("#c9a070")
#let dog-dark = rgb("#8a5a3a")
#let dog-light = rgb("#e6c9a0")

// 俯视犬：cx 中心，cy 中心，bw 体宽
#let dog-top(cx, cy, bw) = {
  draw.catmull(P(cx, cy - bw), P(cx + 46, cy - bw * 0.9), P(cx + 58, cy), P(cx + 46, cy + bw * 0.9), P(cx, cy + bw), P(cx - 42, cy + bw * 0.85), P(cx - 54, cy), P(cx - 42, cy - bw * 0.85), close: true, fill: dog-tan, stroke: (paint: dog-dark, thickness: 0.8pt))
  // 头（左）
  draw.catmull(P(cx - 56, cy - bw * 0.55), P(cx - 72, cy - bw * 0.5), P(cx - 82, cy), P(cx - 72, cy + bw * 0.5), P(cx - 56, cy + bw * 0.55), close: true, fill: dog-tan, stroke: (paint: dog-dark, thickness: 0.8pt))
  // 耳
  draw.catmull(P(cx - 58, cy - bw * 0.5), P(cx - 50, cy - bw - 4), P(cx - 42, cy - bw * 0.5), close: true, fill: dog-dark, stroke: none)
  // 尾巴
  draw.catmull(P(cx + 54, cy - 2), P(cx + 76, cy - 8), P(cx + 88, cy - 22), stroke: (paint: dog-tan, thickness: 5.0pt))
  // 背中线浅色
  draw.line(P(cx - 44, cy), P(cx + 44, cy), stroke: (paint: dog-light, thickness: 4.0pt))
  // 肋骨阴影线
  for i in range(4) {
    draw.catmull(P(cx - 24 + i * 16, cy - bw * 0.7), P(cx - 16 + i * 16, cy), P(cx - 24 + i * 16, cy + bw * 0.7), stroke: (paint: dog-dark, thickness: 1.0pt))
  }
}

// 侧视犬（拉布拉多式，面朝左）：cx,cy 中心，belly 腹部系数
#let dog-side(cx, cy, belly) = {
  let b = belly
  // 身体
  draw.catmull(
    P(cx - 34, cy - 6), P(cx - 16, cy - 26), P(cx + 22, cy - 26), P(cx + 46, cy - 16),
    P(cx + 54, cy + 4), P(cx + 44, cy + 20 + b * 8), P(cx + 10, cy + 24 + b * 14),
    P(cx - 20, cy + 22 + b * 10), P(cx - 40, cy + 10), close: true, fill: dog-tan, stroke: (paint: dog-dark, thickness: 0.8pt),
  )
  // 头（左上）
  draw.catmull(P(cx - 42, cy - 16), P(cx - 44, cy - 42), P(cx - 62, cy - 46), P(cx - 82, cy - 38), P(cx - 86, cy - 26), P(cx - 76, cy - 16), P(cx - 56, cy - 10), close: true, fill: dog-tan, stroke: (paint: dog-dark, thickness: 0.8pt))
  // 耳（垂）
  draw.catmull(P(cx - 54, cy - 40), P(cx - 44, cy - 26), P(cx - 48, cy - 6), P(cx - 58, cy - 12), P(cx - 60, cy - 32), close: true, fill: dog-dark, stroke: none)
  // 鼻头
  draw.circle(P(cx - 82, cy - 28), radius: 3.2 * u, fill: dog-dark, stroke: none)
  // 四肢
  draw.catmull(P(cx - 28, cy + 18), P(cx - 30, cy + 42), P(cx - 26, cy + 60), P(cx - 14, cy + 60), P(cx - 12, cy + 38), P(cx - 8, cy + 20), close: true, fill: dog-tan, stroke: (paint: dog-dark, thickness: 0.7pt))
  draw.catmull(P(cx - 4, cy + 22), P(cx - 4, cy + 44), P(cx + 2, cy + 60), P(cx + 14, cy + 60), P(cx + 14, cy + 36), P(cx + 16, cy + 22), close: true, fill: dog-tan, stroke: (paint: dog-dark, thickness: 0.7pt))
  draw.catmull(P(cx + 26, cy + 20 + b * 6), P(cx + 28, cy + 42), P(cx + 34, cy + 60), P(cx + 46, cy + 60), P(cx + 46, cy + 36), P(cx + 42, cy + 16 + b * 6), close: true, fill: dog-tan, stroke: (paint: dog-dark, thickness: 0.7pt))
  draw.catmull(P(cx + 40, cy + 14 + b * 4), P(cx + 46, cy + 38), P(cx + 54, cy + 56), P(cx + 66, cy + 56), P(cx + 62, cy + 34), P(cx + 52, cy + 10 + b * 4), close: true, fill: dog-tan, stroke: (paint: dog-dark, thickness: 0.7pt))
  // 尾巴
  draw.catmull(P(cx + 52, cy - 12), P(cx + 68, cy - 22), P(cx + 78, cy - 38), stroke: (paint: dog-tan, thickness: 5.0pt))
  // 颈部阴影
  draw.catmull(P(cx - 40, cy - 12), P(cx - 30, cy - 2), P(cx - 28, cy + 14), P(cx - 38, cy + 6), close: true, fill: dog-light, stroke: none)
  // 肋部浅色
  draw.line(P(cx - 16, cy - 18), P(cx - 16, cy + 18 + b * 6), stroke: (paint: dog-light, thickness: 2.4pt))
  draw.line(P(cx - 2, cy - 18), P(cx - 2, cy + 20 + b * 8), stroke: (paint: dog-light, thickness: 2.4pt))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(850, 1099), fill: white, stroke: none)

  // 背景
  draw.rect(P(0, 128), P(618, 1022), fill: bg, stroke: none)
  draw.rect(P(618, 128), P(850, 1099), fill: rgb("#7f9cb8"), stroke: none)
  draw.rect(P(0, 0), P(850, 130), fill: blue-hd, stroke: none)
  draw.rect(P(112, 0), P(620, 62), fill: blue-hd-dark, stroke: none)
  draw.rect(P(0, 1022), P(618, 1099), fill: blue-hd, stroke: none)
  draw.rect(P(625, 1040), P(836, 1078), fill: blue-hd, stroke: none)

  // logo
  draw.rect(P(22, 18), P(58, 54), fill: rgb("#c02030"), stroke: none)
  draw.rect(P(37, 22), P(43, 50), fill: white, stroke: none)
  draw.rect(P(26, 33), P(54, 39), fill: white, stroke: none)
  draw.content(P(265, 30), anchor: "center", text(size: 9.5pt, weight: "bold", fill: white)[雀巢普瑞纳])
  draw.content(P(480, 90), anchor: "center", text(size: 16pt, weight: "bold", fill: white)[体况评分系统])

  // 左侧评分行
  let ys = (190, 260, 334, 440, 524, 606, 680, 776, 864)
  let rows = (
    "肋骨、腰椎、骨盆骨及所有骨性突起从远处即可见。无明显体脂。肌肉量明显减少。",
    "肋骨、腰椎和骨盆骨容易看见。摸不到脂肪。可见其他骨突。肌肉量轻度减少。",
    "肋骨容易摸到,且可能可见,无可触及脂肪。腰椎顶端可见。骨盆骨渐显。腰部和腹部上提明显。",
    "肋骨容易摸到,仅有极少量脂肪覆盖。从上方看腰部明显。腹部上提明显。",
    "肋骨可摸到,无过多脂肪覆盖。从上方看肋骨后可见腰部。从侧面看腹部上提。",
    "肋骨可摸到,有轻度过多脂肪覆盖。从上方看腰部可辨但不明显。腹部上提可见。",
    "肋骨难以摸到,脂肪覆盖重。腰部区域和尾根有明显脂肪沉积。腰部消失或几乎不可见。腹部上提可能存在。",
    "肋骨在很厚的脂肪覆盖下无法摸到,或仅需明显压力才能摸到。腰部区域和尾根有重脂肪沉积。腰部消失。无腹部上提。可能有明显腹部膨大。",
    "胸部、脊柱和尾根有大量脂肪沉积。腰部和腹部上提消失。颈部和四肢有脂肪沉积。明显腹部膨大。",
  )
  let text-ys = (166, 236, 322, 424, 520, 592, 668, 766, 850)
  for (i, s) in rows.enumerate() {
    let y = ys.at(i)
    let ty = text-ys.at(i)
    if i == 4 {
      draw.rect(P(75, 494), P(614, 622), fill: white, stroke: none)
    }
    draw.line(P(78, y + 34), P(614, y + 34), stroke: (paint: rgb("#c0cedd"), thickness: 0.5pt))
    let ncol = if i == 4 { ideal-col } else { num-col }
    draw.content(P(86, y), anchor: "center", text(size: 14pt, weight: "bold", fill: ncol)[#(i + 1)])
    draw.content(P(114, ty), anchor: "west", text(size: 5.3pt, fill: txt)[#s])
  }

  // 竖排分组标签
  draw.content(P(49, 272), anchor: "center", text(size: 7.6pt, weight: "bold", fill: thin-col)[偏#linebreak()瘦])
  draw.content(P(49, 556), anchor: "center", text(size: 7.6pt, weight: "bold", fill: ideal-col)[理#linebreak()想])
  draw.content(P(49, 724), anchor: "center", text(size: 7.6pt, weight: "bold", fill: thin-col)[偏#linebreak()胖])

  // 右侧 5 组面板
  let panels = ((624, 140, 822, 285, 1, 0.1, num-col), (624, 315, 822, 460, 3, 0.25, num-col), (624, 495, 822, 655, 5, 0.45, orange), (624, 672, 822, 808, 7, 0.7, num-col), (624, 830, 822, 995, 9, 1.0, num-col))
  for (px1, py1, px2, py2, n, b, ncol) in panels {
    let midy = (py1 + py2) / 2
    let border = if n == 5 { orange } else { rgb("#d8e0e8") }
    draw.rect(P(px1, py1), P(px2, py2), radius: 14 * u, fill: white, stroke: (paint: border, thickness: if n == 5 { 2.4pt } else { 1.2pt }))
    let bw = 14 + b * 14
    dog-top(718, py1 + 44, bw)
    dog-side(724, py1 + 92, b)
    draw.content(P(800, midy + 4), anchor: "center", text(size: 15pt, weight: "bold", fill: ncol)[#n])
  }

  draw.content(P(732, 1059), anchor: "center", text(size: 7.4pt, weight: "bold", fill: white)[雀巢普瑞纳])
  draw.content(P(310, 1062), anchor: "center", text(size: 5.8pt, weight: "bold", fill: rgb("#28506f"))[电话:1-800-222-VETS(8387),工作日 8:00—16:30(中部时间)])

  // 参考文献小字（左下）
  draw.content(P(140, 950), anchor: "west", text(size: 4.6pt, fill: rgb("#5a6f80"))[体况评分系统由雀巢普瑞纳宠物护理中心开发,并已在以下文献中验证:Mawby D 等(2001),Laflamme DP(1997),Kealy 等(2002)。])
})
