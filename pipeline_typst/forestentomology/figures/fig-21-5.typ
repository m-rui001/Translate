// 图 21.5 林分、景观与生物群系尺度的森林健康指标与监测工具（示意图）
// 原图 1378×1148 px；三幅卫星影像为矢量色块示意近似
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1378
#let PH = 1148
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

// 不规则色块（用于卫星影像示意）
#let blob(cx, cy, rx, ry, fill, seed: 0) = {
  let pts = ()
  for k in range(24) {
    let a = 2 * calc.pi * k / 24
    let w = 1 + 0.22 * calc.sin(a * 3 + seed) + 0.12 * calc.cos(a * 5 + seed * 2)
    pts.push(P(cx + rx * w * calc.cos(a), cy + ry * w * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 细线箭头
#let arr(a, b, col, th: 2pt, scale: 0.8) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: (paint: col, thickness: th),
  mark: (end: "stealth", fill: col, scale: scale))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 顶部横线
  draw.line(P(6, 6), P(1372, 6), stroke: 2.4pt + rgb("#222222"))
  draw.line(P(6, 1108), P(1372, 1108), stroke: 2.4pt + rgb("#222222"))

  // ---------- 顶部三列表头文字 ----------
  draw.content(P(60, 22), anchor: "west", text(size: 13pt)[森林健康指标])

  // 第一列（林分尺度）
  let lx1 = 60
  for (dy, txt, sz) in (
    (78, "·干扰：", 10pt), (116, "类型、严重度、频率", 9pt),
    (164, "-抵抗力：", 10pt), (202, "相对α多样性", 9pt),
    (250, "韧性：", 10pt), (288, "更新成功、", 9pt), (326, "演替轨迹", 9pt),
  ) {
    draw.content(P(lx1, dy), anchor: "west", text(size: sz)[#txt])
  }

  // 第二列（景观尺度）
  let lx2 = 470
  for (dy, txt, sz) in (
    (78, "干扰：", 10pt), (116, "类型、严重度、频率、", 9pt), (154, "规模、重现间隔", 9pt),
    (202, "+抵抗力：", 10pt), (240, "相对β多样性", 9pt),
    (288, "-韧性：", 10pt), (326, "演替系列多样性与连通性", 8pt), (364, "异质性", 9pt),
  ) {
    draw.content(P(lx2, dy), anchor: "west", text(size: sz)[#txt])
  }

  // 第三列（生物群系尺度）
  let lx3 = 850
  for (dy, txt, sz) in (
    (78, "·干扰：", 10pt), (116, "类型、严重度、频率、", 9pt), (154, "规模、重现间隔", 9pt),
    (202, "+抵抗力：", 10pt), (240, "γ多样性", 9pt),
    (288, "+韧性：", 10pt), (326, "景观持久性", 9pt),
  ) {
    draw.content(P(lx3, dy), anchor: "west", text(size: sz)[#txt])
  }

  // ---------- 三幅影像面板 ----------
  // 1) 林分：深绿林冠 + 棕黄边缘
  draw.rect(P(28, 468), P(450, 922), fill: rgb("#B08A55"), stroke: 1.2pt + rgb("#555555"))
  // 深绿林带（中央大块）
  blob(240, 700, 170, 130, rgb("#23412C"), seed: 1)
  blob(180, 600, 120, 80, rgb("#1B3324"), seed: 2)
  blob(300, 800, 130, 80, rgb("#1B3324"), seed: 3)
  // 边缘棕黄块与浅色路
  blob(80, 540, 55, 55, rgb("#A98656"), seed: 4)
  blob(390, 570, 55, 45, rgb("#9E7B4C"), seed: 5)
  blob(380, 860, 70, 45, rgb("#8A6A42"), seed: 6)
  blob(110, 850, 70, 55, rgb("#B89A66"), seed: 7)
  draw.line(P(130, 800), P(260, 720), P(390, 640), stroke: 5pt + rgb("#7C6A4E"))

  // 2) 景观：深浅绿色拼接 + 零散浅棕斑块
  draw.rect(P(468, 468), P(900, 922), fill: rgb("#2C4A2E"), stroke: 1.2pt + rgb("#555555"))
  blob(560, 560, 70, 45, rgb("#1F3A24"), seed: 8)
  blob(760, 560, 95, 55, rgb("#1E3722"), seed: 9)
  blob(640, 730, 120, 70, rgb("#1C3520"), seed: 10)
  blob(820, 760, 85, 60, rgb("#24422A"), seed: 11)
  blob(540, 850, 80, 45, rgb("#2F5232"), seed: 12)
  // 浅棕/黄斑块
  blob(650, 540, 38, 26, rgb("#B59A5E"), seed: 13)
  blob(780, 610, 40, 24, rgb("#A98B54"), seed: 14)
  blob(700, 820, 34, 22, rgb("#B59A5E"), seed: 15)
  blob(830, 700, 26, 18, rgb("#C0A76A"), seed: 16)

  // 3) 生物群系：左侧蓝色海洋 + 绿色陆地 + 白色山脉雪线
  draw.rect(P(918, 468), P(1350, 922), fill: rgb("#2C4A2E"), stroke: 1.2pt + rgb("#555555"))
  // 海洋（左下）
  draw.line(P(918, 620), P(1000, 640), P(1010, 760), P(960, 890), P(918, 922), close: true,
    fill: rgb("#6B86C1"), stroke: none)
  // 陆地深浅变化
  blob(1180, 560, 150, 60, rgb("#3C5B34"), seed: 17)
  blob(1120, 760, 130, 80, rgb("#28462A"), seed: 18)
  blob(1260, 840, 80, 55, rgb("#355530"), seed: 19)
  // 白色山脉（斜向雪线）
  let ridge = ()
  for k in range(40) {
    let t = k / 39
    let x = 1010 + 260 * t
    let y = 690 + 150 * t + 45 * calc.sin(t * 12) + 20 * calc.sin(t * 27)
    ridge.push((x, y))
  }
  for i in range(ridge.len() - 1) {
    let a = ridge.at(i)
    let b = ridge.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 7pt + rgb("#E8E8E8"))
  }
  // 高海拔深色山体阴影
  draw.line(P(1080, 720), P(1280, 880), stroke: 12pt + rgb("#1E3320"))

  // 面板标签（白底小框）
  for (x, y, w, h, lab, sz) in (
    (30, 488, 76, 42, "林分", 13pt),
    (492, 488, 96, 42, "景观", 13pt),
    (934, 492, 100, 30, "生物群系", 9pt),
  ) {
    draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: 0.8pt + rgb("#888888"))
    draw.content(P(x + w / 2, y + h / 2), anchor: "center", text(size: sz)[#lab])
  }

  // ---------- 黄色大箭头（横贯下方） ----------
  let yy = 945
  draw.rect(P(10, yy - 22), P(1300, yy + 22), fill: rgb("#F2D27C"), stroke: 1.4pt + rgb("#555555"))
  draw.line(P(1300, yy - 38), P(1362, yy), P(1300, yy + 38), close: true,
    fill: rgb("#F2D27C"), stroke: 1.4pt + rgb("#555555"))
  // 遮住箭尾与箭杆接缝
  draw.line(P(10, yy), P(1302, yy), stroke: 0pt)

  // ---------- 底部监测工具文字 ----------
  draw.content(P(80, 976), anchor: "west", text(size: 14pt)[森林健康监测工具])
  // 第一列
  draw.content(P(90, 1026), anchor: "west", text(size: 10pt)[森林清查样地])
  draw.content(P(90, 1068), anchor: "west", text(size: 10pt)[高分辨率遥感])
  // 第二列
  draw.content(P(520, 1026), anchor: "west", text(size: 10pt)[森林清查样地])
  draw.content(P(520, 1068), anchor: "west", text(size: 10pt)[网络与遥感])
  // 第三列
  draw.content(P(940, 1026), anchor: "west", text(size: 10pt)[·遥感])
})
