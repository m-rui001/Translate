// 图 19.8 茶翅蝽（BMSB）外来入侵监测宣传海报（矢量示意，虫体与徽标为近似）
// 原图 1378×1894 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1378
#let PH = 1894
#let W = 13.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 简化盾蝽虫体（背面观，示意）
#let bug(cx, cy, s) = {
  let body = rgb("#8B6347")
  let dark = rgb("#5A3A28")
  // 六足
  let legs = (
    ((-150, -50), (-235, -70), (-275, -45)),
    ((150, -50), (235, -70), (275, -45)),
    ((-175, 0), (-255, 5), (-290, 30)),
    ((175, 0), (255, 5), (290, 30)),
    ((-160, 55), (-225, 110), (-250, 175)),
    ((160, 55), (225, 110), (250, 175)),
  )
  for (l) in legs {
    let pts = l.map(p => P(cx + p.at(0) * s, cy + p.at(1) * s))
    draw.line(..pts, stroke: 3.2pt + rgb("#6B4630"))
  }
  // 触角（两根分节，向外上方伸出）
  for (sx, ex, ey) in ((-40, -155, -230), (40, 155, -230)) {
    draw.line(P(cx + sx * s, cy - 150 * s), P(cx + (sx + ex) / 2 * s, cy - 195 * s),
      P(cx + ex * s, cy + ey * s), stroke: 3pt + rgb("#6B4630"))
    draw.circle(P(cx + ex * s, cy + ey * s), radius: 5 * s * u, fill: rgb("#4A2E1E"), stroke: none)
  }
  // 头部（小三角形）
  let head = ((-70, -125), (-45, -175), (45, -175), (70, -125), (0, -100))
  draw.line(..head.map(p => P(cx + p.at(0) * s, cy + p.at(1) * s)), close: true,
    fill: rgb("#7A5238"), stroke: 1.2pt + dark)
  // 前胸背板（宽梯形）
  let pron = ((-135, -100), (-110, -140), (110, -140), (135, -100), (160, 10), (0, 30), (-160, 10))
  draw.line(..pron.map(p => P(cx + p.at(0) * s, cy + p.at(1) * s)), close: true,
    fill: rgb("#7E5A3F"), stroke: 1.2pt + dark)
  // 小盾片（中三角）
  let scut = ((-85, -80), (85, -80), (0, 105))
  draw.line(..scut.map(p => P(cx + p.at(0) * s, cy + p.at(1) * s)), close: true,
    fill: rgb("#6A4630"), stroke: 1.2pt + dark)
  // 腹部/革翅（圆形盾状）
  let abd = ()
  for k in range(40) {
    let t = 360deg * k / 40
    let rx = 170
    let ry = 165
    let x = rx * calc.cos(t)
    let y = 155 * calc.sin(t) + 55
    abd.push(P(cx + x * s, cy + y * s))
  }
  draw.line(..abd, close: true, fill: rgb("#9A6E4E"), stroke: 1.6pt + dark)
  // 腹部边缘黑白相间斑纹
  for k in range(9) {
    let t = (150 + k * 15) * 1deg
    let x = 170 * calc.cos(t)
    let y = 155 * calc.sin(t) + 55
    draw.circle(P(cx + x * s, cy + y * s), radius: 9 * s * u, fill: rgb("#E6D9C8"), stroke: 0.8pt + dark)
  }
  // 翅面斑纹（浅色点）
  for (x, y) in ((-90, -40), (-40, -55), (40, -55), (90, -40), (-100, 30), (100, 30),
    (-60, 95), (60, 95), (0, 130)) {
    draw.circle(P(cx + x * s, cy + y * s), radius: 10 * s * u, fill: rgb("#C8A988"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 顶部黄色装饰条
  draw.line(P(6, 10), P(1350, 10), P(1328, 62), P(0, 62), close: true,
    fill: rgb("#E5B32A"), stroke: none)

  // 两个灰色提示条
  draw.rect(P(185, 128), P(1185, 200), fill: rgb("#E8E8E8"), stroke: none)
  draw.content(P(685, 164), anchor: "center", text(size: 25pt)[若您发现下列之一])
  draw.rect(P(350, 222), P(1045, 298), fill: rgb("#D2D2D2"), stroke: none)
  draw.content(P(697, 260), anchor: "center", text(size: 25pt)[出现在您的花园：])

  // 虫体（居中偏左）
  bug(640, 660, 1.0)

  // 右侧比例尺（0–2 cm）
  let sx = 895
  draw.content(P(sx - 20, 330), anchor: "east", text(size: 17pt)[2])
  draw.rect(P(sx, 318), P(sx + 62, 330), fill: rgb("#8C8C8C"), stroke: none)
  for (yy, lab) in ((460, none), (540, "1"), (620, none), (700, none), (780, none), (868, "0")) {
    draw.line(P(sx, yy), P(sx + 32, yy), stroke: 2.4pt + rgb("#8C8C8C"))
    if lab != none {
      draw.content(P(sx - 20, yy), anchor: "east", text(size: 17pt)[#lab])
      draw.rect(P(sx, yy - 6), P(sx + 62, yy + 6), fill: rgb("#8C8C8C"), stroke: none)
    }
  }
  draw.content(P(sx + 86, 560), anchor: "center", text(size: 14pt)[#rotate(-90deg, reflow: true)[CM]])

  // 中部黄色大色块
  draw.rect(P(6, 966), P(1322, 1466), fill: rgb("#E3B42E"), stroke: none)
  // 内嵌浅黄底条
  draw.rect(P(405, 1030), P(870, 1115), fill: rgb("#E8C04A"), stroke: none)
  draw.content(P(637, 1072), anchor: "center", text(size: 25pt)[抓住它。])
  draw.content(P(637, 1232), anchor: "center", text(size: 25pt)[致电我们。])
  draw.rect(P(250, 1360), P(1085, 1440), fill: rgb("#E8C04A"), stroke: none)
  draw.content(P(667, 1400), anchor: "center", text(size: 17pt)[外来病虫害热线 0800 809 966])

  // 下方说明文字
  draw.content(P(1378 / 2, 1512), anchor: "center", text(size: 20pt)[茶翅蝽会毁坏花园并侵入住宅。])
  draw.content(P(1378 / 2, 1572), anchor: "center", text(size: 20pt)[它们还严重威胁我国主要产业与生态环境。])
  draw.content(P(1378 / 2, 1632), anchor: "center", text(size: 19pt)[若发现：抓住它，致电我们。])

  // ---- 底部机构徽标（简化示意） ----
  // 猕猴桃绿色徽标
  draw.rect(P(46, 1748), P(160, 1868), fill: rgb("#2E8B4A"), stroke: none)
  draw.circle(P(103, 1795), radius: 30 * u, fill: rgb("#A8D08D"), stroke: none)
  draw.content(P(103, 1848), anchor: "center", text(fill: white, size: 10pt)[猕猴桃])
  // KVH 文字徽标
  draw.content(P(262, 1782), anchor: "center", text(fill: rgb("#1E6B3A"), size: 24pt, weight: "bold")[KVH])
  draw.rect(P(224, 1806), P(390, 1826), fill: rgb("#1E6B3A"), stroke: none)
  draw.content(P(307, 1816), anchor: "center", text(fill: white, size: 9pt)[米乌尤努伊])
  // 绿色叶片（示意）
  draw.line(P(240, 1840), P(300, 1860), P(250, 1872), close: true, fill: rgb("#1E6B3A"), stroke: none)
  // 园艺新西兰（绿色圆点簇）
  for (x, y) in ((530, 1760), (548, 1790), (566, 1820), (584, 1850),
    (602, 1800), (620, 1830), (638, 1860), (656, 1834), (674, 1866)) {
    draw.circle(P(x, y), radius: 6 * u, fill: rgb("#2E8B4A"), stroke: none)
  }
  draw.rect(P(600, 1824), P(790, 1872), fill: rgb("#E6F2E6"), stroke: none)
  draw.content(P(695, 1836), anchor: "center", text(size: 11pt)[园艺])
  draw.content(P(695, 1862), anchor: "center", text(size: 11pt)[新西兰])
  // 初级产业部
  draw.content(P(1028, 1782), anchor: "center", text(size: 17pt)[初级产业部])
  draw.content(P(1028, 1814), anchor: "center", text(size: 10pt)[马纳托·阿胡·马图阿])
  draw.line(P(835, 1852), P(1215, 1852), stroke: 3pt + rgb("#2E8B4A"))
  // 国徽（简化盾形）
  draw.line(P(1230, 1760), P(1320, 1760), P(1300, 1840), P(1260, 1840), close: true,
    fill: rgb("#333333"), stroke: none)
  draw.content(P(1273, 1795), anchor: "center", text(fill: white, size: 16pt)[&])
  // 新西兰政府灰条
  draw.rect(P(930, 1854), P(1290, 1888), fill: rgb("#D0D0D0"), stroke: none)
  draw.content(P(1110, 1871), anchor: "center", text(size: 15pt)[新西兰政府])
})
