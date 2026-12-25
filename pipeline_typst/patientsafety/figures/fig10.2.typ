// =====================================================================
// 图 10.2 —— 作为一组互动与转换的患者旅程
// 原图：fig10.2.png（1837×829 px）
// 顶部 Patients Journey 大箭头；沿途 7 个照护场所（Home / Hospital /
// Nursing Home / Home / Clinic / Pharmacy / Home），每个场所下方为
// 患者与多系统要素辐射箭头；右下为系统要素互动放大图与说明。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let PW = 1837
#let PH = 829
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 5.2pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-line = rgb("#3a3a3a")
#let c-grey = rgb("#efefef")

// 线稿房子
#let house(cx) = {
  draw.line(P(cx - 58, 172), P(cx, 130), P(cx + 58, 172), stroke: (paint: c-line, thickness: 1.4pt))
  draw.line(P(cx - 48, 172), P(cx - 48, 243), P(cx + 48, 243), P(cx + 48, 172), stroke: (paint: c-line, thickness: 1.4pt))
  draw.content(P(cx, 178), text(size: 4.8pt)[Home], anchor: "center")
  // 心形（两圆 + 下尖）
  draw.circle(P(cx - 7, 208), radius: 8 * u, stroke: (paint: c-line, thickness: 1.1pt))
  draw.circle(P(cx + 7, 208), radius: 8 * u, stroke: (paint: c-line, thickness: 1.1pt))
  draw.line(P(cx - 14, 211), P(cx, 228), P(cx + 14, 211), stroke: (paint: c-line, thickness: 1.1pt))
  // 底部横线
  draw.line(P(cx - 58, 243), P(cx + 58, 243), stroke: (paint: c-line, thickness: 1.4pt))
}

// 医院
#let hospital(cx) = {
  // 主体
  draw.rect(P(cx - 72, 155), P(cx + 72, 243), fill: white, stroke: (paint: c-line, thickness: 1.4pt))
  // 顶部 H 标志
  draw.rect(P(cx - 16, 128), P(cx + 16, 155), fill: white, stroke: (paint: c-line, thickness: 1.4pt))
  draw.line(P(cx - 8, 134), P(cx - 8, 148), stroke: (paint: c-line, thickness: 2.2pt))
  draw.line(P(cx + 8, 134), P(cx + 8, 148), stroke: (paint: c-line, thickness: 2.2pt))
  draw.line(P(cx - 8, 141), P(cx + 8, 141), stroke: (paint: c-line, thickness: 2.2pt))
  // 侧翼窗格
  for i in range(0, 4) {
    let yy = 164 + i * 15
    draw.rect(P(cx - 64, yy), P(cx - 26, yy + 9), fill: white, stroke: (paint: c-line, thickness: 1.1pt))
    draw.rect(P(cx + 26, yy), P(cx + 64, yy + 9), fill: white, stroke: (paint: c-line, thickness: 1.1pt))
  }
  // 中央入口与标牌
  draw.line(P(cx - 24, 155), P(cx - 24, 243), stroke: (paint: c-line, thickness: 1.1pt))
  draw.line(P(cx + 24, 155), P(cx + 24, 243), stroke: (paint: c-line, thickness: 1.1pt))
  draw.content(P(cx, 190), text(size: 4.5pt)[Hospital], anchor: "center")
  draw.rect(P(cx - 12, 212), P(cx + 12, 243), fill: white, stroke: (paint: c-line, thickness: 1.1pt))
}

// 护理院（低矮长条建筑）
#let nursing(cx) = {
  draw.rect(P(cx - 112, 198), P(cx + 112, 243), fill: white, stroke: (paint: c-line, thickness: 1.4pt))
  draw.line(P(cx - 112, 198), P(cx - 100, 180), P(cx + 100, 180), P(cx + 112, 198),
    stroke: (paint: c-line, thickness: 1.2pt))
  // 窗与门
  for i in range(0, 4) {
    draw.rect(P(cx - 102 + i * 12, 208), P(cx - 92 + i * 12, 224), fill: white, stroke: (paint: c-line, thickness: 0.9pt))
    draw.rect(P(cx + 42 + i * 14, 208), P(cx + 52 + i * 14, 224), fill: white, stroke: (paint: c-line, thickness: 0.9pt))
  }
  draw.rect(P(cx - 22, 200), P(cx + 22, 243), fill: white, stroke: (paint: c-line, thickness: 1pt))
  draw.content(P(cx, 193), text(size: 3.4pt)[Nursing Home], anchor: "center")
}

// 诊所
#let clinic(cx) = {
  // 十字标志
  draw.line(P(cx - 14, 136), P(cx + 14, 136), stroke: (paint: c-line, thickness: 3pt))
  draw.line(P(cx, 122), P(cx, 150), stroke: (paint: c-line, thickness: 3pt))
  draw.rect(P(cx - 68, 158), P(cx + 68, 243), fill: white, stroke: (paint: c-line, thickness: 1.4pt))
  for i in range(0, 3) {
    draw.rect(P(cx - 62, 168 + i * 20), P(cx - 28, 180 + i * 20), fill: white, stroke: (paint: c-line, thickness: 1pt))
    draw.rect(P(cx + 28, 168 + i * 20), P(cx + 62, 180 + i * 20), fill: white, stroke: (paint: c-line, thickness: 1pt))
  }
  draw.content(P(cx, 192), text(size: 4.5pt)[Clinic], anchor: "center")
  draw.rect(P(cx - 14, 212), P(cx + 14, 243), fill: white, stroke: (paint: c-line, thickness: 1pt))
}

// 药房（带遮阳篷）
#let pharmacy(cx) = {
  draw.rect(P(cx - 66, 155), P(cx + 66, 243), fill: white, stroke: (paint: c-line, thickness: 1.4pt))
  // 波浪遮阳篷
  for i in range(0, 8) {
    let x1 = cx - 66 + i * 16.5
    draw.line(P(x1, 158), P(x1, 182), stroke: (paint: c-line, thickness: 1pt))
    draw.arc(P(x1 + 16.5, 182), start: 180deg, stop: 360deg, radius: 8.25 * u, stroke: (paint: c-line, thickness: 1pt))
  }
  draw.line(P(cx - 66, 158), P(cx + 66, 158), stroke: (paint: c-line, thickness: 1.4pt))
  draw.content(P(cx, 202), text(size: 4.5pt)[Pharmacy], anchor: "center")
  draw.rect(P(cx - 12, 214), P(cx + 12, 243), fill: white, stroke: (paint: c-line, thickness: 1pt))
}

// 建筑之间向右的黑色粗箭头
#let garrow(x1, x2) = {
  draw.line(P(x1, 205), P(x2 - 12, 205), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(x2, 205), P(x2 - 14, 197), P(x2 - 14, 213), fill: black, stroke: none, close: true)
}

// 简化人物（双臂上举）
#let person(cx, by, h) = {
  let hr = h * 0.15
  draw.circle(P(cx, by - h + hr), radius: hr * u, fill: black, stroke: none)
  draw.line(
    P(cx - h * 0.13, by - h * 0.80), P(cx + h * 0.13, by - h * 0.80),
    P(cx + h * 0.10, by - h * 0.36), P(cx + h * 0.16, by), P(cx - h * 0.16, by),
    P(cx - h * 0.10, by - h * 0.36), close: true, fill: black, stroke: none,
  )
  // 上举双臂
  draw.line(P(cx - h * 0.11, by - h * 0.76), P(cx - h * 0.30, by - h * 0.96),
    stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(cx + h * 0.11, by - h * 0.76), P(cx + h * 0.30, by - h * 0.96),
    stroke: (paint: black, thickness: 2.2pt))
}

// 空心辐射箭头（从内向外）
#let oarrow(cx, cy, dx, dy, len: 34, w: 5) = {
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  let sx = cx + ux * 36
  let sy = cy + uy * 36
  let ex = sx + ux * len
  let ey = sy + uy * len
  let bx = ex - ux * 12
  let by = ey - uy * 12
  let pts = (
    P(sx + nx * w, sy + ny * w), P(bx + nx * w, by + ny * w),
    P(bx + nx * w * 2.2, by + ny * w * 2.2), P(ex, ey), P(bx - nx * w * 2.2, by - ny * w * 2.2),
    P(bx - nx * w, by - ny * w), P(sx - nx * w, sy - ny * w),
  )
  draw.line(..pts, close: true, fill: white, stroke: (paint: c-line, thickness: 1pt))
}

// 带双头箭头的互动（连续要素放大图）
#let darrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: c-line, thickness: 1.1pt))
  draw.line(P(x1, y1), P(x1 + 10, y1 - 4), P(x1 + 10, y1 + 4), fill: c-line, stroke: none, close: true)
  draw.line(P(x2, y2), P(x2 - 10, y2 - 4), P(x2 - 10, y2 + 4), fill: c-line, stroke: none, close: true)
}

// 场所位置与径向箭头
#let site(cx, drawfn) = {
  drawfn(cx)
  person(cx, 402, 48)
  // 8 个方向箭头
  let dirs = ((0, -1), (0, 1), (-1, 0), (1, 0), (-1, -1), (1, -1), (-1, 1), (1, 1))
  for (dx, dy) in dirs {
    oarrow(cx, 352, dx, dy, len: 26, w: 4)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 顶部大箭头横幅 ----------
  draw.line(P(8, 14), P(1808, 14), P(1808, 6), P(1830, 33), P(1808, 60), P(1808, 52), P(8, 52),
    close: true, fill: white, stroke: (paint: c-line, thickness: 1.2pt))
  draw.content(P(918, 33), text(size: 7.8pt, weight: "bold")[Patient Journey], anchor: "center")

  // ---------- 7 个照护场所与连接箭头 ----------
  site(122, house)
  garrow(190, 262)
  site(345, hospital)
  garrow(430, 548)
  site(672, nursing)
  garrow(795, 905)
  site(972, house)
  garrow(1042, 1152)
  site(1248, clinic)
  garrow(1330, 1445)
  site(1548, pharmacy)
  garrow(1625, 1680)
  site(1737, house)

  // ---------- 说明文字 ----------
  for (i, ln) in ("At each state of the patient", "journey, the patient interacts with", "multiple system elements.").enumerate() {
    draw.content(P(592, 566 + i * 20), text(size: 5.2pt)[#ln], anchor: "center")
  }

  // ---------- 放大图边框 ----------
  draw.rect(P(768, 424), P(1142, 816), fill: white, stroke: (paint: c-line, thickness: 1.3pt))

  // 中心患者与辐射箭头
  person(955, 632, 62)
  let labbox(x1, y1, x2, y2, lines) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: c-grey, stroke: none)
    let cy = (y1 + y2) / 2
    let y0 = cy - (lines.len() - 1) * 6.5
    for (i, ln) in lines.enumerate() {
      draw.content(P((x1 + x2) / 2, y0 + i * 13), text(size: 3.9pt)[#ln], anchor: "center")
    }
  }
  darrow(955, 555, 955, 490)
  darrow(925, 570, 885, 540)
  darrow(988, 570, 1028, 548)
  darrow(910, 640, 882, 660)
  darrow(955, 650, 955, 745)
  darrow(1000, 642, 1032, 660)
  labbox(893, 432, 1014, 480, ("Task", "interactions"))
  labbox(790, 490, 872, 590, ("Interactions with", "other people and", "team within", "organization"))
  labbox(1040, 498, 1134, 602, ("Setting", "interactions", "(physical", "environment)"))
  labbox(790, 646, 872, 746, ("Interactions with", "other", "organizations", "and other people"))
  labbox(916, 760, 1012, 810, ("Organization", "interactions"))
  labbox(1040, 652, 1134, 746, ("Interactions with", "tools and", "technologies"))
})
