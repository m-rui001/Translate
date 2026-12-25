// 插图函数（CeTZ 重绘，中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#0d2138")
#let blue = rgb("#2f6e9e")
#let pale = rgb("#eaf0f6")
#let paler = rgb("#f5f8fb")
#let accent = rgb("#c26a2e")
#let sand = rgb("#f7f3ec")
#let teal = rgb("#2c6e63")

#let T(x, y, body, anchor: "center", fs: 7pt, fill: ink, weight: "regular") = draw.content(
  (x, y), anchor: anchor,
  text(size: fs, fill: fill, weight: weight, body),
)
#let N(cx, cy, r, label, fill: pale, stroke: blue, fs: 7.2pt, weight: "bold") = {
  draw.circle((cx, cy), radius: r, fill: fill, stroke: 0.7pt + stroke)
  T(cx, cy, label, fs: fs, weight: weight)
}
#let R(cx, cy, w, h, label, fill: paler, stroke: blue, fs: 7.2pt, weight: "bold", radius: 0.12) = {
  draw.rect((cx - w / 2, cy - h / 2), (cx + w / 2, cy + h / 2), radius: radius, fill: fill, stroke: 0.7pt + stroke)
  T(cx, cy, label, fs: fs, weight: weight)
}
#let E(a, b, dash: none, stroke: 0.75pt + blue, mark: none) = {
  if dash == "dotted" { draw.line(a, b, stroke: (paint: stroke.paint, thickness: stroke.thickness, dash: "dotted"), mark: mark) }
  else { draw.line(a, b, stroke: stroke, mark: mark) }
}
#let A(a, b, label: none, dx: 0, dy: 0) = {
  draw.line(a, b, stroke: 0.8pt + blue, mark: (end: "stealth", fill: blue, scale: 0.55))
  if label != none { T((a.at(0) + b.at(0)) / 2 + dx, (a.at(1) + b.at(1)) / 2 + dy, label, fs: 6.2pt, fill: rgb("#444")) }
}

// ---------------- 图 1.3 交叉面向 ----------------
#let diagram-1-3() = canvas({
  import draw: *
  draw.circle((-3.9, 0), radius: 3.0, fill: pale, stroke: none)
  draw.circle((3.9, 0), radius: 3.0, fill: rgb("#e9f2f0"), stroke: none)
  T(-3.9, 3.55, [社会工作], fs: 8.6pt, weight: "bold")
  T(3.9, 3.55, [莫雷诺的方法], fs: 8.6pt, weight: "bold")
  let left = ([个案／个体工作], [团体工作], [组织工作], [社区工作], [家庭工作])
  for (i, it) in left.enumerate() { T(-3.9, 1.95 - i * 0.78, it, fs: 7.4pt) }
  let right = ([社会治疗], [社会测量], [心理剧], [社会剧], [自发剧场], [团体心理治疗])
  for (i, it) in right.enumerate() { T(3.9, 2.2 - i * 0.78, it, fs: 7.4pt) }
  let mid = ([历史], [哲学], [理论], [教育／督导], [研究], [实践])
  for (i, it) in mid.enumerate() {
    R(0, 1.95 - i * 0.78, 1.55, 0.5, it, fill: rgb("#dce8f2"), fs: 6.8pt)
  }
})

// ---------------- 图 3.5 平行时间线 ----------------
#let diagram-3-5() = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.58em, spacing: 0.25em)
  #set text(size: 6.4pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.5em,
    grid.cell(align: center)[#text(weight: "bold", fill: ink, size: 7.2pt)[社会工作与团体治疗]],
    grid.cell(align: center)[#text(weight: "bold", fill: ink, size: 7.2pt)[莫雷诺与心理剧]],
    grid.cell(align: center)[#text(weight: "bold", fill: ink, size: 7.2pt)[心理学、医学与美国历史]],
  )
  #v(0.25em)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.5em, row-gutter: 0.28em,
    [*1840s* 友善访问者运动兴起\ *1869* 慈善组织协会（COS）成立\ *1877* 巴夫尔夫妇发起定居点运动\ *1884* 汤因比馆成立\ *1889* 简·亚当斯创立赫尔之家\ *1915* 弗莱克斯纳批评社会工作未成专业\ *1920s* 个案工作方法系统化\ *1930s* 团体工作成为专业方法\ *1946* 小组工作者协会成立\ *1955* NASW 成立\ *1969* CSWE 转向通才取向],
    [*1889* 雅各布·L·莫雷诺出生\ *1916* 致奥匈帝国内政部信，首次使用“社会测量”\ *1921* 维也纳首次社会剧实验\ *1923* 自发剧场在维也纳开幕\ *1925* 移居纽约\ *1934* 《谁将幸存？》出版\ *1936* 比肯山疗养院成立\ *1942* 社会测量研究所成立\ *1953* 《谁将幸存？》第二版\ *1974* 莫雷诺逝世],
    [*1859* 达尔文《物种起源》\ *1895* 弗洛伊德与布洛伊尔《癔症研究》\ *1900* 弗洛伊德《梦的解析》\ *1914–18* 第一次世界大战\ *1929* 美国大萧条开始\ *1939–45* 第二次世界大战\ *1948* 美国通过《心理健康法》\ *1950s* 精神药物革命\ *1960s* 社区心理健康运动\ *1980* DSM-III 出版],
  )
]

// ---------------- 图 4.2 相遇模型 ----------------
#let diagram-4-2() = canvas({
  import draw: *
  let c1 = (-1.1, 0)
  let c2 = (1.1, 0)
  draw.circle(c1, radius: 2.5, fill: rgb("#eaf0f6"), stroke: 0.8pt + blue)
  draw.circle(c2, radius: 2.5, fill: rgb("#e9f2f0"), stroke: 0.8pt + teal)
  T(-2.7, 2.3, [第一宇宙], fs: 7.6pt, weight: "bold")
  T(2.7, 2.3, [第二宇宙], fs: 7.6pt, weight: "bold")
  T(-1.1, 0.95, [我], fs: 8pt, weight: "bold")
  T(1.1, 0.95, [你], fs: 8pt, weight: "bold")
  T(0, -1.05, [相遇], fs: 8pt, weight: "bold", fill: accent)
  draw.line((-1.1, 0.35), (1.1, 0.35), stroke: 0.7pt + accent)
  T(0, -2.95, [两个主体在此时此地相互看见、彼此开放], fs: 6.8pt, fill: rgb("#444"))
})

// ---------------- 图 4.3 创造性法则 ----------------
#let diagram-4-3() = canvas({
  import draw: *
  draw.circle((0, 0), radius: 2.55, fill: none, stroke: 0.7pt + rgb("#b9c6d4"))
  draw.circle((0, 0), radius: 1.75, fill: none, stroke: 0.7pt + rgb("#b9c6d4"))
  N(0, 2.1, 0.72, [自发性], fill: rgb("#eaf0f6"))
  N(2.1, -1.2, 0.72, [创造性], fill: rgb("#e9f2f0"))
  N(-2.1, -1.2, 0.72, [文化保存物], fill: rgb("#f7f3ec"))
  A((0.55, 1.55), (1.55, -0.75), label: [1], dx: 0.35, dy: 0.1)
  A((1.4, -1.75), (-1.4, -1.75), label: [2], dy: -0.25)
  A((-1.55, -0.75), (-0.55, 1.55), label: [3], dx: -0.35, dy: 0.1)
  T(0, 0.15, [暖身过程], fs: 8pt, weight: "bold", fill: accent)
  T(0, -0.45, [自发性 → 创造性 → 文化保存物], fs: 6.6pt, fill: rgb("#444"))
  T(0, 0.75, [（循环往复）], fs: 6.4pt, fill: rgb("#666"))
})

// ---------------- 图 4.4 社会测量概念 ----------------
#let diagram-4-4() = canvas({
  import draw: *
  draw.circle((0, 0), radius: 3.1, fill: rgb("#f7f3ec"), stroke: 0.7pt + rgb("#b9a98a"))
  draw.circle((0, 0), radius: 2.35, fill: rgb("#e9f2f0"), stroke: 0.7pt + teal)
  draw.circle((0, 0), radius: 1.55, fill: rgb("#eaf0f6"), stroke: 0.7pt + blue)
  T(0, 1.05, [心灵], fs: 8pt, weight: "bold")
  T(0, 0.45, [身体], fs: 7.6pt, weight: "bold")
  T(0, -0.25, [社会原子], fs: 7.4pt, weight: "bold")
  T(0, -0.85, [文化原子], fs: 7.4pt, weight: "bold", fill: accent)
  T(0, 2.65, [文化原子：角色与关系网络], fs: 6.8pt)
  T(0, -2.6, [身体在心灵之中，心灵在社会原子之中], fs: 6.8pt, fill: rgb("#444"))
})

// ---------------- 图 4.5 社会工作核心价值 ----------------
#let diagram-4-5() = canvas({
  import draw: *
  let vals = ([服务], [社会正义], [每个人尊严与价值], [人际关系的重要性], [诚信], [胜任力])
  let pts = ((0, 1.85), (-2.3, 0.85), (-2.3, -1.05), (0, -1.85), (2.3, -1.05), (2.3, 0.85))
  for (i, p) in pts.enumerate() {
    draw.circle(p, radius: 0.95, fill: pale, stroke: 0.8pt + blue)
    T(p.at(0), p.at(1), vals.at(i), fs: 6.9pt, weight: "bold")
  }
  draw.circle((0, 0), radius: 0.72, fill: rgb("#17365d"), stroke: none)
  T(0, 0, [核心\ 价值], fs: 7pt, fill: white, weight: "bold")
})

// ---------------- 图 4.6 CSWE 九项胜任力 ----------------
#let diagram-4-6() = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0.2em)
  #set text(size: 6.2pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.45em, row-gutter: 0.45em,
    ..(
      ([1．体现专业伦理与专业行为], [2．推进人权与社会、种族、经济及环境正义], [3．参与政策实践以推进人权与社会正义]),
      ([4．参与组织、社区及宏观系统实践], [5．评估个人、家庭、群体、组织与社区], [6．与个人、家庭、群体、组织及社区共同工作]),
      ([7．评估个人、家庭、群体、组织及社区的结果], [8．干预个人、家庭、群体、组织及社区], [9．评价个人、家庭、群体、组织及社区的实践]),
    ).flatten().map(it => block(width: 100%, inset: 0.32em, fill: pale, radius: 3pt, stroke: 0.6pt + blue)[#it])
  )
]

// ---------------- 图 5.1 社会原子示例 ----------------
#let diagram-5-1() = canvas({
  import draw: *
  N(0, 0, 0.62, [我], fill: rgb("#17365d"), stroke: rgb("#17365d"), fs: 8pt)
  // 重要他人与联结
  N(-2.4, 1.8, 0.78, [妈妈], fill: pale)
  draw.line((-0.55, 0.35), (-1.75, 1.25), stroke: 1.8pt + ink, mark: (end: "stealth", fill: ink, scale: 0.55))
  N(2.3, 1.7, 0.78, [丈夫], fill: pale)
  draw.line((0.55, 0.35), (1.7, 1.1), stroke: 1.8pt + ink, mark: (end: "stealth", fill: ink, scale: 0.55))
  N(-2.9, -1.6, 0.62, [汤姆], fill: pale, fs: 6.8pt)
  N(-1.5, -1.9, 0.58, [父亲], fill: pale, fs: 6.6pt)
  // 已故成员（虚线）
  draw.circle((-0.2, 1.85), radius: 0.62, fill: paler, stroke: (paint: blue, thickness: 0.7pt, dash: "dotted"))
  T(-0.2, 1.85, [桑迪], fs: 6.8pt)
  // 星形代表
  draw.line((-4.0, 0.5), (-3.7, 1.0), (-3.1, 1.0), (-3.5, 1.4), (-3.3, 2.0), (-4.0, 1.65), (-4.7, 2.0), (-4.5, 1.4), (-4.9, 1.0), (-4.3, 1.0), close: true, fill: pale, stroke: 0.7pt + blue)
  T(-4.0, 1.15, [玛丽], fs: 6.6pt)
  // 方形：工作
  draw.rect((2.2, -0.2), (3.4, 0.65), radius: 0.1, fill: pale, stroke: 0.7pt + blue)
  T(2.8, 0.22, [工作], fs: 6.8pt)
  draw.line((0.55, -0.15), (2.2, 0.1), stroke: 1.8pt + ink)
  // 冲突联结（波浪）
  T(1.3, -1.15, [〜], fs: 18pt, fill: accent)
  T(1.3, -1.55, [冲突联结], fs: 6.2pt, fill: accent)
  // 宠物
  N(0.1, -2.35, 0.58, [罗丝\ （狗）], fill: paler, fs: 6.4pt)
  draw.line((0, -0.62), (0.05, -1.77), stroke: (paint: blue, thickness: 0.7pt, dash: "dotted"))
  // 图例
  draw.rect((-5.6, -3.95), (5.6, -3.12), radius: 0.08, fill: rgb("#fafafa"), stroke: 0.5pt + rgb("#cccccc"))
  T(-5.2, -3.54, [图例：实线＝良好联结　粗线＝非常强联结　虚线＝丧失联结　波浪线＝冲突联结；圆形＝女性　三角形＝男性　星形＝非性别规训者　方形＝非人实体], fs: 5.8pt, anchor: "west", fill: rgb("#444"))
})

// ---------------- 图 5.2 文化原子示例 ----------------
#let diagram-5-2() = canvas({
  import draw: *
  N(0, 0, 0.58, [我], fill: rgb("#17365d"), stroke: rgb("#17365d"), fs: 7.6pt)
  N(-2.0, 1.1, 0.56, [父亲角色], fs: 6.4pt)
  N(1.9, 1.35, 0.56, [儿子角色], fs: 6.4pt)
  N(-1.9, -1.3, 0.56, [学生角色], fs: 6.4pt)
  N(2.0, -1.15, 0.56, [朋友角色], fs: 6.4pt)
  N(0, 2.05, 0.56, [工作者角色], fs: 6.4pt)
  N(0, -2.05, 0.56, [兄弟角色], fs: 6.4pt)
  draw.line((-0.48, 0.35), (-1.55, 0.75), stroke: 0.8pt + blue)
  T(-1.15, 0.72, [+], fs: 7pt, fill: teal)
  draw.line((0.48, 0.35), (1.45, 0.95), stroke: 0.8pt + blue)
  T(1.0, 0.86, [−], fs: 7pt, fill: accent)
  draw.line((-0.48, -0.3), (-1.4, -0.9), stroke: 0.8pt + blue)
  T(-1.0, -0.78, [=], fs: 7pt)
  draw.line((0.48, -0.3), (1.45, -0.8), stroke: 0.8pt + blue)
  T(1.0, -0.74, [+], fs: 7pt, fill: teal)
  draw.line((0, 0.58), (0, 1.48), stroke: (paint: blue, thickness: 0.7pt, dash: "dotted"))
  draw.line((0, -0.58), (0, -1.48), stroke: 0.8pt + blue)
  T(0, -3.0, [图例：＋＝积极关系　−＝消极关系　＝＝中性关系　实线＝承认　粗线＝强联结　虚线＝否认], fs: 6pt, fill: rgb("#444"))
})

// ---------------- 图 5.3 课堂社会图 ----------------
#let diagram-5-3() = canvas({
  import draw: *
  let names = ([A], [B], [C], [D], [E], [F], [G], [H], [I], [J], [K], [L])
  let pos = ((-3.2, 2.0), (-1.2, 2.6), (0.8, 2.5), (2.8, 2.0), (-3.8, 0.3), (-1.4, 0.6), (0.9, 0.6), (3.4, 0.2), (-2.9, -1.8), (-0.8, -2.3), (1.1, -2.2), (3.1, -1.7))
  for (i, p) in pos.enumerate() {
    N(p.at(0), p.at(1), 0.38, names.at(i), fill: pale, fs: 6.8pt)
  }
  let es = ((0,1),(0,4),(1,2),(1,0),(1,5),(2,3),(2,6),(2,1),(3,2),(3,7),(4,0),(4,5),(5,6),(5,8),(5,1),(6,7),(6,9),(6,2),(7,11),(8,9),(8,4),(9,10),(9,5),(10,11),(10,6),(11,7),(11,10),(9,8),(10,5),(3,6))
  for e in es {
    let a = pos.at(e.at(0)); let b = pos.at(e.at(1))
    let dx = b.at(0) - a.at(0); let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len * 0.40; let uy = dy / len * 0.40
    draw.line((a.at(0) + ux, a.at(1) + uy), (b.at(0) - ux, b.at(1) - uy), stroke: 0.55pt + rgb("#7d8ea0"), mark: (end: "stealth", fill: rgb("#7d8ea0"), scale: 0.45))
  }
  T(0, -3.15, [箭头表示“选择与谁同组”；双向箭头表示互选], fs: 6.2pt, fill: rgb("#444"))
})

// ---------------- 图 6.2 心理剧三阶段 ----------------
#let diagram-6-2() = canvas({
  import draw: *
  let items = ([暖身], [演出], [分享])
  for (i, it) in items.enumerate() {
    let x = -3.2 + i * 3.2
    draw.circle((x, 0.25), radius: 0.95, fill: pale, stroke: 0.8pt + blue)
    T(x, 0.25, it, fs: 9pt, weight: "bold")
    if i < 2 { A((x + 1.0, 0.25), (x + 2.15, 0.25)) }
  }
  T(-3.2, -1.15, [建立连接、探索主题\ 社会测量暖身], fs: 6.4pt, fill: rgb("#444"))
  T(0, -1.15, [角色扮演、替身、镜像\ 角色互换、宣泄], fs: 6.4pt, fill: rgb("#444"))
  T(3.2, -1.15, [去角色、经验分享\ 整合与联结], fs: 6.4pt, fill: rgb("#444"))
})

// ---------------- 图 6.3 心理剧演出五要素 ----------------
#let diagram-6-3() = canvas({
  import draw: *
  let c = (0, 0)
  let rc = 0.78
  // 四个外围要素围绕中心“观众”均匀分布
  let outer = (
    ([导演], (0, 2.25)),
    ([主角], (-2.55, 0)),
    ([辅助者], (2.55, 0)),
    ([舞台], (0, -2.05)),
  )
  let ro = 0.82
  draw.circle(c, radius: rc, fill: rgb("#f7f3ec"), stroke: 0.8pt + blue)
  T(c.at(0), c.at(1), [观众], fs: 8pt, weight: "bold")
  for (label, p) in outer {
    draw.circle(p, radius: ro, fill: pale, stroke: 0.8pt + blue)
    T(p.at(0), p.at(1), label, fs: 8pt, weight: "bold")
    // 从外围圆边缘沿径向连到中心圆边缘
    let dx = c.at(0) - p.at(0)
    let dy = c.at(1) - p.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    let a = (p.at(0) + ux * (ro + 0.03), p.at(1) + uy * (ro + 0.03))
    let b = (c.at(0) - ux * (rc + 0.03), c.at(1) - uy * (rc + 0.03))
    draw.line(a, b, stroke: 0.9pt + blue, mark: (end: "stealth", fill: blue, scale: 0.55))
  }
})

// ---------------- 图 6.5 团体工作与三元体系相似之处 ----------------
#let diagram-6-5() = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.62em)
  #set text(size: 6.8pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.4em, row-gutter: 0.32em,
    grid.cell(fill: rgb("#dce8f2"), inset: 0.28em, text(weight: "bold")[团体工作]),
    grid.cell(fill: rgb("#dce8f2"), inset: 0.28em, text(weight: "bold")[莫雷诺三元体系]),
    grid.cell(fill: rgb("#dce8f2"), inset: 0.28em, text(weight: "bold")[共同原则]),
    [以成员为中心], [主角／团体作为整体], [尊重每个人的主体性],
    [团体动力与过程], [社会测量], [关注团体中的关系网络],
    [互动与角色扮演], [心理剧], [行动与体验优先于说教],
    [共同目标与规范], [团体凝聚力与规范], [安全与归属],
    [互助与相互支持], [社会原子与互感（tele）], [关系中的相互看见],
    [社会正义与增权], [社会治疗], [以团体力量推动社会改变],
  )
]

// ---------------- 图 7.1 SAMHSA 创伤知情原则 ----------------
#let diagram-7-1() = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.62em)
  #set text(size: 6.8pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.45em, row-gutter: 0.45em,
    ..(
      ([安全\ 物理与心理安全], [可信与透明\ 规则清晰、一致性], [同伴支持\ 相互帮助与共情]),
      ([协作与互惠\ 权力共享与共同决策], [增权、发声与选择\ 尊重个体优势与自主], [文化、历史与性别议题\ 承认文化差异与偏见]),
    ).flatten().map(it => block(width: 100%, inset: 0.45em, fill: pale, radius: 3pt, stroke: 0.7pt + blue)[#it])
  )
]

// ---------------- 图 7.2 TSM 创伤三角 ----------------
#let diagram-7-2() = canvas({
  import draw: *
  draw.line((-3.0, 1.6), (3.0, 1.6), (0, -1.8), close: true, fill: rgb("#fbf1e8"), stroke: 1pt + accent)
  T(0, 1.05, [加害者], fs: 8pt, weight: "bold")
  T(0, 0.45, [转化性角色：足够好的父母／伴侣／朋友], fs: 6.2pt)
  T(-1.45, -0.75, [受害者], fs: 8pt, weight: "bold")
  T(-1.45, -1.25, [自主角色：沉睡—觉醒的孩子\ 改变主体、健康防御管理者], fs: 5.9pt)
  T(1.45, -0.75, [遗弃权威], fs: 8pt, weight: "bold")
  T(1.45, -1.25, [整合角色：适当权威\ 终极权威], fs: 5.9pt)
  T(0, 0.0, [创伤三角], fs: 7pt, fill: accent, weight: "bold")
})

// ---------------- 图 9.1 创伤后成长五领域 ----------------
#let diagram-9-1() = canvas({
  import draw: *
  let items = ([新的可能性], [个人力量增强], [关系增强], [对生活的欣赏], [灵性／宗教成长])
  for (i, it) in items.enumerate() {
    let ang = 90deg - i * 72deg
    let x = calc.cos(ang) * 2.3
    let y = calc.sin(ang) * 2.3
    draw.circle((x, y), radius: 0.95, fill: pale, stroke: 0.8pt + blue)
    T(x, y, it, fs: 6.8pt, weight: "bold")
  }
  draw.circle((0, 0), radius: 0.78, fill: rgb("#17365d"), stroke: none)
  T(0, 0, [创伤后\ 成长], fs: 7pt, fill: white, weight: "bold")
})

// ---------------- 图 12.1 导演的四种角色 ----------------
#let diagram-12-1() = canvas({
  import draw: *
  let items = ([治疗师], [分析师], [制作人], [社会测量师／\ 团体领袖])
  let pos = ((0, 1.75), (-2.35, 0), (0, -1.85), (2.35, 0))
  for (i, p) in pos.enumerate() {
    draw.circle(p, radius: 1.0, fill: if i == 3 { rgb("#e9f2f0") } else { pale }, stroke: 0.8pt + blue)
    T(p.at(0), p.at(1), items.at(i), fs: 7.6pt, weight: "bold")
  }
  T(0, 0, [导演], fs: 8pt, weight: "bold", fill: accent)

})

// ---------------- 图 13.1 心理剧螺旋 ----------------
#let diagram-13-1() = canvas({
  import draw: *
  draw.circle((0, 0), radius: 2.9, fill: rgb("#f7f3ec"), stroke: 0.7pt + rgb("#b9a98a"))
  draw.circle((0, 0), radius: 2.1, fill: rgb("#e9f2f0"), stroke: 0.7pt + teal)
  draw.circle((0, 0), radius: 1.3, fill: rgb("#eaf0f6"), stroke: 0.7pt + blue)
  T(0, 0, [当下场景], fs: 7.2pt, weight: "bold")
  T(0, 1.65, [近期过去场景], fs: 7pt)
  T(0, 2.45, [更深过去／童年场景], fs: 7pt)
  T(3.55, 0.4, [呈现问题], fs: 7pt, anchor: "west")
  T(-3.55, 0.4, [宣泄], fs: 7pt, anchor: "east")
  T(0, -3.35, [整合 → 未来角色训练], fs: 7pt)
  draw.line((2.7, 0.8), (3.35, 0.5), stroke: 0.7pt + accent, mark: (end: "stealth", fill: accent, scale: 0.5))
  draw.line((-2.7, 0.8), (-3.35, 0.5), stroke: 0.7pt + accent, mark: (end: "stealth", fill: accent, scale: 0.5))
  draw.line((0, -2.95), (0, -3.1), stroke: 0.7pt + accent)
})

// ---------------- 图 13.2 霍兰德曲线 ----------------
#let diagram-13-2() = block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.6em)
  #set text(size: 6.6pt)
  #grid(columns: (1fr, 1.1fr, 1fr), column-gutter: 0.5em,
    [
      #text(weight: "bold")[暖身]\
      过程中的感受、抗拒、信任\
      与团体动力
    ],
    [
      #text(weight: "bold", fill: accent)[行动／演出]\
      场景展开：从呈现问题到\
      高潮与宣泄
    ],
    [
      #text(weight: "bold")[整合／分享]\
      意义建构、认知整合、\
      角色训练与未来定向
    ],
  )
  #v(0.45em)
  #align(center)[
    #box(width: 70%)[
      #block(width: 100%, inset: (top: 0.6em, bottom: 0.15em), fill: rgb("#f7f3ec"), radius: 3pt, stroke: 0.7pt + rgb("#b9a98a"))[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.62em)
        #align(center)[#text(size: 6.8pt, weight: "bold")[高潮（宣泄／洞见）]]
        #v(0.2em)
        #align(center)[#text(size: 6.4pt)[场景逐步深化：从当下→过去→未来；导演依据团体与主角的自发性调节节奏。]]
      ]
    ]
  ]
]

// ---------------- 图 14.1 多层客体关系 ----------------
#let diagram-14-1() = canvas({
  import draw: *
  draw.circle((0, 0), radius: 2.6, fill: rgb("#f5f8fb"), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  // 四个角色矩形
  R(-1.55, 0.95, 1.25, 0.55, [父亲角色], fs: 6.4pt)
  R(1.55, 0.95, 1.25, 0.55, [祖母角色], fs: 6.4pt)
  R(-1.55, -0.95, 1.25, 0.55, [主角角色（约翰）], fs: 6.4pt)
  R(1.55, -0.95, 1.25, 0.55, [祖父角色], fs: 6.4pt)
  // 角色关系线
  draw.line((-0.92, 0.95), (0.92, 0.95), stroke: 0.7pt + blue)
  draw.line((-1.55, 0.67), (-1.55, -0.67), stroke: 0.7pt + blue)
  draw.line((1.55, 0.67), (1.55, -0.67), stroke: 0.7pt + blue)
  draw.line((-0.92, -0.95), (0.92, -0.95), stroke: 0.7pt + blue)
  draw.line((-1.1, 0.67), (1.1, -0.67), stroke: 0.7pt + blue)
  // 团体成员圆
  N(-3.3, 1.55, 0.52, [蒂姆], fs: 6.2pt)
  N(3.3, 1.55, 0.52, [简], fs: 6.2pt)
  N(-3.3, -1.55, 0.52, [安东尼], fs: 6.2pt)
  N(3.3, -1.55, 0.52, [玛丽亚], fs: 6.2pt)
  draw.line((-2.1, 1.25), (-2.82, 1.5), stroke: 0.6pt + rgb("#777"))
  draw.line((2.1, 1.25), (2.82, 1.5), stroke: 0.6pt + rgb("#777"))
  draw.line((-2.1, -1.25), (-2.82, -1.5), stroke: 0.6pt + rgb("#777"))
  draw.line((2.1, -1.25), (2.82, -1.5), stroke: 0.6pt + rgb("#777"))
  // 外圈社会原子节点
  let outer = (([蒂姆的父亲], -4.9, 2.6), ([蒂姆的祖母], -3.3, 2.9), ([安东尼的女儿], -4.9, -2.5), ([安东尼的母亲], -3.4, -3.0), ([简的孙子], 4.9, 2.5), ([简的丈夫], 3.4, 3.0), ([玛丽亚的儿子], 4.9, -2.5), ([玛丽亚的父亲], 3.4, -3.0))
  for o in outer {
    draw.circle((o.at(1), o.at(2)), radius: 0.42, fill: white, stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
    T(o.at(1), o.at(2), o.at(0), fs: 5.6pt)
  }
  draw.line((-3.55, 1.9), (-4.2, 2.35), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
  draw.line((-3.55, 1.85), (-3.45, 2.45), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
  draw.line((-3.55, -1.9), (-4.2, -2.3), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
  draw.line((-3.45, -1.85), (-3.6, -2.55), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
  draw.line((3.55, 1.9), (4.2, 2.25), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
  draw.line((3.55, 1.85), (3.6, 2.55), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
  draw.line((3.55, -1.9), (4.2, -2.3), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
  draw.line((3.55, -1.85), (3.6, -2.55), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: "dotted"))
  T(0, -3.45, [方框＝心理剧场景中的角色；圆形＝扮演角色的团体成员；虚线＝可能被激活的社会原子关系], fs: 5.8pt, fill: rgb("#444"))
})

// ---------------- 图 16.1 玛丽的社会原子 ----------------
#let diagram-16-1() = canvas({
  import draw: *
  N(0, 0, 0.55, [我], fill: rgb("#17365d"), stroke: rgb("#17365d"), fs: 7.2pt)
  N(-2.4, 1.6, 0.82, [妈妈], fill: pale)
  T(-2.4, 0.45, [（已故）], fs: 5.6pt)
  N(2.5, 1.55, 0.66, [丈夫], fill: pale, fs: 6.9pt)
  draw.line((-0.45, 0.32), (-1.65, 1.15), stroke: 1.8pt + ink, mark: (end: "stealth", fill: ink, scale: 0.5))
  draw.line((0.45, 0.32), (1.95, 1.1), stroke: 1.8pt + ink, mark: (end: "stealth", fill: ink, scale: 0.5))
  N(0.9, -0.9, 0.72, [抑郁与\ 焦虑], fill: rgb("#f7f3ec"), fs: 6.2pt)
  draw.line((0.4, -0.35), (0.65, -0.5), stroke: 1.8pt + ink)
  // 教会朋友群
  R(3.7, 0.3, 1.3, 0.65, [教会朋友], fs: 6.2pt)
  draw.line((0.5, -0.15), (3.0, 0.2), stroke: 0.7pt + blue, mark: (end: "stealth", fill: blue, scale: 0.45))
  // 邻里朋友群
  R(-3.6, -1.9, 1.4, 0.65, [邻里朋友], fs: 6.2pt)
  draw.line((-0.42, -0.35), (-2.85, -1.6), stroke: 0.7pt + blue, mark: (end: "stealth", fill: blue, scale: 0.45))
  // 其他朋友
  let fr = (([J.L.], 1.9, -2.4), ([E.R.], 0.8, -2.7), ([S.N.], -0.5, -2.6), ([D.M.], -1.9, -2.5), ([M.M.], 3.0, -1.9), ([A.L.], 4.1, -1.1), ([J.J.], -4.5, -0.6), ([M.S.], -3.3, 0.25))
  for f in fr {
    N(f.at(1), f.at(2), 0.34, f.at(0), fill: pale, fs: 5.6pt)
    draw.line((f.at(1) * 0.45, f.at(2) * 0.45), (f.at(1), f.at(2)), stroke: 0.6pt + blue)
  }
  T(0, 3.0, [玛丽的社会原子（姓名缩写）], fs: 7pt, weight: "bold")
})

// ---------------- 图 16.2 安德鲁的角色原子 ----------------
#let diagram-16-2() = canvas({
  import draw: *
  let roles = (([丈夫], -2.0, 0.5, 0.95), ([儿子], -1.55, 1.95, 0.5), ([兄弟], -0.1, 2.15, 0.68), ([管理者], 2.05, 1.5, 1.0), ([志愿者], 3.1, 0.3, 0.92), ([学生], 2.75, -1.1, 0.5), ([运动员], 1.65, -1.8, 0.5), ([天主教徒], 0.2, -2.15, 0.92), ([艺术家], -1.25, -1.9, 0.48), ([旅行者], -2.55, -1.0, 0.48))
  // 先画连线，再画所有节点：线条位于圆形和文字之下，不压字
  for r in roles { draw.line((0, 0), (r.at(1), r.at(2)), stroke: 0.8pt + blue) }
  N(0, 0, 0.62, [我], fill: rgb("#17365d"), stroke: rgb("#17365d"), fs: 8pt)
  for r in roles {
    N(r.at(1), r.at(2), r.at(3), r.at(0), fill: rgb("#2f6e9e"), stroke: rgb("#17365d"), fs: if r.at(3) > 0.7 { 6.8pt } else { 5.8pt }, weight: "bold")
  }
})

// ---------------- 图 16.3 丈夫角色中的子角色 ----------------
#let diagram-16-3() = canvas({
  import draw: *
  let subs = (([室友], -1.55, 1.3, 1.05), ([电视观看者], 1.15, 1.75, 1.05), ([女婿], 2.75, 1.2, 0.42), ([厨师], 2.95, 0.25, 0.42), ([跑步者], 2.5, -1.05, 0.4), ([旅行者], 0.75, -1.85, 0.42), ([支持者], -0.55, -1.9, 0.62), ([爱人], -1.85, -1.15, 0.45))
  for s in subs { draw.line((0, 0), (s.at(1), s.at(2)), stroke: 0.8pt + blue) }
  N(0, 0, 0.62, [丈夫], fill: rgb("#2f6e9e"), stroke: rgb("#17365d"), fs: 7.4pt)
  for s in subs {
    N(s.at(1), s.at(2), s.at(3), s.at(0), fill: rgb("#2f6e9e"), stroke: rgb("#17365d"), fs: if s.at(3) > 0.8 { 7pt } else { 5.8pt }, weight: "bold")
  }
})

// ---------------- 图 20.1 督导者三种角色 ----------------
#let diagram-20-1() = canvas({
  import draw: *
  let items = ([教育者], [支持者], [管理者])
  for (i, it) in items.enumerate() {
    let x = -2.8 + i * 2.8
    draw.circle((x, 0.2), radius: 0.9, fill: pale, stroke: 0.8pt + blue)
    T(x, 0.2, it, fs: 8pt, weight: "bold")
  }
  T(-2.8, -1.15, [评估学习需要\ 提供技巧培训], fs: 6.2pt, fill: rgb("#444"))
  T(0, -1.15, [肯定与情绪支持\ 处理反移情与压力], fs: 6.2pt, fill: rgb("#444"))
  T(2.8, -1.15, [监督绩效与伦理\ 确保文书与责任], fs: 6.2pt, fill: rgb("#444"))
})

// ---------------- 图 20.2 专业角色原子 ----------------
#let diagram-20-2() = canvas({
  import draw: *
  let roles = (([治疗师], -2.1, 1.35, 1.1), ([督导], -0.55, 2.25, 0.5), ([倡导者], 1.0, 1.95, 0.72), ([管理者], 2.55, 1.15, 0.88), ([学生], 2.65, -0.25, 0.62), ([培训师], 1.35, -1.85, 1.0), ([教授], -0.55, -1.95, 0.48), ([作家], -1.85, -1.15, 0.8), ([研究者], -3.0, 0.25, 0.52))
  for r in roles {
    if r.at(0) == [管理者] {
      draw.line((0, 0), (r.at(1), r.at(2)), stroke: (paint: accent, thickness: 1.0pt, dash: "dashed"))
    } else {
      draw.line((0, 0), (r.at(1), r.at(2)), stroke: 0.8pt + blue)
    }
  }
  N(0, 0, 0.58, [我], fill: rgb("#17365d"), stroke: rgb("#17365d"), fs: 8pt)
  for r in roles {
    N(r.at(1), r.at(2), r.at(3), r.at(0), fill: rgb("#2f6e9e"), stroke: rgb("#17365d"), fs: if r.at(3) > 0.75 { 6.8pt } else { 5.8pt }, weight: "bold")
  }
})

// ---------------- 图 21.1 交叉要素 ----------------
#let diagram-21-1() = canvas({
  import draw: *
  draw.circle((-1.35, 0), radius: 2.55, fill: rgb("#dce8f2"), stroke: none)
  draw.circle((1.35, 0), radius: 2.55, fill: rgb("#e9f2f0"), stroke: none)
  T(-1.55, 2.95, [社会工作], fs: 8.6pt, weight: "bold")
  T(1.65, 2.95, [莫雷诺的方法], fs: 8.6pt, weight: "bold")
  let left = ([个案／个体工作], [团体工作], [组织工作], [社区工作], [家庭工作])
  for (i, it) in left.enumerate() { T(-2.55, 1.55 - i * 0.72, it, fs: 6.8pt) }
  let right = ([社会治疗], [社会测量], [心理剧], [社会剧], [自发剧场], [团体心理治疗])
  for (i, it) in right.enumerate() { T(2.55, 1.9 - i * 0.72, it, fs: 6.8pt) }
  let mid = ([历史], [哲学], [理论], [教育／督导], [研究], [实践])
  for (i, it) in mid.enumerate() { T(0, 1.55 - i * 0.62, it, fs: 6.6pt, fill: rgb("#17365d"), weight: "bold") }
})
