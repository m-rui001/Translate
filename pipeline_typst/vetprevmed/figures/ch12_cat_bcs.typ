// =====================================================================
// 图 ch12_cat_bcs —— 猫体况评分系统（1–9 分，雀巢普瑞纳）
// 原图：ch12_cat_bcs.png（849 × 1099 px）
// 左侧 9 行判读文字，右侧 5 组（1/3/5/7/9）俯视+侧视猫示意图
// =====================================================================
#set page(width: 12cm, height: 1099 / 849 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 849
#let P(x, y) = (x * u, -y * u)

// 配色
#let dgreen = rgb("#1e5638")
#let bg = rgb("#dfeadf")
#let panel-outer = rgb("#a9b8a9")
#let row-bg = rgb("#eef4ee")
#let row-alt = rgb("#e6efe6")
#let txt = rgb("#5f7f68")
#let num-col = rgb("#6b8f77")
#let ideal-col = rgb("#1e5638")
#let thin-col = rgb("#a53a4a")
#let blue = rgb("#1e4d7a")
#let white = rgb("#ffffff")
#let cat-grey = rgb("#8a8a8a")
#let cat-dark = rgb("#4a4a4a")
#let cat-light = rgb("#b5b5b5")

// 俯视猫：cx 中心，cy 中心，bw 体宽，score 1..9
#let cat-top(cx, cy, bw) = {
  // 身体（长条）
  draw.catmull(P(cx, cy - bw), P(cx + 34, cy - bw * 0.8), P(cx + 40, cy), P(cx + 34, cy + bw * 0.8), P(cx, cy + bw), P(cx - 34, cy + bw * 0.8), P(cx - 40, cy), P(cx - 34, cy - bw * 0.8), close: true, fill: cat-grey, stroke: none)
  // 头（左）
  draw.circle(P(cx - 54, cy), radius: 18 * u, fill: cat-grey, stroke: none)
  // 耳
  draw.line(P(cx - 66, cy - 10), P(cx - 70, cy - 26), P(cx - 56, cy - 16), close: true, fill: cat-grey, stroke: none)
  draw.line(P(cx - 60, cy + 10), P(cx - 62, cy + 26), P(cx - 50, cy + 15), close: true, fill: cat-grey, stroke: none)
  // 尾巴（右上弯）
  draw.catmull(P(cx + 34, cy - 4), P(cx + 58, cy - 10), P(cx + 64, cy - 30), P(cx + 50, cy - 40), stroke: (paint: cat-grey, thickness: 5.0pt))
  // 条纹（深灰）
  for i in range(4) {
    draw.line(P(cx - 26 + i * 16, cy - bw * 0.8), P(cx - 26 + i * 16, cy + bw * 0.8), stroke: (paint: cat-dark, thickness: 2.4pt))
  }
  // 浅色背中线
  draw.line(P(cx - 30, cy), P(cx + 34, cy), stroke: (paint: cat-light, thickness: 2.0pt))
}

// 侧视猫：cx 中心，cy 中心，belly 腹部下垂（0..1），head-up 是否抬头
#let cat-side(cx, cy, belly) = {
  let b = belly
  // 身体
  draw.catmull(
    P(cx - 36, cy - 8), P(cx - 18, cy - 26), P(cx + 18, cy - 24), P(cx + 38, cy - 14),
    P(cx + 46, cy + 2), P(cx + 36, cy + 18 + b * 10), P(cx + 6, cy + 22 + b * 16),
    P(cx - 22, cy + 18 + b * 12), P(cx - 40, cy + 6), close: true, fill: cat-grey, stroke: none,
  )
  // 头（左上）
  draw.catmull(P(cx - 48, cy - 18), P(cx - 40, cy - 36), P(cx - 60, cy - 44), P(cx - 78, cy - 38), P(cx - 84, cy - 26), P(cx - 72, cy - 16), P(cx - 54, cy - 12), close: true, fill: cat-grey, stroke: none)
  // 耳
  draw.line(P(cx - 54, cy - 42), P(cx - 52, cy - 58), P(cx - 42, cy - 44), close: true, fill: cat-grey, stroke: none)
  draw.line(P(cx - 40, cy - 38), P(cx - 34, cy - 52), P(cx - 30, cy - 34), close: true, fill: cat-grey, stroke: none)
  // 四肢
  draw.catmull(P(cx - 26, cy + 14), P(cx - 28, cy + 40), P(cx - 22, cy + 62), P(cx - 10, cy + 62), P(cx - 10, cy + 34), P(cx - 8, cy + 18), close: true, fill: cat-grey, stroke: none)
  draw.catmull(P(cx - 4, cy + 18), P(cx - 4, cy + 42), P(cx + 2, cy + 62), P(cx + 14, cy + 62), P(cx + 14, cy + 34), P(cx + 14, cy + 20), close: true, fill: cat-grey, stroke: none)
  draw.catmull(P(cx + 26, cy + 16 + b * 6), P(cx + 28, cy + 40), P(cx + 34, cy + 62), P(cx + 46, cy + 62), P(cx + 46, cy + 36), P(cx + 40, cy + 16 + b * 6), close: true, fill: cat-grey, stroke: none)
  draw.catmull(P(cx + 40, cy + 12 + b * 4), P(cx + 46, cy + 38), P(cx + 54, cy + 58), P(cx + 66, cy + 58), P(cx + 62, cy + 34), P(cx + 52, cy + 8 + b * 4), close: true, fill: cat-grey, stroke: none)
  // 尾巴（上翘弯钩）
  draw.catmull(P(cx + 44, cy - 10), P(cx + 62, cy - 16), P(cx + 68, cy - 34), P(cx + 56, cy - 46), stroke: (paint: cat-grey, thickness: 6.0pt))
  // 条纹
  for i in range(3) {
    draw.catmull(P(cx - 14 + i * 14, cy - 24), P(cx - 10 + i * 14, cy), P(cx - 14 + i * 14, cy + 22 + b * 8), stroke: (paint: cat-dark, thickness: 2.4pt))
  }
}

// 评分框（右上角大数字）
#let score-badge(x, y, n, col) = draw.content(P(x, y), anchor: "center", text(size: 15pt, weight: "bold", fill: col)[#n])

// 行文字（支持指定行距的自动分行内容）
#let rowtext(x, y, s, size: 5.3pt) = draw.content(P(x, y), anchor: "west", text(size: size, fill: txt)[#s])

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(849, 1099), fill: white, stroke: none)

  // ============ 背景分区 ============
  // 左侧浅绿底（标题下）
  draw.rect(P(0, 128), P(640, 1022), fill: bg, stroke: none)
  // 右侧深绿底
  draw.rect(P(640, 128), P(849, 1099), fill: rgb("#6f8f7a"), stroke: none)
  // 顶部深绿横幅
  draw.rect(P(0, 0), P(849, 130), fill: dgreen, stroke: none)
  draw.rect(P(112, 0), P(620, 62), fill: rgb("#17452d"), stroke: none)
  // 底部深绿条
  draw.rect(P(0, 1022), P(620, 1099), fill: dgreen, stroke: none)
  draw.rect(P(625, 1040), P(836, 1078), fill: dgreen, stroke: none)

  // 品牌 logo（红底白十字）
  draw.rect(P(22, 18), P(58, 54), fill: rgb("#c02030"), stroke: none)
  draw.rect(P(37, 22), P(43, 50), fill: white, stroke: none)
  draw.rect(P(26, 33), P(54, 39), fill: white, stroke: none)
  // 雀巢普瑞纳
  draw.content(P(265, 30), anchor: "center", text(size: 9.5pt, weight: "bold", fill: white)[雀巢普瑞纳])
  // 大标题
  draw.content(P(480, 90), anchor: "center", text(size: 16pt, weight: "bold", fill: white)[体况评分系统])

  // ============ 左侧评分行背景与文字 ============
  // 编号 1..9 及对应纵坐标
  let ys = (226, 304, 382, 464, 570, 630, 726, 804, 888)
  let rows = (
    "短毛猫肋骨可见;摸不到脂肪;腹部上提严重;腰椎和髂骨容易摸到。",
    "短毛猫肋骨容易看见;腰椎明显,肌肉量极少;腹部上提明显;摸不到脂肪。",
    "肋骨容易摸到,脂肪覆盖极少;腰椎明显;肋骨后腰部明显;腹部脂肪极少。",
    "肋骨可摸到,脂肪覆盖极少;肋骨后腰部明显;轻度腹部上提;无腹部脂肪垫。",
    "比例匀称;肋骨后可见腰部;肋骨可摸到并有轻度脂肪覆盖;腹部脂肪垫极少。",
    "肋骨可摸到,有轻度过多的脂肪覆盖;腰部和腹部脂肪垫可区分但不明显;无腹部上提。",
    "肋骨不易摸到,有中度脂肪覆盖;腰部不明显;腹部明显圆隆;中度腹部脂肪垫。",
    "肋骨因过多脂肪覆盖而摸不到;腰部消失;腹部明显圆隆;腹部脂肪垫突出;腰部区域有脂肪沉积。",
    "肋骨在厚脂肪覆盖下摸不到;腰部区域、面部和四肢有重脂肪沉积;腹部膨大,无腰部;大量腹部脂肪沉积。",
  )
  let text-ys = (212, 290, 370, 452, 558, 620, 713, 790, 878)
  for (i, s) in rows.enumerate() {
    // 每行浅色条（奇数行更浅）
    let y = ys.at(i)
    let ty = text-ys.at(i)
    // 5 分（理想）行用白色高亮条
    if i == 4 {
      draw.rect(P(75, 500), P(622, 626), fill: white, stroke: none)
    }
    // 行分隔浅线
    draw.line(P(78, y + 38), P(622, y + 38), stroke: (paint: rgb("#c9d8c9"), thickness: 0.5pt))
    // 大号评分数字
    let ncol = if i == 4 { ideal-col } else { num-col }
    draw.content(P(86, y), anchor: "center", text(size: 14pt, weight: "bold", fill: ncol)[#(i + 1)])
    // 判读文字（限制宽度，避免长行被右侧面板遮挡）
    draw.content(P(118, ty), anchor: "west", block(width: 68mm, text(size: 5.3pt, fill: txt)[#s]))
  }

  // 左侧竖排分组标签
  draw.content(P(49, 318), anchor: "center", text(size: 7.6pt, weight: "bold", fill: thin-col)[偏#linebreak()瘦])
  draw.content(P(49, 578), anchor: "center", text(size: 7.6pt, weight: "bold", fill: ideal-col)[理#linebreak()想])
  draw.content(P(49, 762), anchor: "center", text(size: 7.6pt, weight: "bold", fill: thin-col)[偏#linebreak()胖])

  // ============ 右侧 5 组白色圆角面板 ============
  // 面板 y 区间与对应分值、腹部系数
  let panels = ((630, 148, 827, 282, 1, 0.1, num-col), (630, 325, 827, 460, 3, 0.25, num-col), (630, 505, 827, 663, 5, 0.45, blue), (630, 685, 827, 822, 7, 0.7, num-col), (630, 860, 827, 1010, 9, 1.0, num-col))
  for (px1, py1, px2, py2, n, b, ncol) in panels {
    let midy = (py1 + py2) / 2
    // 白色圆角面板 + 彩色描边
    let border = if n == 5 { rgb("#1e4d7a") } else { rgb("#d8e2d8") }
    draw.rect(P(630, py1), P(827, py2), radius: 14 * u, fill: white, stroke: (paint: border, thickness: if n == 5 { 2.4pt } else { 1.2pt }))
    // 俯视猫（上半）与侧视猫（下半）
    let bw = 16 + b * 12
    cat-top(724, py1 + 46, bw)
    cat-side(732, py1 + 96, b)
    // 右侧大数字
    score-badge(804, midy + 4, n, ncol)
  }

  // 右侧底部品牌条
  draw.content(P(732, 1059), anchor: "center", text(size: 7.4pt, weight: "bold", fill: white)[雀巢普瑞纳])
  // 底部电话
  draw.content(P(310, 1062), anchor: "center", text(size: 5.8pt, weight: "bold", fill: rgb("#2f5a3f"))[电话:1-800-222-VETS(8387),工作日 8:00—16:30(中部时间)])
})
