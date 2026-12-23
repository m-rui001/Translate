// ============================================================
//  《阿拉伯媒体体系》插图（CeTZ 中文重绘）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "template.typ": *

// 节点样式：深蓝灰底白字椭圆
#let cnode(x, y, name, rx: 0.72, ry: 0.28, fs: 6.5pt, fill: rgb("#44546b"), col: white) = {
  draw.circle((x, y), radius: (rx, ry), fill: fill, stroke: none)
  draw.content((x, y), anchor: "center", [
    #text(size: fs, fill: col, weight: "medium", font: ("Times New Roman", "Noto Serif SC"), name)
  ])
}

// ---------------- 地图：18 个阿拉伯国家（位图紧裁切 + 中文图例） ----------------
#let fig-map() = {
  let w = 14.0cm
  let h = 8.99cm
  block(width: 100%, breakable: false, above: 0.8em, below: 0.95em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, box(width: w, height: h)[
      #place(top + left, image("figures/map_arab.png", width: 100%))
      #place(top + left, dx: 2.42cm, dy: 5.60cm, box(
        width: 4.52cm, height: 3.34cm, fill: white, stroke: 1.0pt + luma(35), inset: (x: 5pt, y: 4pt),
      )[
        #set text(size: 6.15pt, font: ("Times New Roman", "Noto Serif SC"))
        #set par(first-line-indent: 0pt, justify: false, leading: 0.56em, spacing: 0.5em)
        #grid(
          columns: (1fr, 1fr), column-gutter: 2pt, row-gutter: 0.46em,
          [1　也门], [10　黎巴嫩],
          [2　阿曼], [11　约旦],
          [3　阿联酋], [12　巴勒斯坦],
          [4　卡塔尔], [13　埃及],
          [5　巴林], [14　苏丹],
          [6　沙特阿拉伯], [15　利比亚],
          [7　科威特], [16　突尼斯],
          [8　伊拉克], [17　阿尔及利亚],
          [9　叙利亚], [18　摩洛哥],
        )
      ])
    ])
    #v(0.32em)
    #align(center)[
      #block(width: 88%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
        #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[地图]　研究所涵盖的 18 个阿拉伯国家（深色区域为本书专章考察的国家，数字为图例编号）。地图（经修改）：Lencer（原创作品，使用 BlankMap-World6.svg），CC BY-SA 3.0，经 Wikimedia Commons 获取。]
      ]
    ]
  ]
}

// ---------------- 图 1：国家对媒体的路径 ----------------
#let fig1-state() = figcetz("1", [国家对媒体的路径。横轴由左至右表示从动员到现代化的目标取向，纵轴由上至下表示从自由放任到强控制的干预方式；椭圆标示 18 个阿拉伯国家的大致位置。], {
  canvas({
    import draw: *
    // 背景面板
    rect((-3.25, -4.35), (3.25, 4.02), fill: rgb("#eef1f5"), stroke: none, radius: 0.1)
    // 坐标轴
    line((0, 0), (0, 4.05), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    line((0, 0), (0, -4.35), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    line((0, 0), (-4.45, 0), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    line((0, 0), (4.45, 0), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    // 轴标签
    content((0, 4.35), anchor: "center", text(size: 8pt, fill: c-main-d, weight: "bold")[自由放任])
    content((0, -4.68), anchor: "center", text(size: 8pt, fill: c-main-d, weight: "bold")[强控制])
    content((-4.35, 0.36), anchor: "center", text(size: 8pt, fill: c-main-d, weight: "bold")[动员])
    content((4.35, 0.36), anchor: "center", text(size: 8pt, fill: c-main-d, weight: "bold")[现代化])
    // 上部三个国家
    cnode(-1.75, 3.55, "伊拉克")
    cnode(0, 3.55, "巴勒斯坦")
    cnode(1.75, 3.55, "黎巴嫩")
    // 中部：突尼斯
    cnode(0.35, 2.25, "突尼斯")
    // 左列
    cnode(-2.15, 2.55, "利比亚")
    cnode(-2.15, 1.65, "也门")
    cnode(-2.15, 0.75, "叙利亚")
    cnode(-2.15, -0.15, "阿尔及利亚", rx: 0.8)
    cnode(-2.15, -1.05, "苏丹")
    // 右列
    cnode(2.15, 2.55, "摩洛哥")
    cnode(2.15, 1.65, "约旦")
    cnode(2.15, 0.75, "科威特")
    cnode(2.15, -0.15, "卡塔尔")
    cnode(2.15, -1.05, "阿联酋")
    cnode(2.15, -1.95, "阿曼")
    cnode(2.15, -2.85, "沙特阿拉伯", rx: 0.8)
    // 底部
    cnode(-2.4, -3.95, "埃及")
    cnode(2.4, -3.95, "巴林")
  })
})

// ---------------- 图 2：媒体所有权 ----------------
#let fig2-ownership() = figcetz("2", [媒体所有权。左侧为对抗型媒体：椭圆形色块自上而下表示冲突行动者与多元所有权两类国家；右侧为忠诚型媒体：饼图三块分别表示泛阿拉伯外包、安全机构以及家族与商业裙带三种所有权模式。], {
  canvas({
    import draw: *
    // 顶部双向箭头与标签
    line((-5.9, 2.95), (-2.6, 2.95), mark: (end: "stealth", fill: luma(40)), stroke: 0.9pt + luma(40))
    line((0.2, 2.95), (5.3, 2.95), mark: (end: "stealth", fill: luma(40)), stroke: 0.9pt + luma(40))
    content((-4.9, 3.28), anchor: "center", text(size: 8.2pt, weight: "bold", fill: c-main-d)[对抗型媒体])
    content((3.2, 3.28), anchor: "center", text(size: 8.2pt, weight: "bold", fill: c-main-d)[忠诚型媒体])
    // 左侧：对抗型胶囊（两个色段）
    rect((-5.25, 0.3), (-3.15, 2.25), radius: 0.38, fill: rgb("#aeb6c2"), stroke: white, stroke-width: 1.2pt)
    rect((-5.25, -2.75), (-3.15, 0.3), radius: 0.38, fill: rgb("#dde2e9"), stroke: white, stroke-width: 1.2pt)
    content((-4.2, 1.82), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[利比亚])
    content((-4.2, 1.12), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[叙利亚])
    content((-4.2, 0.55), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[也门])
    content((-4.2, -0.22), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[巴勒斯坦])
    content((-4.2, -0.88), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[伊拉克])
    content((-4.2, -1.54), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[黎巴嫩])
    content((-4.2, -2.24), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[突尼斯])
    // 胶囊左侧竖排标签
    content((-5.62, 1.12), anchor: "center", angle: -90deg, text(size: 7.2pt, weight: "bold", fill: c-main)[冲突行动者])
    content((-5.62, -1.25), anchor: "center", angle: -90deg, text(size: 7.2pt, weight: "bold", fill: c-main)[多元所有权])
    // 右侧：饼图
    let cx = 2.25
    let cy = 0.15
    let r = 2.5
    let wedge(a0, a1, fill) = {
      let n = 28
      let pts = range(n + 1).map(i => {
        let a = (a0 + (a1 - a0) * i / n) * 1deg
        (cx + r * calc.cos(a), cy + r * calc.sin(a))
      })
      line(..pts, close: true, fill: fill, stroke: white, stroke-width: 1.8pt)
    }
    wedge(35, 165, rgb("#aeb6c2"))
    wedge(-55, 35, rgb("#dde2e9"))
    wedge(165, 305, rgb("#f2f4f7"))
    // 饼图内标签
    content((cx, 0.72), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[泛阿拉伯外包])
    content((cx + 2.75, cy - 0.05), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[安全机构])
    content((cx - 1.55, cy - 0.95), anchor: "center", text(size: 6.8pt, weight: "bold", fill: c-main-d)[家族与商业裙带])
    // 饼图内节点
    cnode(cx + 1.15, cy + 1.55, "沙特阿拉伯", rx: 0.72, fs: 6.3pt)
    cnode(cx - 0.05, cy + 1.95, "卡塔尔", rx: 0.62, fs: 6.3pt)
    cnode(cx - 1.12, cy + 1.62, "阿联酋", rx: 0.62, fs: 6.3pt)
    cnode(cx + 1.62, cy - 0.95, "苏丹", rx: 0.6, fs: 6.3pt)
    cnode(cx + 1.98, cy - 0.05, "阿尔及利亚", rx: 0.74, fs: 6.1pt)
    cnode(cx + 1.62, cy + 0.86, "埃及", rx: 0.6, fs: 6.3pt)
    cnode(cx - 1.72, cy - 0.15, "约旦", rx: 0.62, fs: 6.3pt)
    cnode(cx - 1.45, cy - 0.86, "科威特", rx: 0.64, fs: 6.3pt)
    cnode(cx - 0.88, cy - 1.46, "巴林", rx: 0.6, fs: 6.3pt)
    cnode(cx - 0.2, cy - 1.76, "摩洛哥", rx: 0.64, fs: 6.3pt)
    cnode(cx + 0.56, cy - 1.66, "阿曼", rx: 0.6, fs: 6.3pt)
  })
})

// ---------------- 图 3：碎片化与极化 ----------------
#let fig3-fragment() = figcetz("3", [碎片化与极化。横轴表示社会冲突（从无所不在/公开到隐匿/受压制），纵轴表示媒体回应（从有意识排斥到有意识包容）；椭圆标示各国在象限中的相对位置。], {
  canvas({
    import draw: *
    // 坐标轴
    line((0, 0), (0, 4.0), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    line((0, 0), (0, -4.0), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    line((0, 0), (-4.35, 0), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    line((0, 0), (4.55, 0), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    // 轴标签
    content((0, 4.32), anchor: "center", text(size: 8pt, weight: "bold", fill: c-main-d)[有意识排斥])
    content((0, -4.48), anchor: "center", text(size: 8pt, weight: "bold", fill: c-main-d)[有意识包容])
    content((-3.85, 0.36), anchor: "center", text(size: 7.8pt, weight: "bold", fill: c-main-d)[无所不在/公开])
    content((3.85, 0.36), anchor: "center", text(size: 7.8pt, weight: "bold", fill: c-main-d)[隐匿/受压制])
    content((0.28, 3.15), anchor: "center", angle: 90deg, text(size: 7.6pt, weight: "bold", fill: c-main)[媒体回应])
    content((2.35, -0.34), anchor: "center", text(size: 7.6pt, weight: "bold", fill: c-main)[社会冲突])
    // 左上：利比亚、也门、叙利亚
    cnode(-2.95, 2.95, "利比亚", rx: 0.66, ry: 0.27)
    cnode(-1.7, 2.6, "也门", rx: 0.58, ry: 0.27)
    cnode(-2.95, 2.25, "叙利亚", rx: 0.66, ry: 0.27)
    // 右上：沙特阿拉伯、巴林、阿尔及利亚、苏丹
    cnode(1.45, 3.0, "沙特阿拉伯", rx: 0.74, ry: 0.27)
    cnode(2.9, 3.0, "巴林", rx: 0.58, ry: 0.27)
    cnode(1.45, 2.3, "阿尔及利亚", rx: 0.76, ry: 0.27)
    cnode(2.9, 2.3, "苏丹", rx: 0.58, ry: 0.27)
    // 左下：伊拉克、黎巴嫩、巴勒斯坦
    cnode(-2.75, -0.95, "伊拉克", rx: 0.68, ry: 0.27)
    cnode(-2.8, -2.15, "黎巴嫩", rx: 0.66, ry: 0.27)
    cnode(-1.35, -1.35, "巴勒斯坦", rx: 0.74, ry: 0.27)
    // 中下：突尼斯、摩洛哥、约旦、埃及
    cnode(-0.15, -2.0, "突尼斯", rx: 0.66, ry: 0.27)
    cnode(-1.35, -2.65, "摩洛哥", rx: 0.66, ry: 0.27)
    cnode(-0.05, -2.65, "约旦", rx: 0.58, ry: 0.27)
    cnode(-0.7, -3.65, "埃及", rx: 0.58, ry: 0.27)
    // 右下：科威特、阿联酋、卡塔尔、阿曼
    cnode(1.2, -2.0, "科威特", rx: 0.64, ry: 0.27)
    cnode(0.75, -2.75, "阿联酋", rx: 0.64, ry: 0.27)
    cnode(2.1, -2.75, "卡塔尔", rx: 0.64, ry: 0.27)
    cnode(1.45, -3.55, "阿曼", rx: 0.56, ry: 0.27)
  })
})

// ---------------- 图 4：技术进步与创新 ----------------
#let fig4-tech() = figcetz("4", [技术进步与创新。横轴由左至右表示从欠发达且优先级低到高度发达且优先级高；各列椭圆分别标示处于相近技术水平与政策优先度的国家组。], {
  canvas({
    import draw: *
    line((-4.9, -1.3), (5.0, -1.3), mark: (end: "stealth", fill: luma(40)), stroke: 1.0pt + luma(40))
    line((-4.9, -1.3), (-4.9, -1.3), stroke: none)
    content((-4.45, -1.72), anchor: "center", text(size: 7.4pt, weight: "bold", fill: c-main-d)[欠发达且优先级低])
    content((4.55, -1.72), anchor: "center", text(size: 7.4pt, weight: "bold", fill: c-main-d)[高度发达且优先级高])
    // 第一组
    cnode(-4.2, 0.58, "也门", rx: 0.58, ry: 0.27)
    cnode(-4.2, -0.02, "利比亚", rx: 0.62, ry: 0.27)
    cnode(-4.2, -0.62, "苏丹", rx: 0.58, ry: 0.27)
    // 第二组
    cnode(-2.3, 0.58, "巴勒斯坦", rx: 0.7, ry: 0.27)
    cnode(-2.3, -0.02, "叙利亚", rx: 0.62, ry: 0.27)
    cnode(-2.3, -0.62, "伊拉克", rx: 0.62, ry: 0.27)
    // 第三组
    cnode(-0.55, 0.58, "黎巴嫩", rx: 0.62, ry: 0.27)
    cnode(-0.55, -0.02, "约旦", rx: 0.58, ry: 0.27)
    // 第四组
    cnode(0.75, 1.18, "突尼斯", rx: 0.62, ry: 0.27)
    cnode(0.75, 0.58, "埃及", rx: 0.56, ry: 0.27)
    cnode(0.75, -0.02, "摩洛哥", rx: 0.62, ry: 0.27)
    cnode(0.75, -0.62, "阿尔及利亚", rx: 0.74, ry: 0.27)
    // 第五组左列
    cnode(2.72, 0.34, "沙特阿拉伯", rx: 0.74, ry: 0.27)
    cnode(2.72, -0.26, "阿曼", rx: 0.56, ry: 0.27)
    // 第五组右列
    cnode(4.35, 1.18, "科威特", rx: 0.62, ry: 0.27)
    cnode(4.35, 0.58, "阿联酋", rx: 0.62, ry: 0.27)
    cnode(4.35, -0.02, "卡塔尔", rx: 0.62, ry: 0.27)
    cnode(4.35, -0.62, "巴林", rx: 0.56, ry: 0.27)
  })
})

// ---------------- 图 5：跨国流动与联结 ----------------
#let fig5-transnat() = figcetz("5", [跨国流动与联结。五个圆分别表示跨国联系最弱的“仍主要立足本国”型、拥有活跃侨民的“强有力侨民”型、“传统跨国型”、“新跨国枢纽”型以及“劳动力输出型”；椭圆标示各国家及其与各型的对应关系。], {
  canvas({
    import draw: *
    let big(x, y, r) = {
      circle((x, y), radius: r, fill: rgb("#e7ebf0"), stroke: 0.9pt + rgb("#b3bcc8"))
    }
    // 五个圆
    big(2.05, 1.55, 1.48)
    big(2.55, 4.75, 1.5)
    big(5.2, 6.95, 1.5)
    big(8.45, 7.95, 1.52)
    big(6.95, 3.55, 1.62)
    // 标签（沿圆周外侧旋转）
    content((0.55, 2.45), anchor: "center", angle: -42deg, text(size: 7.4pt, weight: "bold", fill: c-main-d)[仍主要立足本国])
    content((0.35, 5.72), anchor: "center", angle: -48deg, text(size: 7.4pt, weight: "bold", fill: c-main-d)[强有力侨民])
    content((3.18, 7.95), anchor: "center", angle: -42deg, text(size: 7.4pt, weight: "bold", fill: c-main-d)[传统跨国型])
    content((7.75, 9.55), anchor: "center", angle: -28deg, text(size: 7.4pt, weight: "bold", fill: c-main-d)[新跨国枢纽])
    content((8.32, 4.86), anchor: "center", angle: 36deg, text(size: 7.4pt, weight: "bold", fill: c-main-d)[劳动力输出型])
    // 圆内/圆外节点
    cnode(2.05, 1.55, "阿曼")
    cnode(2.55, 5.62, "利比亚", rx: 0.68)
    cnode(2.55, 4.9, "也门", rx: 0.58)
    cnode(2.55, 4.18, "苏丹", rx: 0.58)
    cnode(2.55, 3.46, "巴林", rx: 0.58)
    cnode(5.2, 7.38, "黎巴嫩", rx: 0.68)
    cnode(5.2, 6.38, "埃及", rx: 0.58)
    cnode(6.25, 8.86, "科威特", rx: 0.62)
    cnode(4.42, 4.82, "叙利亚", rx: 0.62)
    cnode(8.45, 8.78, "沙特阿拉伯", rx: 0.74, fs: 6.3pt)
    cnode(8.45, 8.02, "卡塔尔", rx: 0.62)
    cnode(8.45, 7.26, "阿联酋", rx: 0.62)
    cnode(8.45, 6.08, "约旦", rx: 0.58)
    cnode(6.95, 4.45, "伊拉克", rx: 0.62)
    cnode(6.95, 3.87, "巴勒斯坦", rx: 0.7, fs: 6.3pt)
    cnode(6.95, 3.29, "突尼斯", rx: 0.62)
    cnode(6.95, 2.71, "摩洛哥", rx: 0.62)
    cnode(6.95, 2.13, "阿尔及利亚", rx: 0.74, fs: 6.2pt)
  })
})
