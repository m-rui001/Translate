// ============================================================
//  全书插图：CeTZ 重绘（中文标签，对照原书）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#222222")
#let tblue = rgb("#1e4d7b")
#let tred = rgb("#8a3b2a")
#let tgray = luma(105)
#let tsize = 8.4pt
#let isize = 8.2pt

// 通用系统发育树：spec 为嵌套 (标签, (子树...))，叶为 (标签,)
// 分支用斜线连接，内部节点标签置于节点左侧，叶标签置于末梢右侧
#let _tree(spec, x0: 0.0, dx: 1.05, dy: 0.43, top: 0.0, lsize: tsize, nsize: isize) = canvas({
  import draw: *
  set-style(stroke: (paint: ink, thickness: 0.55pt))
  let leaves(node, depth) = {
    if node.len() == 1 { ((depth, node.at(0)),) }
    else { node.at(1).fold((), (acc, c) => acc + leaves(c, depth + 1)) }
  }
  let lv = leaves(spec, 0)
  let ly(label) = {
    let idx = lv.position(p => p.at(1) == label)
    -(top + idx * dy)
  }
  let place(node, depth) = {
    if node.len() == 1 {
      (depth: depth, y: ly(node.at(0)), label: node.at(0), leaf: true, kids: ())
    } else {
      let kids = node.at(1).map(c => place(c, depth + 1))
      (depth: depth, y: kids.map(k => k.y).sum() / kids.len(), label: node.at(0), leaf: false, kids: kids)
    }
  }
  let root = place(spec, 0)
  let draw-node(n) = {
    let x = x0 + n.depth * dx
    if not n.leaf {
      for c in n.kids {
        line((x, n.y), (x0 + c.depth * dx, c.y))
        draw-node(c)
      }
      if n.label != none and n.label != "" {
        content((x - 0.08, n.y), text(size: nsize, n.label), anchor: "east")
      }
    } else {
      content((x + 0.08, n.y), text(size: lsize, n.label), anchor: "west")
    }
  }
  draw-node(root)
})

// 图 1.1 “新传统”模型：安纳托利亚语族最先分出，其余语族呈非层级星状
#let fig-1-1() = canvas({
  import draw: *
  set-style(stroke: (paint: ink, thickness: 0.55pt))
  let ox = 1.35
  let oy = 0.0
  let bx = ox + 1.15
  content((ox - 0.08, oy), text(size: isize)[印欧语], anchor: "east")
  let rows = (
    (0.0, [吐火罗]), (-0.42, [意大利]), (-0.84, [凯尔特]), (-1.26, [日耳曼]),
    (-1.68, [希腊]), (-2.10, [亚美尼亚]), (-2.52, [阿尔巴尼亚]),
  )
  for r in rows {
    line((ox, oy), (bx, oy + r.at(0)))
    content((bx + 0.08, oy + r.at(0)), text(size: tsize, r.at(1)), anchor: "west")
  }
  // 安纳托利亚单支
  let ya = oy - 5.15
  line((ox, oy), (bx, ya))
  content((bx + 0.08, ya), text(size: tsize)[安纳托利亚], anchor: "west")
  // 印度—伊朗
  let y1 = oy - 3.15
  line((ox, oy), (bx, y1))
  content((bx + 0.08, y1 + 0.05), text(size: isize)[印度—伊朗], anchor: "south-west")
  line((bx, y1), (bx + 2.30, y1))
  line((bx + 2.30, y1), (bx + 2.65, y1 + 0.34), (bx + 3.35, y1 + 0.34))
  line((bx + 2.30, y1), (bx + 2.65, y1 - 0.34), (bx + 3.35, y1 - 0.34))
  content((bx + 3.43, y1 + 0.34), text(size: tsize)[伊朗], anchor: "west")
  content((bx + 3.43, y1 - 0.34), text(size: tsize)[印度], anchor: "west")
  // 波罗的—斯拉夫
  let y2 = oy - 4.25
  line((ox, oy), (bx, y2))
  content((bx + 0.08, y2 + 0.05), text(size: isize)[波罗的—斯拉夫], anchor: "south-west")
  line((bx, y2), (bx + 2.30, y2))
  line((bx + 2.30, y2), (bx + 2.65, y2 + 0.34), (bx + 3.35, y2 + 0.34))
  line((bx + 2.30, y2), (bx + 2.65, y2 - 0.34), (bx + 3.35, y2 - 0.34))
  content((bx + 3.43, y2 + 0.34), text(size: tsize)[波罗的], anchor: "west")
  content((bx + 3.43, y2 - 0.34), text(size: tsize)[斯拉夫], anchor: "west")
})

// 图 1.2 林奇团队（Ringe group）二叉树模型
#let fig-1-2() = _tree(("印欧语", (
  ("安纳托利亚",),
  ("印度—吐火罗", (
    ("吐火罗",),
    ("印欧核心", (
      ("?",),
      ("印欧—凯尔特", (
        ("印欧—意大利—凯尔特", (
          ("意大利—凯尔特", (("凯尔特",), ("意大利",))),
          ("日耳曼",),
        )),
        ("阿尔巴尼亚",),
        ("希腊—亚美尼亚", (("希腊",), ("亚美尼亚",))),
        ("印度—伊朗", (("伊朗",), ("印度",))),
        ("波罗的—斯拉夫", (("波罗的",), ("斯拉夫",))),
      )),
    )),
  )),
)), dx: 1.0, dy: 0.36)

// 图 1.3 格雷团队（Gray group; Chang et al. 2015）二叉树模型
#let fig-1-3() = _tree(("印欧语", (
  ("安纳托利亚",),
  ("印度—吐火罗", (
    ("吐火罗",),
    ("印欧核心", (
      ("亚美尼亚",),
      ("希腊",),
      ("阿尔巴尼亚",),
      ("印度—伊朗", (("伊朗",), ("印度",))),
      ("波罗的—斯拉夫", (("波罗的",), ("斯拉夫",))),
      ("意大利—凯尔特", (
        ("凯尔特",),
        ("意大利",),
      )),
      ("日耳曼",),
    )),
  )),
)), dx: 1.15, dy: 0.37)

// 图 2.1 ABC 语系谱系树
#let fig-2-1() = _tree(("原始 ABC", (
  ("A",),
  ("原始 AB", (("B",), ("C",))),
)), dx: 1.3, dy: 0.5, x0: 0.3)

// 图 2.2 施莱歇尔的树状图（1861: 7）重绘
#let fig-2-2() = canvas({
  import draw: *
  set-style(stroke: (paint: ink, thickness: 0.55pt))
  // 主干：原始印欧语
  let r = (0.0, -1.1)
  content((r.at(0) - 0.06, r.at(1)), text(size: isize)[印欧原始语], anchor: "east")
  line(r, (0.85, -0.9))       // 斯拉夫—德意志支
  line(r, (0.85, -1.25))      // 雅利安—希腊—意大利—凯尔特支
  content((0.45, -0.78), text(size: 7.8pt)[斯拉夫—德意志语支], anchor: "south")
  content((0.55, -1.48), text(size: 7.8pt)[雅利安—希腊—意大利—凯尔特语支], anchor: "north")
  // 上支：斯拉夫—立陶宛语支
  line((0.85, -0.9), (1.85, -0.15))
  content((1.35, -0.42), text(size: 7.8pt)[斯拉夫—立陶宛语支], anchor: "south")
  line((1.85, -0.15), (2.85, 0.52))
  line((1.85, -0.15), (2.85, 0.05))
  line((2.85, 0.05), (3.45, -0.08))
  content((2.92, 0.52), text(size: 8pt)[德语], anchor: "west")
  content((2.92, 0.05), text(size: 8pt)[立陶宛语], anchor: "west")
  content((3.52, -0.08), text(size: 8pt)[斯拉夫语], anchor: "west")
  // 下支：雅利安语支
  line((0.85, -1.25), (1.85, -1.85))
  content((1.25, -1.42), text(size: 7.8pt)[雅利安语支], anchor: "north")
  line((1.85, -1.85), (2.85, -1.45))
  line((1.85, -1.85), (2.85, -2.15))
  content((2.92, -1.45), text(size: 8pt)[伊朗语], anchor: "west")
  content((2.92, -2.15), text(size: 8pt)[印度语], anchor: "west")
  // 下支继续：希腊—意大利—凯尔特语支
  line((0.85, -1.25), (1.65, -1.15))
  content((1.22, -1.05), text(size: 7.8pt)[希腊—意大利—凯尔特语支], anchor: "south")
  line((1.65, -1.15), (2.55, -0.62))
  content((2.05, -0.72), text(size: 7.8pt)[意大利—凯尔特语支], anchor: "south")
  // 凯尔特语 / 意大利语 / 阿尔巴尼亚语（虚线）/ 希腊语
  line((2.55, -0.62), (3.45, -0.22))
  line((2.55, -0.62), (3.45, -0.62))
  line((2.55, -0.62), (3.45, -1.02), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  line((2.55, -0.62), (3.45, -1.22))
  content((3.52, -0.22), text(size: 8pt)[凯尔特语], anchor: "west")
  content((3.52, -0.62), text(size: 8pt)[意大利语], anchor: "west")
  content((3.52, -1.02), text(size: 8pt)[阿尔巴尼亚语], anchor: "west")
  content((3.52, -1.22), text(size: 8pt)[希腊语], anchor: "west")
})

// 图 4.1 原始日耳曼语 *tūna- 与原始凯尔特语 *dūn… 的外群分析
#let fig-4-1() = canvas({
  import draw: *
  set-style(stroke: (paint: ink, thickness: 0.5pt))
  let arr = (mark: (end: "stealth", scale: 0.55))
  content((1.15, -0.18), text(size: 8.4pt)[原始日耳曼语 \*tūna-], anchor: "center")
  content((3.55, -0.18), text(size: 8.4pt)[原始凯尔特语 \*dūn…（中性）], anchor: "center")
  line((1.55, -0.15), (1.78, -0.15), ..arr)
  line((2.2, -0.15), (2.7, -0.15), ..arr)
  content((1.99, -0.15), text(size: 9pt)[≈], anchor: "center")
  // 日耳曼语分支
  line((0.95, -0.38), (0.55, -0.78), ..arr)
  line((1.0, -0.38), (1.35, -0.78), ..arr)
  content((0.55, -0.92), text(size: 8.2pt)[古北欧语（复数）tún], anchor: "center")
  content((0.55, -1.14), text(size: 7.8pt)[（中性 a-词干）], anchor: "center")
  content((1.45, -0.92), text(size: 8.2pt)[古英语、古弗里斯兰语、古撒克逊语 tūn], anchor: "center")
  content((1.45, -1.08), text(size: 8.2pt)[古高地德语 zūn], anchor: "center")
  content((1.45, -1.26), text(size: 7.8pt)[（阳性 a-词干）], anchor: "center")
  // 凯尔特语分支
  line((3.3, -0.38), (2.95, -0.78), ..arr)
  line((3.35, -0.38), (3.75, -0.78), ..arr)
  content((2.95, -1.0), text(size: 8.2pt)[（拉丁化）高卢语 -dūnum], anchor: "center")
  content((2.95, -1.18), text(size: 7.8pt)[（中性 o-词干）], anchor: "center")
  content((3.75, -0.92), text(size: 8.2pt)[古爱尔兰语 dún], anchor: "center")
  content((3.75, -1.14), text(size: 7.8pt)[（中性 s-词干）], anchor: "center")
})

// 图 5.1 安纳托利亚语族的卢维语支
#let fig-5-1() = canvas({
  import draw: *
  set-style(stroke: (paint: ink, thickness: 0.55pt))
  // 手工布局：根 → 卢维语 → ……
  let nodes = (
    (0.0, 0.0, "卢维语", "east"),
  )
  content((0.0, 0.0), text(size: isize)[卢维语], anchor: "west")
  // 从卢维语分出两条主干：卢维语支（Cuneiform/Hieroglyphic）与吕基亚—卡里亚支
  line((0.55, 0.0), (1.25, 0.75))
  content((0.75, 0.15), text(size: isize)[卢维], anchor: "west")
  line((1.25, 0.75), (2.05, 1.02))
  line((1.25, 0.75), (2.05, 0.55))
  content((2.12, 1.02), text(size: tsize)[象形文字卢维语], anchor: "west")
  content((2.12, 0.55), text(size: tsize)[楔形文字卢维语], anchor: "west")
  line((0.55, 0.0), (1.3, -0.65))
  content((0.85, -0.5), text(size: isize)[吕基亚—卡里亚], anchor: "west")
  line((1.3, -0.65), (2.05, -0.25))
  line((1.3, -0.65), (2.05, -0.65))
  line((1.3, -0.65), (2.05, -1.05))
  content((2.12, -0.25), text(size: tsize)[吕基亚], anchor: "west")
  content((2.12, -0.65), text(size: tsize)[米利都语], anchor: "west")
  content((2.12, -1.05), text(size: tsize)[卡里亚语], anchor: "west")
  // 皮西迪亚、西代提克
  content((1.25, -1.45), text(size: tsize)[?], anchor: "center")
  line((1.35, -1.5), (2.05, -1.55))
  content((2.12, -1.55), text(size: tsize)[皮西迪亚语], anchor: "west")
  line((1.35, -1.45), (2.05, -1.85))
  content((2.12, -1.85), text(size: tsize)[西代提克语], anchor: "west")
})

// 图 5.2 安纳托利亚诸语言的树模型（时间轴）
#let fig-5-2() = canvas({
  import draw: *
  set-style(stroke: (paint: ink, thickness: 0.55pt))
  let xs = (0.6, 2.9, 5.2, 7.5)
  let labs = ("公元前 3000", "公元前 2000", "公元前 1000", "公元 1 年")
  for (i, x) in xs.enumerate() {
    line((x, 0.2), (x, -3.6), stroke: (paint: luma(175), thickness: 0.45pt))
    content((x, 0.36), text(size: 7.8pt, labs.at(i)), anchor: "center")
  }
  let gbox(x0, x1, y, w) = {
    draw.rect((x0, y - 0.10), (x1, y + 0.10), fill: luma(232), stroke: none)
    content((x1 + 0.08, y), text(size: 8pt, w), anchor: "west")
  }
  // 时间轴上的分支线
  // PAnat → PHitt / Hittite / KHitt
  line((0.6, -3.3), (1.25, -3.3))
  content((0.55, -3.3), text(size: 8pt)[原始安纳托利亚语], anchor: "east")
  line((1.25, -3.3), (1.25, -3.3))
  line((1.25, -3.3), (2.7, -3.3))
  content((2.72, -3.3), text(size: 8pt)[原始赫梯语], anchor: "west")
  line((2.7, -3.3), (3.35, -3.3))
  gbox(3.35, 4.15, -3.3, [卡尼什赫梯语])
  line((2.7, -3.3), (3.2, -2.62))
  gbox(3.2, 4.95, -2.62, [赫梯语])
  // PAnat → PLuw.-Lyd.
  line((1.25, -3.3), (1.55, -2.72))
  content((1.57, -2.72), text(size: 8pt)[卢维—吕底亚语], anchor: "west")
  line((1.55, -2.72), (2.3, -2.72))
  content((2.32, -2.72), text(size: 8pt)[原始卢维—吕底亚语], anchor: "west")
  line((2.3, -2.72), (6.3, -2.12))
  gbox(6.3, 7.85, -2.12, [吕底亚语])
  // PLuw.-Pal.
  line((2.3, -2.72), (2.75, -2.12))
  content((2.77, -2.12), text(size: 8pt)[原始卢维—帕拉语], anchor: "west")
  line((2.75, -2.12), (3.45, -1.76))
  gbox(3.45, 5.0, -1.76, [帕拉语])
  // PLuwian → CLuw / HLuw
  line((2.75, -2.12), (3.6, -1.42))
  content((3.62, -1.42), text(size: 8pt)[原始卢维语], anchor: "west")
  line((3.6, -1.42), (4.6, -1.42))
  gbox(4.6, 5.6, -1.42, [楔形文字卢维语])
  line((4.15, -1.42), (4.55, -1.05))
  gbox(4.55, 6.45, -1.05, [象形文字卢维语])
  // PLyco-Carian
  line((3.6, -1.42), (4.95, -0.86))
  content((4.62, -0.68), text(size: 8pt)[原始吕基亚—卡里亚语], anchor: "west")
  line((4.95, -0.86), (5.6, -0.72))
  gbox(6.55, 7.55, -0.72, [卡里亚语])
  line((5.6, -0.72), (6.2, -0.42))
  gbox(6.75, 7.55, -0.42, [吕基亚语])
  line((5.9, -0.64), (6.55, -0.57))
  gbox(6.55, 7.25, -0.57, [米利都语])
  line((5.75, -0.74), (6.65, -0.17))
  gbox(6.65, 7.55, -0.17, [西代提克语])
  // 皮西迪亚语：虚线弧
  line((4.95, -0.86), (7.95, 0.05), stroke: (paint: ink, thickness: 0.45pt, dash: "densely-dashed"))
  gbox(7.75, 8.35, 0.05, [皮西迪亚语])
})

// 图 6.1 吐火罗语的位置
#let fig-6-1() = _tree(("印欧语", (
  ("安纳托利亚",),
  ("印度—吐火罗", (
    ("吐火罗", (("吐火罗语 A",), ("吐火罗语 B",))),
    ("印欧核心", (
      ("意大利—凯尔特", (("意大利",), ("凯尔特",))),
      ("日耳曼",),
      ("希腊",),
      ("亚美尼亚",),
      ("阿尔巴尼亚",),
      ("印度—伊朗", (("伊朗",), ("印度",))),
      ("波罗的—斯拉夫", (("波罗的",), ("斯拉夫",))),
    )),
  )),
)), dx: 1.0, dy: 0.36)

// 图 7.1 意大利—凯尔特语位置的暂定树
#let fig-7-1() = _tree(("印欧语", (
  ("安纳托利亚",),
  ("印度—吐火罗", (
    ("吐火罗",),
    ("印欧核心", (
      ("意大利—凯尔特", (
        ("凯尔特",),
        ("意大利",),
      )),
      ("日耳曼",),
      ("希腊",),
      ("亚美尼亚",),
      ("阿尔巴尼亚",),
      ("印度—伊朗", (("伊朗",), ("印度",))),
      ("波罗的—斯拉夫", (("波罗的",), ("斯拉夫",))),
    )),
  )),
)), dx: 1.05, dy: 0.36)

// 图 8.1 意大利语族诸语言
#let fig-8-1() = _tree(("意大利语", (
  ("威尼托语",),
  ("萨贝利克", (("前萨姆尼特语",), ("南皮切诺语",), ("翁布里亚语",), ("奥斯坎语",))),
  ("拉丁语",),
)), dx: 1.2, dy: 0.45)

// 图 9.1 凯尔特语族诸语言
#let fig-9-1() = _tree(("凯尔特", (
  ("凯尔提贝里亚语",),
  ("北凯尔特", (
    ("勒庞提克语",),
    ("高卢语",),
    ("高卢—不列颠（?）", (
      ("不列颠", (
        ("西南不列颠", (("布列塔尼语",), ("康沃尔语",))),
        ("威尔士语",),
      )),
      ("岛屿凯尔特（?）", (("爱尔兰语",),)),
    )),
  )),
)), dx: 1.15, dy: 0.42)

// 图 10.1 原始日耳曼语二分（西北日耳曼语 vs. 东日耳曼语）
#let fig-10-1() = _tree(("日耳曼语", (
  ("西北日耳曼语", (("西日耳曼语",), ("北日耳曼语",))),
  ("东日耳曼语",),
)), dx: 1.25, dy: 0.45)

// 图 10.2 日耳曼语方言连续统的统一树—波模型
#let fig-10-2() = canvas({
  import draw: *
  set-style(stroke: (paint: ink, thickness: 0.55pt))
  content((0.0, -1.0), text(size: isize)[日耳曼语], anchor: "east")
  // 主干与三支
  line((0.55, -1.0), (1.15, -1.0))
  line((1.15, -1.0), (2.0, -0.35))
  line((1.15, -1.0), (2.0, -1.0))
  line((1.15, -1.0), (2.0, -1.65))
  content((2.08, -0.35), text(size: tsize)[西日耳曼语], anchor: "west")
  content((2.08, -1.0), text(size: tsize)[北日耳曼语], anchor: "west")
  content((2.08, -1.65), text(size: tsize)[东日耳曼语], anchor: "west")
  // 西北日耳曼共同创新范围（虚线圈示）
  draw.rect((1.0, -1.25), (2.95, 2.7), stroke: (paint: tblue, thickness: 0.6pt, dash: "dashed"), radius: 0.08, fill: none)
  content((1.15, 2.35), text(size: 8pt, fill: tblue)[西北日耳曼语创新：], anchor: "west")
  content((1.15, 1.45), text(size: 7.6pt)[· 原始日耳曼语 \*ǣ > \*ā；\*z > \*R > \*r], anchor: "west")
  content((1.15, 0.55), text(size: 7.6pt)[· 强动词重复式由次生双元音取代],anchor: "west")
  // Verschärfung 波：横跨三支
  draw.rect((0.55, -2.55), (2.95, -2.05), stroke: (paint: tred, thickness: 0.6pt, dash: "dashed"), radius: 0.08, fill: none)
  content((0.65, -2.85), text(size: 8pt, fill: tred)[Verschärfung（\*-jj-、\*-ww- 塞化）逐波扩散], anchor: "west")
})

// 图 11.1 希腊语诸方言
#let fig-11-1() = _tree(("希腊—弗里吉亚", (
  ("弗里吉亚语",),
  ("希腊语", (
    ("北希腊", (
      ("多利亚",),
      ("西北希腊",),
      ("伊奥利亚",),
    )),
    ("南希腊", (
      ("阿卡迪亚—塞浦路斯",),
      ("爱奥—阿提卡", (
        ("阿提卡",),
        ("爱奥尼亚",),
      )),
      ("迈锡尼语",),
    )),
  )),
)), dx: 1.5, dy: 0.36)

// 图 12.1 亚美尼亚语的位置
#let fig-12-1() = _tree(("（古）巴尔干语", (
  ("希腊—弗里吉亚", (("希腊",), ("弗里吉亚",))),
  ("亚美尼亚", (("西亚美尼亚",), ("东亚美尼亚",))),
  ("阿尔巴尼亚",),
)), dx: 1.25, dy: 0.45)

// 图 13.1 阿尔巴尼亚语的位置
#let fig-13-1() = _tree(("（古）巴尔干语", (
  ("希腊—弗里吉亚", (("希腊",), ("弗里吉亚",))),
  ("亚美尼亚",),
  ("希腊—阿尔巴尼亚", (
    ("“伊利里亚”", (("梅萨比语",), ("阿尔巴尼亚", (("盖格语",), ("托斯克语", (("阿贝雷什语",), ("阿尔瓦尼蒂卡语",), ("大陆托斯克语",))))))),
  )),
)), dx: 1.05, dy: 0.38)

// 图 14.1 印度—伊朗语族诸语言
#let fig-14-1() = _tree(("印度—伊朗", (
  ("印度",),
  ("伊朗",),
  ("努里斯坦语",),
)), dx: 1.4, dy: 0.5)
