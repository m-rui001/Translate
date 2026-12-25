// ============================================================
//  插图与 CeTZ 重绘示意图（中文标注）
//  位图照片/数据图见 figures/ 目录；示意图均以 CeTZ 重绘
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 矩形辅助：以左下角 (x, y) 与宽高 (w, h) 描述（CeTZ 原生 rect 接受两对角点）
#let rbox(x, y, w, h, fill: none, stroke: none, radius: 0pt) = draw.rect(
  (x, y), (x + w, y + h), fill: fill, stroke: stroke, radius: radius)

#let ink = rgb("#222222")
#let gray = luma(118)
#let lgray = luma(205)
#let bg = rgb("#f7f9fb")
#let blue = rgb("#2f6fa3")
#let lblue = rgb("#dcebf6")
#let green = rgb("#3d8b5f")
#let lgreen = rgb("#def0e4")
#let red = rgb("#b3453a")
#let lred = rgb("#f7dfdb")
#let orange = rgb("#c97b1e")
#let lorange = rgb("#fbead2")
#let purple = rgb("#6a4c93")
#let lpurple = rgb("#ebe4f3")
#let teal = rgb("#2a7f7f")
#let lteal = rgb("#d9eeee")
#let yellow = rgb("#d4a72c")
#let lyellow = rgb("#fbf0cf")

// ---------- 图 2：DNA 双螺旋与核苷酸组成 ----------
#let cetz-dna() = canvas(length: 0.95cm, {
  import draw: *
  let st = 0.85pt + ink
  // 双螺旋：两条正弦状骨架
  let n = 360
  let h = 5.4
  let xs1 = ()
  let xs2 = ()
  for i in range(n + 1) {
    let y = 0.35 + h * i / n
    let x = 2.1 + 0.62 * calc.sin(i * 360deg * 2.6 / n)
    xs1.push((x, y))
    xs2.push((2.1 - 0.62 * calc.sin(i * 360deg * 2.6 / n), y))
  }
  line(..xs1, stroke: 1.3pt + blue)
  line(..xs2, stroke: 1.3pt + green)
  for j in range(13) {
    let y = 0.35 + h * (2 * j + 1) / 26
    let dx = 0.62 * calc.sin(((2 * j + 1) / 26) * 360deg * 2.6)
    line((2.1 + dx, y), (2.1 - dx, y), stroke: 0.6pt + gray)
  }
  content((2.1, 6.05), text(size: 9pt, weight: "bold", fill: ink)[DNA 双螺旋], anchor: "center")
  content((0.25, 5.55), text(size: 7.2pt, fill: blue)[5′], anchor: "west")
  content((3.95, 0.2), text(size: 7.2pt, fill: green)[3′], anchor: "east")
  content((2.1, -0.35), text(size: 7.6pt, fill: gray)[两条反向平行骨架与碱基对], anchor: "center")

  // 右侧：核苷酸组成
  rbox(5.15, 3.55, 2.35, 0.78, fill: lorange, stroke: 0.6pt + orange, radius: 2pt)
  content((6.32, 3.94), text(size: 8.2pt)[磷酸基团], anchor: "center")
  rbox(5.15, 2.45, 2.35, 0.78, fill: lblue, stroke: 0.6pt + blue, radius: 2pt)
  content((6.32, 2.84), text(size: 8.2pt)[脱氧核糖], anchor: "center")
  rbox(5.15, 1.35, 2.35, 0.78, fill: lgreen, stroke: 0.6pt + green, radius: 2pt)
  content((6.32, 1.74), text(size: 8.2pt)[含氮碱基], anchor: "center")
  line((6.32, 3.55), (6.32, 3.23), stroke: 0.6pt + gray)
  line((6.32, 2.45), (6.32, 2.13), stroke: 0.6pt + gray)
  content((6.32, 0.82), text(size: 7.6pt, fill: gray)[一个核苷酸（3 个组分）], anchor: "center")

  // 四种碱基与配对
  content((9.55, 5.75), text(size: 8.6pt, weight: "bold")[四种碱基与配对], anchor: "center")
  rbox(8.45, 4.75, 2.2, 0.58, fill: lblue, stroke: 0.5pt + blue, radius: 2pt)
  content((9.55, 5.04), text(size: 8pt)[腺嘌呤 A], anchor: "center")
  rbox(8.45, 3.95, 2.2, 0.58, fill: lorange, stroke: 0.5pt + orange, radius: 2pt)
  content((9.55, 4.24), text(size: 8pt)[胸腺嘧啶 T], anchor: "center")
  rbox(8.45, 3.15, 2.2, 0.58, fill: lgreen, stroke: 0.5pt + green, radius: 2pt)
  content((9.55, 3.44), text(size: 8pt)[胞嘧啶 C], anchor: "center")
  rbox(8.45, 2.35, 2.2, 0.58, fill: lpurple, stroke: 0.5pt + purple, radius: 2pt)
  content((9.55, 2.64), text(size: 8pt)[鸟嘌呤 G], anchor: "center")
  line((10.68, 5.04), (11.55, 5.04), stroke: 0.6pt + gray, mark: (end: "bar", scale: 0.4))
  line((10.68, 4.24), (11.55, 4.24), stroke: 0.6pt + gray)
  content((12.35, 4.64), text(size: 7.8pt, fill: gray)[A 与 T 配对（2 个氢键）], anchor: "west")
  line((10.68, 3.44), (11.55, 3.44), stroke: 0.6pt + gray)
  content((12.35, 3.05), text(size: 7.8pt, fill: gray)[C 与 G 配对（3 个氢键）], anchor: "west")
  content((9.55, 1.25), text(size: 7.6pt, fill: gray)[碱基序列即遗传信息], anchor: "center")
})

// ---------- 图 3：DNA 与 RNA 的结构比较 ----------
#let cetz-rna-dna() = canvas(length: 0.95cm, {
  import draw: *
  // 左：DNA
  content((2.6, 4.65), text(size: 9pt, weight: "bold", fill: blue)[DNA（双链双螺旋）], anchor: "center")
  let n = 300
  let xs1 = ()
  let xs2 = ()
  for i in range(n + 1) {
    let y = 0.45 + 3.45 * i / n
    let x = 2.6 + 0.5 * calc.sin(i * 360deg * 2.25 / n)
    xs1.push((x, y))
    xs2.push((2.6 - 0.5 * calc.sin(i * 360deg * 2.25 / n), y))
  }
  line(..xs1, stroke: 1.2pt + blue)
  line(..xs2, stroke: 1.2pt + blue.darken(25%))
  for j in range(9) {
    let y = 0.45 + 3.45 * (2 * j + 1) / 18
    let dx = 0.5 * calc.sin(((2 * j + 1) / 18) * 360deg * 2.25)
    line((2.6 + dx, y), (2.6 - dx, y), stroke: 0.55pt + gray)
  }
  content((2.6, 0.1), text(size: 7.6pt, fill: gray)[两条链，碱基为 A、T、C、G], anchor: "center")
  content((2.6, -0.35), text(size: 7.4pt, fill: gray)[糖为脱氧核糖，通常碱基配对], anchor: "center")

  // 右：RNA
  content((9.0, 4.65), text(size: 9pt, weight: "bold", fill: green)[RNA（通常为单链）], anchor: "center")
  let ys = ()
  for i in range(250 + 1) {
    let x = 6.8 + 4.4 * i / 250
    let y = 2.2 + 0.55 * calc.sin(i * 360deg * 25 / 9 / 250)
    ys.push((x, y))
  }
  line(..ys, stroke: 1.25pt + green)
  for i in range(1, 25, step: 3) {
    let x = 6.8 + 4.4 * i / 25
    let y = 2.2 + 0.55 * calc.sin(i * 360deg / 9)
    let up = if calc.sin(i * 360deg / 9) > 0 { 1 } else { -1 }
    line((x, y), (x, y + 0.42 * up), stroke: 0.7pt + green.darken(15%))
    if calc.rem(i, 6) == 1 {
      content((x, y + 0.85 * up), text(size: 6.8pt, fill: green.darken(20%))[碱基], anchor: "center")
    }
  }
  content((9.0, 0.78), text(size: 8pt, fill: green.darken(15%))[U（尿嘧啶）取代 T], anchor: "center")
  content((9.0, -0.1), text(size: 7.6pt, fill: gray)[单链，可局部折叠配对], anchor: "center")
  content((9.0, -0.55), text(size: 7.4pt, fill: gray)[糖为核糖：mRNA、tRNA、rRNA], anchor: "center")
})

// ---------- 图 5：DNA 复制 ----------
#let cetz-replication() = canvas(length: 0.95cm, {
  import draw: *
  let st = 1.2pt + blue
  // 亲本双链（左侧）
  line((0.5, 3.55), (3.2, 3.55), stroke: 1.4pt + blue)
  line((0.5, 2.55), (3.2, 2.55), stroke: 1.4pt + green)
  // 复制叉：上链与下链分开
  line((3.2, 3.55), (6.4, 4.75), (11.5, 4.75), stroke: 1.4pt + blue)
  line((3.2, 2.55), (6.4, 1.35), (11.5, 1.35), stroke: 1.4pt + green)
  // 复制叉位置标出
  circle((3.2, 3.05), radius: 0.16, fill: red, stroke: none)
  content((2.95, 3.2), text(size: 7.2pt, fill: red)[解旋酶], anchor: "east")
  content((3.1, 1.85), text(size: 7.6pt, fill: red)[复制叉], anchor: "east")
  content((1.7, 4.15), text(size: 7.8pt, fill: blue)[亲本双链], anchor: "center")

  // 前导链（连续）
  line((4.2, 4.1), (11.2, 4.1), stroke: 0.95pt + blue.darken(25%), mark: (end: "stealth", scale: 0.45))
  content((8.1, 4.35), text(size: 7.4pt, fill: blue.darken(25%))[前导链：连续合成 5′→3′], anchor: "center")
  // 后随链（不连续，冈崎片段）
  let segs = ((4.4, 5.0), (6.0, 5.0), (7.6, 5.0), (9.2, 5.0), (10.8, 5.0))
  for s in segs {
    line((s.at(0), 5.15), (s.at(0) + 1.15, 5.15), stroke: 1.0pt + orange, mark: (end: "stealth", scale: 0.4))
  }
  content((8.4, 5.78), text(size: 7.4pt, fill: orange)[后随链：不连续合成（冈崎片段）], anchor: "center")
  // 引物
  for x in (4.5, 6.1, 7.7, 9.3, 10.9) {
    rbox(x, 5.25, 0.38, 0.25, fill: lred, stroke: 0.45pt + red, radius: 1pt)
  }
  content((0.6, 6.15), text(size: 7pt, fill: red)[RNA 引物（引物酶合成）], anchor: "west")
  // 酶标注
  content((3.9, 3.0), text(size: 7.4pt, fill: blue)[DNA 聚合酶：沿模板延伸新链], anchor: "west")
  content((8.2, 2.55), text(size: 7.4pt, fill: orange)[DNA 连接酶：连接冈崎片段], anchor: "west")
  content((8.0, 0.45), text(size: 7.3pt, fill: gray)[半保留复制：每个子代分子保留一条亲本链], anchor: "center")
  // 连接酶箭头
  line((9.6, 3.35), (8.35, 4.9), stroke: (paint: orange, thickness: 0.55pt, dash: "dashed"), mark: (end: "stealth", scale: 0.4))
})

// ---------- 图 6：中心法则 ----------
#let cetz-central-dogma() = canvas(length: 0.95cm, {
  import draw: *
  // 节点
  rbox(0.8, 3.05, 2.8, 1.1, fill: lblue, stroke: 0.9pt + blue, radius: 4pt)
  content((2.2, 3.6), text(size: 9.5pt, weight: "bold", fill: blue)[DNA], anchor: "center")
  rbox(5.8, 1.35, 2.8, 1.1, fill: lgreen, stroke: 0.9pt + green, radius: 4pt)
  content((7.2, 1.9), text(size: 9.5pt, weight: "bold", fill: green)[RNA], anchor: "center")
  rbox(10.8, 3.05, 2.8, 1.1, fill: lorange, stroke: 0.9pt + orange, radius: 4pt)
  content((12.2, 3.6), text(size: 9.5pt, weight: "bold", fill: orange)[蛋白质], anchor: "center")

  // 复制：DNA 自环
  line((1.5, 4.2), (1.5, 5.25), (3.5, 5.25), (3.5, 4.2), stroke: 0.9pt + blue, mark: (end: "stealth", scale: 0.45))
  content((2.5, 5.62), text(size: 8pt, fill: blue)[复制], anchor: "center")
  // 转录 DNA→RNA
  line((3.35, 3.15), (6.0, 2.0), stroke: 0.95pt + red, mark: (end: "stealth", scale: 0.5))
  content((4.8, 2.62), text(size: 7.2pt, fill: red)[转录（DNA→mRNA）], anchor: "center", frame: "rect", fill: white, stroke: none, padding: 1.0pt)
  // 翻译 RNA→蛋白质
  line((8.35, 2.0), (11.0, 3.15), stroke: 0.95pt + green, mark: (end: "stealth", scale: 0.5))
  content((9.5, 2.55), text(size: 7.2pt, fill: green)[翻译（mRNA→多肽）], anchor: "center", frame: "rect", fill: white, stroke: none, padding: 1.0pt)
  // RNA 复制（虚线自环）
  line((6.3, 1.25), (6.3, 0.45), (8.1, 0.45), (8.1, 1.25), stroke: (paint: green, thickness: 0.65pt, dash: "dashed"), mark: (end: "stealth", scale: 0.4))
  content((7.2, 0.08), text(size: 7.2pt, fill: green)[某些病毒中的 RNA 复制], anchor: "center")
  // 逆转录注释（可选）
  content((7.2, 4.25), text(size: 7.4pt, fill: gray)[遗传信息流动：复制、转录、翻译], anchor: "center")
})

// ---------- 图 8：镰状细胞贫血的点突变 ----------
#let cetz-sickle() = canvas(length: 0.92cm, {
  import draw: *
  content((0.2, 6.35), text(size: 8.8pt, weight: "bold")[正常血红蛋白（β-珠蛋白）], anchor: "west")
  content((0.2, 4.95), text(size: 8.8pt, weight: "bold")[突变血红蛋白（镰状细胞）], anchor: "west")
  let codon(x, y, s, col: ink, fill: lyellow) = {
    rbox(x, y, 0.72, 0.42, fill: fill, stroke: 0.5pt + col, radius: 1.5pt)
    content((x + 0.36, y + 0.21), text(size: 8pt, fill: col)[#s], anchor: "center")
  }
  // 正常：DNA CTT → mRNA GAA → Glu
  content((0.2, 5.7), text(size: 7.2pt, fill: gray)[DNA], anchor: "west")
  codon(1.2, 5.52, "C"); codon(1.98, 5.52, "T"); codon(2.76, 5.52, "T")
  line((3.58, 5.73), (4.12, 5.73), stroke: 0.7pt + gray, mark: (end: "stealth", scale: 0.4))
  content((3.85, 5.98), text(size: 6.5pt, fill: gray)[转录], anchor: "center")
  codon(4.28, 5.52, "G", fill: lgreen); codon(5.06, 5.52, "A", fill: lgreen); codon(5.84, 5.52, "A", fill: lgreen)
  line((6.66, 5.73), (7.2, 5.73), stroke: 0.7pt + gray, mark: (end: "stealth", scale: 0.4))
  content((6.93, 5.98), text(size: 6.5pt, fill: gray)[翻译], anchor: "center")
  rbox(7.35, 5.49, 1.18, 0.48, fill: lblue, stroke: 0.6pt + blue, radius: 2pt)
  content((7.94, 5.73), text(size: 8pt, fill: blue)[谷氨酸], anchor: "center")

  // 突变：DNA CAT → mRNA GUA → Val
  content((0.2, 4.3), text(size: 7.2pt, fill: gray)[DNA], anchor: "west")
  codon(1.2, 4.12, "C"); codon(1.98, 4.12, "A", fill: lred, col: red); codon(2.76, 4.12, "T")
  line((3.58, 4.33), (4.12, 4.33), stroke: 0.7pt + gray, mark: (end: "stealth", scale: 0.4))
  content((3.85, 4.58), text(size: 6.5pt, fill: gray)[转录], anchor: "center")
  codon(4.28, 4.12, "G", fill: lred, col: red); codon(5.06, 4.12, "U", fill: lred, col: red); codon(5.84, 4.12, "A", fill: lred, col: red)
  line((6.66, 4.33), (7.2, 4.33), stroke: 0.7pt + gray, mark: (end: "stealth", scale: 0.4))
  content((6.93, 4.58), text(size: 6.5pt, fill: gray)[翻译], anchor: "center")
  rbox(7.35, 4.09, 1.18, 0.48, fill: lred, stroke: 0.6pt + red, radius: 2pt)
  content((7.94, 4.33), text(size: 8pt, fill: red)[缬氨酸], anchor: "center")
  content((0.2, 3.45), text(size: 7pt, fill: red)[点突变：CTT → CAT（第 6 位密码子 GAA → GUA）], anchor: "west")

  // 右侧：红细胞形态对比
  content((11.55, 6.35), text(size: 8.4pt, weight: "bold")[红细胞形态], anchor: "center")
  circle((11.35, 5.45), radius: 0.46, fill: lred, stroke: 0.7pt + red)
  circle((11.35, 5.45), radius: 0.25, fill: white, stroke: none)
  content((11.35, 4.7), text(size: 6.9pt, fill: red)[正常：双凹圆盘状], anchor: "center")
  // 镰状红细胞
  line((10.85, 3.85), (11.35, 4.05), (11.9, 3.9), (11.75, 3.68), (11.2, 3.56), (10.8, 3.63), close: true, fill: lred, stroke: 0.7pt + red)
  content((11.35, 3.12), text(size: 6.9pt, fill: red)[镰状：刚性纤维状], anchor: "center")
  content((7.0, 2.35), text(size: 7.4pt, fill: gray)[血红蛋白分子聚集 → 红细胞变形 → 镰状细胞病], anchor: "center")
})

// ---------- 图 9：突变类型 ----------
#let cetz-mutations() = canvas(length: 0.95cm, {
  import draw: *
  let row(y, label, seq, note, col: ink) = {
    content((0.1, y + 0.2), text(size: 7.8pt, weight: "bold", fill: col)[#label], anchor: "west")
    content((2.45, y + 0.2), text(size: 8.6pt, font: "Times New Roman", fill: col)[#seq], anchor: "west")
    content((9.1, y + 0.2), text(size: 7.4pt, fill: gray)[#note], anchor: "west")
  }
  row(5.55, [原始序列], [5′-AUG CAG UCG CAG-3′], [Met–Gln–Ser–Gln])
  line((0.2, 5.25), (12.6, 5.25), stroke: 0.4pt + lgray)
  row(4.75, [同义突变], [5′-AUG CAG UCA CAG-3′], [Ser→Ser，氨基酸不变；密码子简并性], col: green)
  row(3.95, [错义突变], [5′-AUG CAG UGG CAG-3′], [Ser→Trp，单个氨基酸改变], col: orange)
  row(3.15, [无义突变], [5′-AUG CAG UAG CAG-3′], [UAG 为终止密码子，翻译提前终止], col: red)
  row(2.35, [移码突变], [5′-AUG CAG A UC GCA G-3′], [碱基插入非 3 的倍数，阅读框改变], col: purple)
  row(1.55, [框内缺失], [5′-AUG CAG CAG-3′], [缺失 3 个碱基，保留阅读框], col: teal)
  line((0.2, 1.15), (12.6, 1.15), stroke: 0.4pt + lgray)
  content((0.2, 0.72), text(size: 7.6pt, weight: "bold")[大片段结构变异：], anchor: "west")
  content((2.8, 0.72), text(size: 7.5pt)[重复（duplication）· 缺失（deletion）· 倒位（inversion）· 易位（translocation）], anchor: "west")
})

// ---------- 图 12：RFLP 原理 ----------
#let cetz-rflp() = canvas(length: 0.95cm, {
  import draw: *
  content((0.2, 6.0), text(size: 8.6pt, weight: "bold")[限制性内切酶识别位点差异], anchor: "west")
  // 等位基因 1
  content((0.2, 4.85), text(size: 7.8pt, fill: blue)[等位基因 1], anchor: "west")
  line((1.5, 5.0), (10.3, 5.0), stroke: 1.3pt + blue)
  for x in (3.2, 5.5, 7.8) {
    line((x, 4.72), (x, 5.28), stroke: 1.2pt + red)
    line((x, 5.0), (x + 0.35, 5.28), stroke: 0.9pt + red)
  }
  content((5.5, 5.55), text(size: 7.4pt, fill: red)[3 个酶切位点 → 4 个片段], anchor: "center")
  // 等位基因 2（缺少中间位点）
  content((0.2, 3.55), text(size: 7.8pt, fill: green)[等位基因 2], anchor: "west")
  line((1.5, 3.7), (10.3, 3.7), stroke: 1.3pt + green)
  for x in (3.2, 7.8) {
    line((x, 3.42), (x, 3.98), stroke: 1.2pt + red)
    line((x, 3.7), (x + 0.35, 3.98), stroke: 0.9pt + red)
  }
  content((5.5, 4.25), text(size: 7.4pt, fill: red)[缺失中间位点 → 3 个片段（含 1 个较长片段）], anchor: "center")

  // 凝胶示意
  rbox(10.9, 0.75, 2.6, 4.55, fill: lblue.lighten(25%), stroke: 0.7pt + blue, radius: 2pt)
  content((12.2, 5.55), text(size: 8pt, weight: "bold")[凝胶电泳], anchor: "center")
  content((11.35, 4.95), text(size: 6.9pt, fill: gray)[1], anchor: "center")
  content((12.2, 4.95), text(size: 6.9pt, fill: gray)[2], anchor: "center")
  // 泳道条带（上：长片段，下：短片段）
  let band(y, x, w: 0.5, col: blue) = rbox(x, y, w, 0.16, fill: col, stroke: none, radius: 1pt)
  // 泳道 1
  band(4.35, 11.12, col: blue); band(3.55, 11.12, col: blue); band(2.75, 11.12, col: blue); band(2.0, 11.12, col: blue)
  // 泳道 2
  band(4.35, 11.98, col: green); band(2.75, 11.98, col: green); band(2.0, 11.98, col: green)
  // 分子量标注
  content((13.65, 4.43), text(size: 6.6pt, fill: gray)[大], anchor: "west")
  content((13.65, 2.08), text(size: 6.6pt, fill: gray)[小], anchor: "west")
  line((10.4, 2.1), (13.55, 2.1), stroke: (paint: gray, thickness: 0.4pt, dash: "dashed"))
  content((5.4, 1.15), text(size: 7.4pt, fill: gray)[酶切 → 按片段长度分离 → 比较条带模式], anchor: "center")
  content((5.4, 0.55), text(size: 7.4pt, fill: gray)[片段长度多态性反映个体间识别位点的差异], anchor: "center")
})

// ---------- 图 13：PCR 原理 ----------
#let cetz-pcr() = canvas(length: 0.95cm, {
  import draw: *
  // 循环三角形
  let box(x, y, title, temp, note, col, fillc) = {
    rbox(x, y, 3.45, 1.55, fill: fillc, stroke: 0.8pt + col, radius: 4pt)
    content((x + 1.72, y + 1.15), text(size: 8.4pt, weight: "bold", fill: col)[#title], anchor: "center")
    content((x + 1.72, y + 0.72), text(size: 7.6pt, fill: col)[#temp], anchor: "center")
    content((x + 1.72, y + 0.32), text(size: 7pt, fill: gray)[#note], anchor: "center")
  }
  box(0.2, 3.5, [变性], [94–98 ℃], [双链 DNA 解开为单链], red, lred)
  box(4.9, 1.25, [退火], [约 50–65 ℃], [引物与模板互补结合], blue, lblue)
  box(9.6, 3.5, [延伸], [72 ℃], [DNA 聚合酶合成新链], green, lgreen)
  // 循环箭头
  line((3.65, 4.25), (4.9, 2.35), stroke: 0.9pt + gray, mark: (end: "stealth", scale: 0.5))
  line((8.35, 2.05), (9.6, 4.25), stroke: 0.9pt + gray, mark: (end: "stealth", scale: 0.5))
  line((9.7, 4.3), (7.2, 5.45), (3.7, 4.3), stroke: 0.9pt + gray, mark: (end: "stealth", scale: 0.5))
  content((6.62, 5.75), text(size: 7.8pt, fill: gray)[循环重复 20–40 轮], anchor: "center")
  // 产物示意
  content((6.62, 0.78), text(size: 7.4pt, fill: gray)[起始：1 个模板 → 第 1 轮 2 个 → 第 2 轮 4 个 → … → 数百万至数十亿个拷贝], anchor: "center")
  content((6.62, 0.28), text(size: 7.4pt, fill: gray)[目标片段以 2ⁿ 指数扩增：每轮产物约加倍], anchor: "center")
})

// ---------- 图 14：Sanger 双脱氧链终止法 ----------
#let cetz-sanger() = canvas(length: 0.95cm, {
  import draw: *
  content((0.2, 6.62), text(size: 8.6pt, weight: "bold")[双脱氧链终止法测序], anchor: "west")
  // 模板与引物
  content((0.2, 5.78), text(size: 7.4pt, fill: gray)[模板], anchor: "west")
  line((1.2, 5.45), (9.1, 5.45), stroke: 1.3pt + blue)
  content((9.25, 5.45), text(size: 7.4pt, fill: blue)[3′], anchor: "west")
  content((0.95, 5.45), text(size: 7.4pt, fill: blue)[5′], anchor: "east")
  rbox(1.5, 5.72, 1.6, 0.36, fill: lgreen, stroke: 0.6pt + green, radius: 1.5pt)
  content((2.3, 5.9), text(size: 7pt, fill: green)[引物], anchor: "center")
  content((5.1, 6.62), text(size: 7.2pt, fill: gray)[DNA 聚合酶 + dNTPs + 荧光标记 ddNTPs], anchor: "west")
  // 新链延伸与终止
  line((3.1, 5.25), (8.6, 5.25), stroke: 1.1pt + green, mark: (end: "stealth", scale: 0.45))
  content((5.9, 4.88), text(size: 7.2pt, fill: green)[ddNTP 掺入后无法继续延伸 → 链终止], anchor: "center")
  // 四个毛细管泳道
  let lanes = (("G", 0.0, red), ("A", 1.0, blue), ("T", 2.0, green), ("C", 3.0, orange))
  let y0 = 0.45
  for (base, dx, col) in lanes {
    let x = 0.8 + dx * 1.0
    rbox(x, y0, 0.62, 3.35, fill: bg, stroke: 0.4pt + lgray, radius: 1pt)
    content((x + 0.31, 4.05), text(size: 8pt, weight: "bold", fill: col)[#base], anchor: "center")
    // 条带
    for (j, yy) in (0.85, 1.25, 1.65, 2.05, 2.45, 2.85, 3.25).enumerate() {
      if calc.rem(j + dx, 2) == 0 {
        rbox(x + 0.08, yy, 0.46, 0.12, fill: col, stroke: none, radius: 1pt)
      }
    }
  }
  content((2.35, 4.55), text(size: 7.2pt, fill: gray)[按片段长度分离，由短到长读取], anchor: "center")
  // 读序
  rbox(4.4, 1.25, 3.55, 2.05, fill: lyellow, stroke: 0.6pt + yellow, radius: 2pt)
  content((6.55, 2.95), text(size: 7.6pt, weight: "bold", fill: orange.darken(20%))[荧光信号读序], anchor: "center")
  content((6.55, 2.25), text(size: 7.6pt, font: "Times New Roman")[5′-G A T C A G T C-3′], anchor: "center")
  content((6.55, 1.6), text(size: 7pt, fill: gray)[由短片段到长片段依次读取], anchor: "center")
  // 右侧说明
  content((8.95, 2.4), text(size: 7.4pt, fill: gray)[ddNTP 缺少 3′-OH], anchor: "west")
  content((8.95, 1.95), text(size: 7.4pt, fill: gray)[导致合成在该碱基处终止], anchor: "west")
  content((8.95, 1.5), text(size: 7.4pt, fill: gray)[四种碱基各用一个反应], anchor: "west")
  content((8.95, 1.05), text(size: 7.4pt, fill: gray)[即可确定模板序列], anchor: "west")
})

// ---------- 图 16：物种形成模式 ----------
#let cetz-speciation() = canvas(length: 0.95cm, {
  import draw: *
  let panel(x, y, title, subtitle, kind) = {
    rbox(x, y, 6.15, 2.75, fill: bg, stroke: 0.5pt + lgray, radius: 3pt)
    content((x + 0.25, y + 2.45), text(size: 8.6pt, weight: "bold", fill: blue)[#title], anchor: "west")
    content((x + 0.25, y + 2.12), text(size: 6.9pt, fill: gray)[#subtitle], anchor: "west")
    let cx = x + 3.08
    let cy = y + 1.02
    if kind == "allo" {
      circle((cx - 1.55, cy), radius: 0.58, fill: lblue, stroke: 0.8pt + blue)
      circle((cx + 1.55, cy), radius: 0.58, fill: lgreen, stroke: 0.8pt + green)
      line((cx, cy - 1.0), (cx, cy + 1.0), stroke: 1.4pt + red)
      content((cx, cy - 0.28), text(size: 6.5pt, fill: red)[地理屏障], anchor: "center")
      content((cx - 1.55, cy - 0.86), text(size: 6.7pt)[种群 1], anchor: "center")
      content((cx + 1.55, cy - 0.88), text(size: 6.7pt)[种群 2], anchor: "center")
    } else if kind == "sym" {
      circle((cx - 0.9, cy + 0.05), radius: 0.52, fill: lblue, stroke: 0.8pt + blue)
      circle((cx + 0.9, cy + 0.05), radius: 0.52, fill: lgreen, stroke: 0.8pt + green)
      rbox(cx - 1.95, cy - 0.9, 3.9, 1.8, fill: none, stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"), radius: 4pt)
      content((cx, cy - 0.75), text(size: 6.4pt, fill: gray)[多倍化 / 分裂选择 / 行为隔离], anchor: "center")
    } else if kind == "para" {
      rbox(cx - 1.95, cy - 0.55, 1.95, 1.1, fill: lblue, stroke: none)
      rbox(cx, cy - 0.55, 1.95, 1.1, fill: lgreen, stroke: none)
      line((cx, cy - 0.88), (cx, cy + 0.88), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
      circle((cx - 1.15, cy), radius: 0.38, fill: blue, stroke: none)
      circle((cx + 1.15, cy), radius: 0.38, fill: green, stroke: none)
      content((cx - 1.2, cy - 0.78), text(size: 6.4pt)[环境 A], anchor: "center")
      content((cx + 1.2, cy - 0.78), text(size: 6.4pt)[环境 B], anchor: "center")
    } else {
      circle((cx - 0.85, cy + 0.05), radius: 0.82, fill: lblue, stroke: 0.8pt + blue)
      circle((cx + 1.45, cy - 0.15), radius: 0.3, fill: lgreen, stroke: 0.8pt + green)
      line((cx - 0.05, cy + 0.3), (cx + 1.12, cy + 0.05), stroke: 0.7pt + gray, mark: (end: "stealth", scale: 0.4))
      content((cx - 0.85, cy + 0.05), text(size: 6.6pt, fill: blue)[大种群], anchor: "center")
      content((cx - 0.85, cy - 0.72), text(size: 6.6pt)[祖先种群], anchor: "center")
      content((cx + 1.45, cy - 0.68), text(size: 6.4pt)[边缘小种群], anchor: "center")
    }
  }
  panel(0.2, 3.42, [异域物种形成], [地理隔离阻断基因流，种群独立演化], "allo")
  panel(6.6, 3.42, [同域物种形成], [同一区域内发生生殖隔离], "sym")
  panel(0.2, 0.15, [邻域物种形成], [相邻种群沿环境梯度分化], "para")
  panel(6.6, 0.15, [边域物种形成], [小种群在分布区边缘快速分化], "peri")
})

// ---------- 图 18：杂交的演化结局 ----------
#let cetz-hybridization() = canvas(length: 0.95cm, {
  import draw: *
  let fish(x, y, col, label: none, s: 0.36) = {
    // 鱼身 + 尾
    circle((x, y), radius: s, fill: col, stroke: 0.4pt + ink)
    line((x - s * 0.9, y), (x - s * 1.55, y + s * 0.55), (x - s * 1.55, y - s * 0.55), close: true, fill: col, stroke: 0.4pt + ink)
    if label != none {
      content((x, y - s * 1.45), text(size: 6pt, fill: gray)[#label], anchor: "center")
    }
  }
  let title(x, y, t) = content((x, y), text(size: 7.5pt, weight: "bold")[#t], anchor: "center")
  let bar(x, y, w: 1.9, frac: 0.5) = {
    rbox(x, y, w, 0.18, fill: lblue, stroke: none)
    rbox(x + w * frac, y, w * (1 - frac), 0.18, fill: lgreen, stroke: none)
  }
  let col = 3.95
  // 第一行
  title(2.05, 5.35, [(1) 无显著变化])
  fish(1.4, 4.65, blue); fish(2.55, 4.65, green)
  bar(1.1, 3.95, frac: 0.5)
  title(5.95, 5.35, [(2) 两物种融合])
  fish(5.3, 4.65, blue); fish(6.45, 4.65, green)
  fish(5.95, 3.55, teal, s: 0.3)
  bar(5.0, 3.95, frac: 0.5)
  title(9.85, 5.35, [(3) 一种入侵并占优])
  fish(9.2, 4.65, blue); fish(10.35, 4.65, green)
  fish(9.35, 3.55, blue, s: 0.3)
  bar(8.9, 3.95, frac: 0.8)
  // 第二行
  title(2.05, 2.85, [(4) 稳定杂交带])
  fish(1.4, 2.15, blue); fish(2.55, 2.15, green); fish(1.95, 1.45, teal, s: 0.28)
  bar(1.1, 1.05, frac: 0.5)
  // 杂交带：中间蓝绿相间
  rbox(1.75, 1.05, 0.6, 0.18, fill: teal, stroke: none)
  title(5.95, 2.85, [(5) 基因渗入])
  fish(5.15, 2.15, blue); fish(6.75, 2.15, green)
  content((5.95, 2.1), text(size: 8pt, fill: red)[↔], anchor: "center")
  content((5.95, 1.55), text(size: 6.3pt, fill: gray)[少数基因交换], anchor: "center")
  bar(5.0, 1.05, frac: 0.25)
  title(9.85, 2.85, [(6) 形成新杂交物种])
  fish(9.2, 2.15, blue); fish(10.35, 2.15, green)
  fish(9.8, 1.45, purple, s: 0.3)
  bar(8.9, 1.05, frac: 0.5)
  content((5.95, 0.35), text(size: 7.3pt, fill: gray)[蓝色与绿色代表两个亲本物种；蓝绿混合代表杂交个体或渐渗基因组], anchor: "center")
})

// ---------- 图 20：集合种群 ----------
#let cetz-metapop() = canvas(length: 0.95cm, {
  import draw: *
  let patch(x, y, w, h, label, col, fillc) = {
    rbox(x, y, w, h, fill: fillc, stroke: 0.8pt + col, radius: 6pt)
    content((x + w / 2, y + h / 2), text(size: 8.2pt, weight: "bold", fill: col)[#label], anchor: "center")
  }
  patch(5.1, 2.5, 2.4, 1.3, [1 源种群], blue, lblue)
  patch(1.1, 4.3, 1.7, 1.0, [1.a], green, lgreen)
  patch(9.5, 4.4, 1.7, 1.0, [1.b], green, lgreen)
  patch(9.1, 0.9, 1.7, 1.0, [1.c], orange, lorange)
  patch(1.0, 1.0, 1.9, 1.0, [2 亚种群], gray, bg)
  line((6.3, 3.9), (2.9, 4.7), stroke: 0.8pt + gray, mark: (end: "stealth", scale: 0.45))
  line((6.3, 3.8), (9.4, 4.8), stroke: 0.8pt + gray, mark: (end: "stealth", scale: 0.45))
  line((6.0, 2.5), (9.5, 1.6), stroke: 0.8pt + gray, mark: (end: "stealth", scale: 0.45))
  line((5.0, 3.1), (2.75, 1.7), stroke: (paint: gray, thickness: 0.55pt, dash: "dashed"), mark: (end: "stealth", scale: 0.4))
  content((4.25, 3.95), text(size: 6.7pt, fill: gray)[迁出/迁入], anchor: "center", frame: "rect", fill: bg, stroke: none, padding: 1pt)
  content((8.25, 4.78), text(size: 6.7pt, fill: gray)[基因流], anchor: "center")
  content((7.85, 2.15), text(size: 6.7pt, fill: gray)[定殖], anchor: "center", frame: "rect", fill: bg, stroke: none, padding: 1pt)
  content((3.6, 2.75), text(size: 6.7pt, fill: gray)[扩散], anchor: "center")
  content((6.3, 5.85), text(size: 8.4pt, weight: "bold")[集合种群结构], anchor: "center")
  content((6.3, 0.35), text(size: 7.2pt, fill: gray)[局部种群占据相互隔离的斑块；局部灭绝后可由其他斑块个体重新定殖], anchor: "center")
})

// ---------- 图 21：哈迪–温伯格平衡示例 ----------
#let hwe-example() = block(width: 100%, {
  set par(first-line-indent: 0pt, leading: 0.7em, spacing: 0.35em)
  set text(size: 8.8pt)
  block(width: 94%, {
    set align(center)
    text(size: 9.2pt, weight: "bold", fill: blue)[哈迪–温伯格平衡算例]
    v(0.35em)
    text(size: 8.4pt)[亲代：1000 个个体，等位基因频率 $p = 0.6$（A），$q = 0.4$（a）]
    v(0.45em)
    grid(columns: (1.35fr, 1fr, 1fr, 1fr), column-gutter: 0.45em, row-gutter: 0.38em,
      align: center + horizon,
      [], [AA], [Aa], [aa],
      [个体数], [360], [480], [160],
      [基因型频率], [$p^2 = 0.36$], [$2 p q = 0.48$], [$q^2 = 0.16$],
    )
    v(0.35em)
    text(size: 8.5pt)[等位基因频率：$p = (2 times 360 + 480) \/ 2000 = 0.6$，$q = (2 times 160 + 480) \/ 2000 = 0.4$。]
    v(0.5em)
    text(size: 8.6pt, weight: "bold")[配子随机结合（庞氏表）]
    v(0.35em)
    grid(columns: (auto, 1fr, 1fr), column-gutter: 0.5em, row-gutter: 0.38em,
      align: center + horizon,
      [], [父本配子 A（0.6）], [父本配子 a（0.4）],
      [母本配子 A（0.6）], [AA：$p^2 = 0.36$], [Aa：$p q = 0.24$],
      [母本配子 a（0.4）], [Aa：$p q = 0.24$], [aa：$q^2 = 0.16$],
    )
    v(0.45em)
    text(size: 8.5pt)[子代基因型频率仍为 $p^2 : 2 p q : q^2 = 0.36 : 0.48 : 0.16$，等位基因频率保持 $p = 0.6$、$q = 0.4$。]
  })
})

// ---------- 图 22：瓶颈效应 ----------
#let cetz-bottleneck() = canvas(length: 0.92cm, {
  import draw: *
  let cols = (blue, green, red, orange, purple, teal)
  // 初始群落点阵
  let dots(x0, y0, nx, ny, seed: 0, skip: ()) = {
    let k = 0
    for i in range(nx) {
      for j in range(ny) {
        k += 1
        if not (k in skip) {
          circle((x0 + i * 0.38, y0 + j * 0.34), radius: 0.115, fill: cols.at(calc.rem(k * 7 + 3, 6)), stroke: none)
        }
      }
    }
  }
  content((0.2, 6.35), text(size: 8.6pt, weight: "bold")[宽松瓶颈], anchor: "west")
  content((0.2, 5.95), text(size: 7.3pt, fill: gray)[存活个体较多，等位基因丢失有限], anchor: "west")
  dots(0.2, 4.15, 6, 4)
  // 漏斗
  line((2.75, 4.25), (3.5, 5.25), (4.35, 5.25), (5.1, 4.25), close: true, fill: lblue, stroke: 0.6pt + blue)
  content((3.92, 4.75), text(size: 7pt, fill: blue)[瓶颈], anchor: "center")
  // 瓶颈后
  dots(5.8, 4.15, 6, 4, skip: (2, 7, 11, 16, 20))
  content((7.3, 5.62), text(size: 6.9pt, fill: gray)[瓶颈后：多样性轻度下降], anchor: "center")

  content((0.2, 3.35), text(size: 8.6pt, weight: "bold")[严苛瓶颈], anchor: "west")
  content((0.2, 2.95), text(size: 7.3pt, fill: gray)[存活个体少，等位基因随机丢失、频率剧变], anchor: "west")
  dots(0.2, 1.05, 6, 4)
  line((2.75, 1.15), (3.6, 2.2), (3.75, 2.2), (4.6, 1.15), close: true, fill: lred, stroke: 0.6pt + red)
  content((3.67, 1.65), text(size: 6.5pt, fill: red)[瓶颈], anchor: "center")
  dots(5.8, 1.05, 6, 4, skip: (1, 2, 4, 6, 7, 9, 10, 12, 13, 15, 16, 18, 19, 20, 21, 22, 23, 24))
  content((7.3, 2.55), text(size: 6.9pt, fill: gray)[瓶颈后：多样性显著下降], anchor: "center")
  content((9.0, 2.1), text(size: 7.4pt, fill: gray)[瓶颈发生时间短、], anchor: "west")
  content((9.0, 1.65), text(size: 7.4pt, fill: gray)[强度大时，遗传], anchor: "west")
  content((9.0, 1.2), text(size: 7.4pt, fill: gray)[多样性损失更严重。], anchor: "west")
})

// ---------- 图 24：奠基者效应 ----------
#let cetz-founder() = canvas(length: 0.95cm, {
  import draw: *
  let cols = (blue, orange)
  // 祖先种群
  circle((2.2, 3.3), radius: 1.45, fill: bg, stroke: 0.9pt + gray)
  content((2.2, 5.0), text(size: 8.2pt, weight: "bold")[祖先种群], anchor: "center")
  let k = 0
  for i in range(7) {
    for j in range(7) {
      let x = 1.15 + i * 0.36
      let y = 2.25 + j * 0.36
      if calc.sqrt((x - 2.2) * (x - 2.2) + (y - 3.3) * (y - 3.3)) < 1.25 {
        k += 1
        circle((x, y), radius: 0.115, fill: cols.at(calc.rem(k * 5 + 1, 2)), stroke: none)
      }
    }
  }
  // 奠基者小群
  line((3.75, 4.25), (5.15, 4.85), stroke: 0.75pt + gray, mark: (end: "stealth", scale: 0.45))
  content((4.25, 5.05), text(size: 7pt, fill: gray)[少数个体迁出], anchor: "center")
  circle((6.1, 4.35), radius: 0.78, fill: lgreen.lighten(30%), stroke: 0.9pt + green)
  content((6.1, 5.35), text(size: 7.8pt, weight: "bold", fill: green)[奠基者小群], anchor: "center")
  let fcols = (blue, blue, orange, orange, orange, orange)
  for (i, c) in fcols.enumerate() {
    let ang = i * 60deg
    circle((6.1 + 0.42 * calc.cos(ang), 4.35 + 0.42 * calc.sin(ang)), radius: 0.13, fill: c, stroke: none)
  }
  // 时间箭头
  line((6.1, 3.35), (6.1, 1.85), stroke: 0.9pt + gray, mark: (end: "stealth", scale: 0.45))
  content((6.25, 2.6), text(size: 7pt, fill: gray)[时间与遗传漂变], anchor: "west")
  // 奠基者后代种群
  circle((6.1, 1.0), radius: 0.95, fill: lorange.lighten(35%), stroke: 0.9pt + orange)
  content((6.1, 2.35), text(size: 7.8pt, weight: "bold", fill: orange)[奠基者种群], anchor: "center", frame: "rect", fill: white, stroke: none, padding: 1.2pt)
  let gcols = (blue, blue, orange, orange, orange, orange, orange, orange)
  for (i, c) in gcols.enumerate() {
    let ang = i * 45deg
    circle((6.1 + 0.52 * calc.cos(ang), 1.0 + 0.52 * calc.sin(ang)), radius: 0.13, fill: c, stroke: none)
  }
  content((7.35, 1.4), text(size: 7.4pt, fill: gray)[等位基因频率显著偏离], anchor: "west")
  content((7.35, 0.95), text(size: 7.4pt, fill: gray)[祖先种群，多样性降低], anchor: "west")
  content((7.35, 0.5), text(size: 7.4pt, fill: gray)[并可能随漂变进一步加剧], anchor: "west")
})

// ---------- 图 28：单倍型与 SNP ----------
#let cetz-haplotype() = canvas(length: 1.0cm, {
  import draw: *
  content((0.2, 5.55), text(size: 8.6pt, weight: "bold")[个体序列], anchor: "west")
  content((8.6, 5.55), text(size: 8.6pt, weight: "bold")[单倍型], anchor: "center")
  let seqs = (
    ("个体 1", ("A", "G", "G", "C", "G", "A", "A", "C", "T", "T", "A", "C", "C", "G"), "CAG"),
    ("个体 2", ("A", "G", "G", "T", "G", "A", "A", "C", "T", "T", "C", "C", "C", "A"), "TCA"),
    ("个体 3", ("A", "G", "G", "T", "G", "A", "A", "C", "T", "T", "C", "C", "C", "A"), "TCA"),
    ("个体 4", ("A", "G", "G", "C", "G", "A", "A", "C", "T", "T", "A", "C", "C", "G"), "CAG"),
    ("个体 5", ("A", "G", "G", "C", "G", "A", "A", "C", "T", "T", "A", "C", "C", "G"), "CAG"),
  )
  let cw = 0.40
  let x0 = 1.7
  for (i, (name, bases, hap)) in seqs.enumerate() {
    let y = 4.8 - i * 0.72
    content((0.2, y), text(size: 7.6pt, fill: gray)[#name], anchor: "west")
    for (j, b) in bases.enumerate() {
      let x = x0 + j * cw
      content((x + cw / 2, y), text(size: 7.8pt, font: "Times New Roman", fill: if j in (3, 10, 13) { orange.darken(15%) } else { ink })[#b], anchor: "center")
    }
    content((8.6, y), text(size: 8.6pt, font: "Times New Roman", fill: if hap == "CAG" { blue } else { green })[#hap], anchor: "center")
  }
  let cols = ((3, "C/T"), (10, "A/C"), (13, "G/A"))
  for (j, lab) in cols {
    let x = x0 + j * cw
    rbox(x - 0.06, 0.55, cw + 0.12, 4.52, fill: none, stroke: (paint: orange, thickness: 0.5pt, dash: "dashed"), radius: 2pt)
    content((x + cw / 2, 0.3), text(size: 6.6pt, fill: orange)[#lab], anchor: "center")
  }
  content((4.3, 5.25), text(size: 7.1pt, fill: gray)[三个 SNP 位点决定不同单倍型], anchor: "center")
  content((8.6, 0.95), text(size: 7.1pt, fill: gray)[相同序列归为同一单倍型], anchor: "center")
})

// ---------- 图 36：灭绝漩涡 ----------
#let cetz-vortex() = canvas(length: 0.95cm, {
  import draw: *
  content((6.5, 7.15), text(size: 8.6pt, weight: "bold")[外部因素（确定性因素与随机事件）], anchor: "center")
  let facs = (
    (0.3, "栖息地丧失 / 过度利用"),
    (3.35, "入侵物种 / 污染"),
    (6.4, "气候变化 / 疾病"),
    (9.45, "环境与种群统计随机性"),
  )
  for (x, t) in facs {
    rbox(x, 6.3, 2.75, 0.58, fill: lyellow, stroke: 0.55pt + orange, radius: 3pt)
    content((x + 1.375, 6.59), text(size: 6.7pt)[#t], anchor: "center")
  }
  line((6.5, 6.3), (6.5, 5.72), stroke: 0.85pt + gray, mark: (end: "stealth", scale: 0.45))
  content((6.72, 6.0), text(size: 6.7pt, fill: gray)[施压], anchor: "west")

  let node(x, y, t, fillc: lyellow.lighten(15%), col: orange) = {
    rbox(x, y, 2.7, 0.62, fill: fillc, stroke: 0.65pt + col, radius: 4pt)
    content((x + 1.35, y + 0.31), text(size: 7.2pt, fill: ink)[#t], anchor: "center")
  }
  node(5.15, 5.05, [有效种群规模下降])
  node(7.95, 3.95, [近交增加])
  node(7.25, 1.75, [遗传负荷上升])
  node(3.05, 1.75, [适应力下降])
  node(2.35, 3.95, [遗传漂变增强])
  // 循环箭头
  line((7.85, 5.25), (8.3, 4.62), stroke: 0.8pt + red, mark: (end: "stealth", scale: 0.45))
  line((9.2, 3.95), (9.05, 2.42), stroke: 0.8pt + red, mark: (end: "stealth", scale: 0.45))
  line((7.25, 2.06), (5.8, 2.06), stroke: 0.8pt + red, mark: (end: "stealth", scale: 0.45))
  line((4.35, 2.37), (3.75, 3.9), stroke: 0.8pt + red, mark: (end: "stealth", scale: 0.45))
  line((4.2, 4.56), (5.1, 5.15), stroke: 0.8pt + red, mark: (end: "stealth", scale: 0.45))
  content((6.5, 3.55), text(size: 8.2pt, weight: "bold", fill: red)[正反馈循环], anchor: "center")
  content((6.5, 3.05), text(size: 7.2pt, fill: gray)[种群越小，风险越高], anchor: "center")
  // 灭绝
  line((6.5, 1.75), (6.5, 1.0), stroke: 0.95pt + ink, mark: (end: "stealth", scale: 0.5))
  rbox(5.3, 0.3, 2.4, 0.62, fill: ink, stroke: none, radius: 2pt)
  content((6.5, 0.61), text(size: 8.4pt, fill: white, weight: "bold")[灭绝], anchor: "center")
})
