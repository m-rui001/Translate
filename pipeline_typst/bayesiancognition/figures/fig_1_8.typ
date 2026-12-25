// 图 1.8 —— 词项共现的概念网络（原图 1053×899）
// 中央椭圆为停用词 THE/OF/IN/AND/A；四个蓝色主题簇向外连接红色叶节点。
#import "_kit.typ": *
#let W = 1053
#let H = 899
#let K = kit(W, H, wcm: 14.0)
#let (ellipse, ln, txt) = (K.ellipse, K.ln, K.txt)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let blue = rgb("#27437a")
    let red = rgb("#d0301e")
    let node(cx, cy, rx, ry, lines, col, size: 6.2pt) = {
      (K.ellipse)(cx, cy, rx, ry, fill: white, stroke: st(col, 1.0pt))
      for (i, s) in lines.enumerate() {
        txt(cx, cy - (lines.len() - 1) * 5.9 + i * 11.8, s, size: size)
      }
    }
    // 中央
    node(572, 455, 40, 72, ("THE", "的", "在", "和", "一只"), ink, size: 7.4pt)
    // 四个蓝色主题节点
    node(345, 350, 73, 56, ("结构", "折叠", "状态", "结构", "reaction"), blue, size: 7pt)
    node(492, 250, 45, 48, ("t", "cd", "细胞", "antigen", "il"), blue, size: 7pt)
    node(733, 285, 68, 48, ("neurons", "大脑", "neuronal", "cortex", "记忆"), blue, size: 7pt)
    node(742, 560, 75, 56, ("species", "evolution", "genetic", "populations", "population"), blue, size: 7pt)
    node(377, 598, 75, 52, ("enzyme", "biosynthesis", "acid", "coli", "synthase"), blue, size: 7pt)
    // 连接中心与主题
    for (cx, cy, rx, ry) in ((345,350,73,56),(492,250,45,48),(733,285,68,48),(742,560,75,56),(377,598,75,52)) {
      let dx = cx - 572; let dy = cy - 455
      let L = calc.sqrt(dx * dx + dy * dy)
      ln((572 + dx / L * 42, 455 + dy / L * 68), (cx - dx / L * rx, cy - dy / L * ry), stroke: st(ink, 0.9pt))
    }
    // 叶节点（红）
    let leaf(cx, cy, rx, ry, lines, ax, ay) = {
      // 连线（从主题中心到叶中心，截断在椭圆边界附近）
      let dx = cx - ax; let dy = cy - ay; let L = calc.sqrt(dx * dx + dy * dy)
      ln((ax + dx / L * 45, ay + dy / L * 40), (cx - dx / L * rx, cy - dy / L * ry), stroke: st(ink, 0.9pt))
      node(cx, cy, rx, ry, lines, red, size: 6.4pt)
    }
    // 上左主题叶
    leaf(125, 225, 52, 42, ("dna", "replication", "polymerase", "strand", "recombination"), 320, 325)
    leaf(235, 200, 48, 48, ("energy", "时间", "method", "理论", "fluorescence"), 335, 310)
    leaf(105, 385, 38, 46, ("residues", "helix", "enzyme", "catalytic", "site"), 290, 360)
    leaf(178, 470, 40, 48, ("capsid", "icam", "crystallin", "heparin", "fn"), 300, 400)
    // 上主题叶
    leaf(370, 115, 22, 42, ("tcr", "类别", "hla", "nk", "mhc"), 475, 220)
    leaf(475, 105, 26, 48, ("hiv", "virus", "viral", "感染", "ccr"), 490, 215)
    leaf(595, 140, 32, 42, ("tumor", "前列腺", "抗体", "anti", "cancer"), 525, 230)
    // 右上主题叶
    leaf(690, 110, 28, 48, ("globin", "prp", "prion", "hd", "gata"), 730, 245)
    leaf(825, 120, 42, 45, ("pax", "fgf", "retinal", "rod", "photoreceptor"), 750, 255)
    leaf(970, 165, 48, 48, ("synaptic", "receptors", "glutamate", "gaba", "ca"), 785, 280)
    leaf(980, 305, 42, 45, ("视觉", "cortex", "任务", "听觉", "刺激"), 790, 300)
    leaf(900, 415, 38, 45, ("app", "ps", "notch", "amyloid", "alzheimer"), 770, 325)
    // 右下主题叶
    leaf(940, 565, 42, 42, ("genes", "genome", "序列", "genomes", "loci"), 800, 565)
    leaf(935, 690, 46, 46, ("apo", "注视", "plasminogen", "hta", "pu"), 790, 610)
    leaf(730, 790, 35, 48, ("男性", "女性", "男性", "女性", "sexual"), 745, 630)
    leaf(600, 800, 38, 46, ("气候", "global", "carbon", "fossil", "years"), 715, 625)
    // 左下主题叶
    leaf(190, 625, 48, 48, ("植物", "植物", "arabidopsis", "leaves", "hsp"), 340, 600)
    leaf(195, 760, 36, 46, ("iron", "fe", "氧气", "o", "血红素"), 330, 640)
    leaf(325, 845, 48, 42, ("host", "毒力", "寄生虫", "疟疾", "寄生虫"), 365, 650)
    leaf(445, 840, 48, 45, ("胆固醇", "ra", "rar", "sterol", "ldl"), 395, 645)
    leaf(560, 700, 42, 42, ("peroxisomal", "urea", "cho", "pex", "pts"), 435, 625)
  })
}
