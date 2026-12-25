// ============================================================
//  《如何利用模拟提升护理胜任力？》插图（CeTZ 中文重绘）
//  所有面板、箭头、标签与原书一致；英文标签译为中文。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "template.typ": *

// ---------------- 配色 ----------------
#let c-blue = rgb("#5b9bd5")
#let c-orange = rgb("#c55a11")
#let c-green = rgb("#8cc168")
#let c-green2 = rgb("#a9d18e")
#let c-lblue = rgb("#b4c7e7")
#let c-dbox = rgb("#d9e2f3")
#let c-navy = rgb("#24405e")

// ---------------- 通用：圆角框 + 居中文字 ----------------
#let ctext(body, width, fs: 7.8pt, fill: luma(20), justify: true) = block(
  width: width * 1cm,
  align(center, par(justify: justify, leading: 0.56em, spacing: 0.2em, first-line-indent: 0pt,
    text(size: fs, fill: fill, body))),
)

#let node(cx, cy, w, h, body, fill: white, stroke: luma(90), fs: 7.8pt, radius: 0.1, textfill: luma(20)) = {
  draw.rect((cx - w / 2, cy - h / 2), (cx + w / 2, cy + h / 2),
    fill: fill, stroke: 0.8pt + stroke, radius: radius)
  draw.content((cx, cy), anchor: "center", ctext(body, w - 0.32, fs: fs, fill: textfill))
}

// ============================================================
//  图 1.1  模拟学习循环（基于 Kolb 经验学习理论）
// ============================================================
#let fig-kolb-cycle = canvas({
  import draw: *
  // 背后的循环圆环与四个方向箭头
  let ring = rgb("#b4c7e7")
  for (a0, a1) in ((18deg, 72deg), (108deg, 162deg), (198deg, 252deg), (288deg, 342deg)) {
    arc((0, 0), radius: 2.75, start: a0, stop: a1,
      stroke: 6pt + ring, mark: (end: "stealth", scale: 1.5, fill: ring))
  }
  // 顶部：准备
  node(0, 2.5, 6.6, 1.55, [*准备：*学生识别与特定情境相关的经验], fill: white, fs: 8.2pt)
  // 右侧：简报
  node(4.25, 0, 5.1, 1.85, [*简报：*回顾并反思已有经验], fill: white, fs: 8.2pt)
  // 底部：行动反思
  node(0, -2.5, 6.8, 1.75, [*模拟中的行动反思：*学生在模拟过程中整合新经验], fill: white, fs: 8.2pt)
  // 左侧：复盘
  node(-4.25, 0, 5.1, 1.75, [*复盘：*模拟结束后的行动反思], fill: white, fs: 8.2pt)
})

// ============================================================
//  图 4.2  学生在模拟中的预期表现
// ============================================================
#let fig-or-expect = canvas({
  import draw: *
  let g = c-green2
  let b = rgb("#2e75b6")
  // 左：洗手护士
  node(-3.55, 0.15, 3.35, 6.95, [
    *洗手护士*：定位并摆放相关设备（无菌器械、无菌一次性用品、手术衣与手套），刷手并穿手术衣，铺置器械台，接收、准备并清点器械与无菌一次性用品，为患者铺单，铺置灯柄套并调整手术灯位置，准备局部浸润麻醉。
  ], fill: g, stroke: b, fs: 7.1pt)
  // 右上：巡回护士
  node(3.65, 2.25, 8.45, 2.55, [
    *巡回护士*：与患者沟通并专业地回应患者需求；执行安全手术核查表的“签到”环节；检查并拆开无菌铺单、器械与一次性用品的包装；妥善摆放非无菌设备与家具（手术台、手术灯、麻醉架、操作推车、污物推车、技术设备）；与洗手护士共同清点纱布；为患者摆好手术体位；进行术前皮肤消毒；及时召请外科医生；记录手术室护理内容。
  ], fill: g, stroke: b, fs: 7.0pt)
  // 右下：两名手术室护士共同
  node(3.65, -2.15, 8.45, 2.45, [
    *两名手术室护士共同*：展现 SPLINTS-no 三类非技术性技能中的各项要素——情境意识、沟通与团队合作、任务管理。
  ], fill: g, stroke: b, fs: 7.4pt)
})

// ============================================================
//  图 6.1 / 6.2  基于观察的显著角色（Steinwachs 结构 / CRP 结构）
// ============================================================
#let c-dot(cx, cy, r: 0.28) = draw.circle((cx, cy), radius: r, fill: c-green, stroke: white)
#let ct(cx, cy, body, w, fs: 7.4pt, fill: white) = draw.content((cx, cy), anchor: "center",
  ctext(body, w, fs: fs, fill: fill))

#let fig-roles-steinwachs = canvas({
  import draw: *
  // 先画圆，再画文字，避免遮挡
  circle((1.35, 1.0), radius: 2.0, fill: c-orange, stroke: none)
  circle((-1.25, 1.35), radius: 1.15, fill: c-blue, stroke: none)
  // 绿色：回应者（围绕引导者散布）
  let dots = ((0.0, 3.25), (2.9, 3.15), (3.9, 2.5), (4.0, 1.0), (3.05, -0.55),
              (0.9, -1.3), (1.95, -1.4), (-2.75, -0.55), (-2.7, 0.55))
  for p in dots { c-dot(p.at(0), p.at(1), r: 0.27) }
  // 文字置于最上层
  ct(1.35, 1.0, [*引导者：*\ 主导、提问、\ 纠正、确认、追问], 3.0, fs: 7.6pt)
  ct(-1.25, 1.35, [*扮演者：*\ 描述、回答], 1.8, fs: 7.3pt)
  // 图例
  c-dot(-2.35, -2.05, r: 0.28)
  content((-1.65, -2.08), anchor: "west", text(size: 8pt, fill: luma(20))[回应者])
})

#let fig-roles-crp = canvas({
  import draw: *
  // 先画圆，再画文字，避免遮挡
  circle((1.75, 0.35), radius: 2.1, fill: c-blue, stroke: none)
  circle((-1.15, 0.95), radius: 1.25, fill: c-orange, stroke: none)
  // 绿色：回应者（围绕蓝色圆散布）
  let dots = ((0.55, 3.15, 0.42), (2.6, 2.9, 0.34), (3.95, 2.65, 0.26), (4.25, 0.0, 0.52),
              (3.0, -1.9, 0.38), (1.2, -2.2, 0.48), (0.0, -2.45, 0.36), (2.1, -2.3, 0.22),
              (-0.35, -0.35, 0.55))
  for d in dots { c-dot(d.at(0), d.at(1), r: d.at(2)) }
  // 文字置于最上层
  ct(1.75, 0.35, [*扮演者：*\ 接收反馈、\ 提问、回答], 2.8, fs: 7.8pt)
  ct(-1.15, 0.95, [*引导者：*\ 小组领导者、\ 回应者], 2.0, fs: 7.1pt)
  // 图例
  c-dot(-2.45, -2.3, r: 0.28)
  content((-1.75, -2.33), anchor: "west", text(size: 8pt, fill: luma(20))[回应者])
})

// ============================================================
//  图 7.1  项目干预设计
// ============================================================
#let fig-design = block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.52em)
  #set text(size: 8.0pt)
  #let hdr(t) = rect(width: 100%, inset: 4.5pt, stroke: 0.5pt + luma(160))[
    #align(center, text(weight: "bold", size: 8.3pt, t))
  ]
  #grid(columns: (3.35cm, 1fr), column-gutter: 0.2cm,
    hdr[对照组], hdr[干预组])
  #v(0.14em)
  #grid(columns: (3.35cm, 1fr, 1fr), column-gutter: 0.2cm, align: top,
    // 对照组
    grid(columns: (1fr,), stroke: 0.5pt + luma(160), inset: 4pt,
      [#align(center)[*第 5 学期*（155 名学生）]],
      [#align(center)[*常规 3 次课*]],
      [#align(left)[• 由引导者主持的全流程模拟\ • 标准复盘]],
    ),
    // 干预组：第 5 学期（春季）
    grid(columns: (1fr,), stroke: 0.5pt + luma(160), inset: 4pt,
      [#align(center)[*第 5 学期*（164 名学生，春季）]],
      [#align(center)[第 1 天]],
      grid(columns: (1fr, 1fr), stroke: 0.5pt + luma(160), inset: 4pt,
        grid.cell(fill: rgb("#d9d9d9"))[#align(center, text(weight: "bold", size: 7.6pt)[P2P 技能站\ 技术性技能])],
        grid.cell[#align(center)[练习\ 非技术性技能]],
      ),
      [#align(center)[第 2 天]],
      grid(columns: (1fr, 1fr), stroke: 0.5pt + luma(160), inset: 4pt,
        grid.cell(fill: rgb("#d9d9d9"))[#align(center, text(weight: "bold", size: 7.6pt)[P2P 技能站\ 技术性技能])],
        grid.cell[#align(center)[情境演练\ 非技术性技能]],
      ),
      [#align(center)[第 3 天]],
      [#align(left)[• 由引导者主持的全流程模拟\ • SMART GOAL 复盘]],
    ),
    // 干预组：第 6 学期（秋季）
    grid(columns: (1fr,), stroke: 0.5pt + luma(160), inset: 4pt,
      [#align(center)[*第 6 学期*（147 名学生，秋季）]],
      [#align(center)[第 1 天]],
      grid(columns: (1fr, 1fr), stroke: 0.5pt + luma(160), inset: 4pt,
        grid.cell(fill: rgb("#d9d9d9"))[#align(center, text(weight: "bold", size: 7.6pt)[P2P 技能站\ 技术性技能])],
        grid.cell[#align(center)[团队训练]],
      ),
      [#align(center)[第 2 天]],
      [#align(left)[• 由引导者主持的全流程模拟\ • 复盘]],
    ),
  )
]

// ============================================================
//  图 10.1  不同类型的虚拟现实系统
// ============================================================
#let fig-vr-types = canvas({
  import draw: *
  let ink = rgb("#22313f")
  let wall = rgb("#dbe8f4")
  let wall2 = rgb("#eaf2f8")
  let floor = rgb("#e9ecef")
  let amber = rgb("#e8a54e")
  let st = 0.85pt + ink

  let head(cx, y, body, fs: 8.8pt) = content((cx, y), anchor: "center", text(size: fs, weight: "bold", fill: c-navy, body))

  // ================= 面板 1：CAVE =================
  head(-4.8, 2.85, [CAVE（洞穴状自动虚拟系统）])
  // 房间：后墙、左右侧墙与地面
  rect((-6.25, 0.05), (-3.35, 2.05), fill: wall2, stroke: st, radius: 0.02)
  line((-6.25, 2.05), (-7.0, 1.72), (-7.0, -0.55), (-6.25, 0.05), close: true, fill: wall, stroke: st)
  line((-3.35, 2.05), (-2.60, 1.72), (-2.60, -0.55), (-3.35, 0.05), close: true, fill: wall, stroke: st)
  line((-6.25, 0.05), (-3.35, 0.05), (-2.60, -0.55), (-7.0, -0.55), close: true, fill: floor, stroke: (paint: ink.transparentize(55%), thickness: 0.65pt))
  // 地面透视网格
  for k in (1, 2, 3, 4) {
    let s = k / 5
    line((-6.25 - 0.75 * s, 0.05 - 0.60 * s), (-3.35 + 0.75 * s, 0.05 - 0.60 * s), stroke: (paint: ink.transparentize(82%), thickness: 0.45pt))
  }
  for k in (1, 2, 3, 4, 5) {
    let xb = -6.25 + 2.90 * k / 6
    let xf = -7.0 + 4.40 * k / 6
    line((xb, 0.05), (xf, -0.55), stroke: (paint: ink.transparentize(82%), thickness: 0.45pt))
  }
  // 投影仪（四角）与投射光束
  for (px, py, tx, ty) in ((-6.85, 1.72, -4.85, 1.05), (-2.75, 1.72, -4.75, 1.05), (-6.85, -0.42, -4.85, 0.55), (-2.75, -0.42, -4.75, 0.55)) {
    line((px, py), (tx, ty), stroke: (paint: amber.transparentize(45%), thickness: 1.3pt))
  }
  for (px, py) in ((-6.85, 1.72), (-2.75, 1.72), (-6.85, -0.42), (-2.75, -0.42)) {
    rect((px - 0.13, py - 0.09), (px + 0.13, py + 0.09), fill: ink, stroke: none, radius: 0.03)
  }
  // 使用者剪影（站在房间中）
  let ux = -4.80
  circle((ux, 1.12), radius: 0.13, fill: ink, stroke: none)
  line((ux, 0.99), (ux, 0.35), stroke: (paint: ink, thickness: 2.2pt, cap: "round"))
  line((ux - 0.24, 0.72), (ux, 0.91), (ux + 0.24, 0.72), stroke: (paint: ink, thickness: 1.6pt, cap: "round"))
  line((ux, 0.36), (ux - 0.18, -0.16), stroke: (paint: ink, thickness: 1.6pt, cap: "round"))
  line((ux, 0.36), (ux + 0.18, -0.16), stroke: (paint: ink, thickness: 1.6pt, cap: "round"))
  content((-4.8, -1.55), anchor: "center", ctext([4–6 台投影仪将画面投射到墙面，使用者位于 CAVE 内部。], 4.1, fs: 7.2pt))

  // ================= 面板 2：桌面式 =================
  head(0, 2.85, [桌面式])
  // 显示器
  rect((-1.55, 0.72), (1.55, 2.05), fill: rgb("#2f3e4e"), stroke: st, radius: 0.08)
  rect((-1.42, 0.84), (1.42, 1.93), fill: rgb("#cfe3f3"), stroke: none, radius: 0.03)
  // 屏幕中的虚拟场景（山形与立方体）
  line((-1.42, 0.86), (-0.85, 1.42), (-0.25, 0.98), (0.25, 1.55), (0.72, 1.02), (1.42, 1.30), (1.42, 0.84), close: true, fill: rgb("#9dc3e6"), stroke: none)
  line((-0.15, 1.14), (0.35, 1.14), (0.52, 1.32), (0.52, 1.62), (0.02, 1.62), (-0.15, 1.44), close: true, fill: rgb("#ffffff").transparentize(25%), stroke: 0.6pt + c-navy)
  line((-0.15, 1.44), (0.35, 1.44), (0.52, 1.62), stroke: 0.5pt + c-navy)
  line((0.35, 1.14), (0.35, 1.44), stroke: 0.5pt + c-navy)
  // 支架与底座
  rect((-0.18, 0.34), (0.18, 0.74), fill: rgb("#55697a"), stroke: none)
  line((-0.62, 0.34), (0.62, 0.34), stroke: (paint: rgb("#55697a"), thickness: 2.2pt, cap: "round"))
  // 键盘
  rect((-1.42, -0.50), (0.99, -0.03), fill: rgb("#e7ebef"), stroke: st, radius: 0.07)
  for row in range(3) {
    for col in range(11) {
      let kx = -1.28 + col * 0.20
      let ky = -0.10 - row * 0.12
      rect((kx, ky - 0.035), (kx + 0.15, ky + 0.035), fill: rgb("#ffffff"), stroke: (paint: ink.transparentize(65%), thickness: 0.35pt), radius: 0.015)
    }
  }
  // 鼠标
  circle((1.52, -0.27), radius: 0.24, fill: rgb("#e7ebef"), stroke: st)
  line((1.52, -0.27), (1.52, -0.06), stroke: (paint: ink.transparentize(45%), thickness: 0.5pt))
  line((1.52, -0.27), (1.52, -0.47), stroke: (paint: ink.transparentize(45%), thickness: 0.5pt))
  content((0, -1.55), anchor: "center", ctext([显示屏、键盘与鼠标：通过桌面计算机进入虚拟环境。], 4.1, fs: 7.2pt))

  // ================= 面板 3：头戴式显示器 =================
  head(4.8, 2.85, [头戴式显示器（HMD）])
  // 肩部与头部
  line((4.0, -0.45), (4.0, -0.02), (4.35, 0.24), (5.25, 0.24), (5.6, -0.02), (5.6, -0.45), close: true, fill: rgb("#d6e1ea"), stroke: st)
  circle((4.8, 1.02), radius: 0.70, fill: rgb("#f3dfcf"), stroke: st)
  // 耳朵
  circle((4.09, 1.02), radius: 0.12, fill: rgb("#f3dfcf"), stroke: st)
  circle((5.51, 1.02), radius: 0.12, fill: rgb("#f3dfcf"), stroke: st)
  // 头带（顶部与两侧）
  arc((4.8, 1.04), radius: 0.74, start: 28deg, stop: 152deg, stroke: (paint: rgb("#2f3e4e"), thickness: 2.0pt))
  line((4.14, 1.18), (4.02, 1.04), stroke: (paint: rgb("#2f3e4e"), thickness: 2.0pt))
  line((5.46, 1.18), (5.58, 1.04), stroke: (paint: rgb("#2f3e4e"), thickness: 2.0pt))
  // 头显主体与双眼显示
  rect((4.12, 0.74), (5.48, 1.40), fill: rgb("#2b3a48"), stroke: (paint: ink, thickness: 0.7pt), radius: 0.15)
  rect((4.24, 0.86), (4.76, 1.28), fill: rgb("#8fd8cc"), stroke: none, radius: 0.07)
  rect((4.84, 0.86), (5.36, 1.28), fill: rgb("#8fd8cc"), stroke: none, radius: 0.07)
  // 传感器
  circle((4.25, 1.35), radius: 0.035, fill: rgb("#ffffff"), stroke: none)
  circle((5.35, 1.35), radius: 0.035, fill: rgb("#ffffff"), stroke: none)
  // 运动追踪弧线
  arc((4.8, 1.02), radius: 0.98, start: 15deg, stop: 65deg, stroke: (paint: amber, thickness: 1.1pt), mark: (end: "stealth", scale: 0.55, fill: amber))
  arc((4.8, 1.02), radius: 0.98, start: 115deg, stop: 165deg, stroke: (paint: amber, thickness: 1.1pt))
  content((4.8, -1.55), anchor: "center", ctext([每眼一块显示屏；传感器追踪头部运动与位置；可观看 360° 照片与视频。], 4.2, fs: 7.2pt))
})


// ============================================================
//  图 9.1  VR-SIMI 模型的三个阶段
// ============================================================
#let fig-vrsimi = canvas({
  import draw: *
  let b = rgb("#2e75b6")
  let fillc = rgb("#2e75b6")
  // 三个蓝色圆角框
  node(-4.35, 0, 3.55, 2.6, [
    #text(weight: "bold", size: 8.6pt)[简报] \ 信息 \ 学习目标 \ 心理安全
  ], fill: fillc, stroke: fillc, fs: 7.9pt, textfill: white)
  node(0, 0, 3.55, 2.6, [
    #text(weight: "bold", size: 8.6pt)[E-motion（情绪体验）] \ 360° 视频体验
  ], fill: fillc, stroke: fillc, fs: 7.9pt, textfill: white)
  node(4.35, 0, 3.55, 2.6, [
    #text(weight: "bold", size: 8.6pt)[复盘] \ 评价 \ 反思 \ 多样性
  ], fill: fillc, stroke: fillc, fs: 7.9pt, textfill: white)
  // 连接箭头
  line((-2.45, 0), (-1.9, 0), stroke: 1.4pt + luma(70), mark: (end: "stealth", scale: 0.8, fill: luma(70)))
  line((1.9, 0), (2.45, 0), stroke: 1.4pt + luma(70), mark: (end: "stealth", scale: 0.8, fill: luma(70)))
})

// ============================================================
//  图 9.2  学生可在精神健康护理实践中练习的情境示例
// ============================================================
#let fig-situations = canvas({
  import draw: *
  let fillc = rgb("#2e75b6")
  rect((-3.4, -1.15), (3.4, 1.15), fill: fillc, stroke: fillc, radius: 0.18)
  content((0, 0.55), anchor: "center", text(size: 8.8pt, fill: white)[暴力与威胁])
  content((0, 0), anchor: "center", text(size: 8.8pt, fill: white)[自杀意念])
  content((0, -0.55), anchor: "center", text(size: 8.8pt, fill: white)[儿童福利方面的担忧])
})

// ============================================================
//  图 10.2  学生参加 VR 课程后的体验词云
// ============================================================
#let fig-wordcloud = block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #set align(center)
  #set text(font: ("Noto Sans SC", "Times New Roman"))
  #let g = rgb("#3c8b3c")
  #let dg = rgb("#2b5c2b")
  #let bk = luma(35)
  #text(size: 15pt, fill: dg)[互动　·　我希望能有更多这样的课]
  #linebreak()
  #text(size: 16pt, fill: g)[学习方式的多样性]
  #linebreak()
  #text(size: 10pt, fill: bk)[更容易想象三维结构]　#text(size: 13pt, fill: dg)[有趣]　#text(size: 10pt, fill: bk)[学习效果更好]
  #linebreak()
  #text(size: 10pt, fill: bk)[令人兴奋]　#text(size: 11pt, fill: g)[直观]　#text(size: 13pt, fill: g)[引人入胜]　#text(size: 11pt, fill: dg)[很有启发]
  #linebreak()
  #text(size: 14pt, fill: dg)[协作]　#text(size: 12pt, fill: g)[很酷]　#text(size: 12pt, fill: g)[与众不同]
  #linebreak()
  #text(size: 14pt, fill: g)[贴近现实]　#text(size: 17pt, fill: bk)[忙碌]　#text(size: 17pt, fill: bk)[概览]
  #linebreak()
  #text(size: 10pt, fill: g)[有挑战]　#text(size: 9pt, fill: dg)[有趣好玩]　#text(size: 15pt, fill: g)[新颖]　#text(size: 10pt, fill: dg)[更容易想象]　#text(size: 9pt, fill: g)[实用]
  #linebreak()
  #text(size: 15pt, fill: dg)[有教学意义]　#text(size: 15pt, fill: dg)[容易理解]　#text(size: 10pt, fill: bk)[一种有趣的教学方式]
  #linebreak()
  #text(size: 10pt, fill: bk)[之后更容易记住]　#text(size: 10pt, fill: dg)[有创造性]　#text(size: 10pt, fill: bk)[需要更多时间]
  #linebreak()
  #text(size: 13pt, fill: g)[亲眼看到比只在书上读记的多得多]
  #linebreak()
  #text(size: 13pt, fill: g)[希望能有更多]　#text(size: 10pt, fill: bk)[能当面看到真好]　#text(size: 10pt, fill: dg)[这很有趣]　#text(size: 11pt, fill: g)[新的学习方式]
  #linebreak()
  #text(size: 17pt, fill: bk)[恍然大悟的一刻]
  #linebreak()
  #text(size: 16pt, fill: bk)[很好的学习情境]
]
