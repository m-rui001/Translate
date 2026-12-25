// 图 2.45 —— 完整 ARG 与嵌入的边际树：每个区间对应一棵边际树
// 原图 3911×1652，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3911
#let H = 1652
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e04a3a")
  let o = rgb("#222222")
  let gr = rgb("#2fa548")
  let h = 8.8pt
  txt(20, 100, "A. FULL ARG", size: h, anchor: "west")
  txt(1080, 100, "B—E. EMBEDDED TREES", size: h, anchor: "west")
  // 各区间标题
  let titles = ("0—0.3", "0.3—0.4", "0.4—0.8", "0.8—1")
  for (i, t) in titles.enumerate() {
    txt(1130 + i * 700, 190, t, size: 12.7pt, fill: rd)
  }
  // 底部时间轴
  ln((1120, 1500), (3780, 1500), stroke: st(rd, 4pt))
  for (x, lab) in ((1140, "0"), (1740, "0.3"), (2060, "0.4"), (2660, "0.8"), (3720, "1.0")) {
    ln((x, 1490), (x, 1510), stroke: st(rd, 4pt))
    txt(x, 1550, lab, size: 7.3pt, fill: rd)
  }
  for (x, y) in ((1740, 1500), (2060, 1500), (2660, 1500)) {
    arr((x, 1460), (x, 1420), col: rd, t: 3pt, scale: 0.6)
  }
  // 四棵边际树（简化拓扑：1,2 合并后与 3 合并，再与 4,5 合并）
  for i in range(4) {
    let ox = 1130 + i * 700
    // 叶 1..5
    for j in range(5) { txt(ox + 30 + j * 100, 1400, str(j + 1), size: 9.8pt) }
    // 每棵树使用不同红色高亮分支
    let redseg = (i == 0, i == 1, i == 2, i == 3)
    // 节点位置
    let c = if i == 0 { rd } else { o }
    // 顶层树：
    ln((ox + 80, 1370), (ox + 80, 1150), stroke: st(c, 4pt))
    ln((ox + 180, 1370), (ox + 180, 1150), stroke: st(c, 4pt))
    ln((ox + 80, 1150), (ox + 180, 1150), stroke: st(c, 4pt))
    ln((ox + 130, 1150), (ox + 130, 950), stroke: st(c, 4pt))
    ln((ox + 130, 950), (ox + 230, 950), stroke: st(c, 4pt))
    ln((ox + 230, 950), (ox + 230, 1150), stroke: st(c, 4pt))
    ln((ox + 380, 1370), (ox + 380, 1150), stroke: st(c, 4pt))
    ln((ox + 480, 1370), (ox + 480, 1150), stroke: st(c, 4pt))
    ln((ox + 380, 1150), (ox + 480, 1150), stroke: st(c, 4pt))
    ln((ox + 430, 1150), (ox + 430, 950), stroke: st(c, 4pt))
    ln((ox + 130, 950), (ox + 520, 950), stroke: st(c, 4pt))
    ln((ox + 520, 1370), (ox + 520, 950), stroke: st(c, 4pt))
    ln((ox + 230, 1150), (ox + 430, 950), stroke: st(c, 4pt))
    ln((ox + 130, 950), (ox + 130, 450), stroke: st(c, 4pt))
    ln((ox + 130, 450), (ox + 520, 450), stroke: st(c, 4pt)); ln((ox + 520, 450), (ox + 520, 950), stroke: st(c, 4pt))
    // 红色高亮对应分支
    if i == 0 {
      ln((ox + 80, 1370), (ox + 80, 1150), stroke: st(rd, 4pt)); ln((ox + 130, 1150), (ox + 180, 1150), stroke: st(rd, 4pt))
    } else if i == 1 {
      ln((ox + 180, 1370), (ox + 180, 1150), stroke: st(rd, 4pt)); ln((ox + 130, 1150), (ox + 180, 1150), stroke: st(rd, 4pt)); ln((ox + 230, 950), (ox + 230, 1150), stroke: st(rd, 4pt)); ln((ox + 130, 950), (ox + 230, 950), stroke: st(rd, 4pt))
    } else if i == 2 {
      ln((ox + 380, 1370), (ox + 380, 1150), stroke: st(rd, 4pt)); ln((ox + 430, 1150), (ox + 430, 950), stroke: st(rd, 4pt)); ln((ox + 130, 450), (ox + 130, 950), stroke: st(rd, 4pt))
    } else {
      ln((ox + 520, 450), (ox + 520, 950), stroke: st(rd, 4pt)); ln((ox + 130, 450), (ox + 520, 450), stroke: st(rd, 4pt)); ln((ox + 520, 1370), (ox + 520, 950), stroke: st(rd, 4pt))
    }
  }
  // 左侧完整 ARG
  ln((120, 200), (120, 1220), stroke: st(o, 4pt))
  ln((120, 200), (400, 200), stroke: st(o, 4pt)); ln((400, 200), (400, 420), stroke: st(o, 4pt))
  ln((400, 420), (400, 620), stroke: st(o, 4pt)); ln((400, 620), (640, 620), stroke: st(o, 4pt))
  ln((400, 420), (760, 420), stroke: st(o, 4pt)); ln((760, 420), (760, 620), stroke: st(o, 4pt))
  ln((640, 620), (640, 900), stroke: st(o, 4pt)); ln((760, 620), (760, 900), stroke: st(o, 4pt))
  ln((760, 900), (560, 900), stroke: st(o, 4pt))
  ln((640, 620), (400, 620), stroke: st(o, 4pt))
  ln((400, 620), (400, 900), stroke: st(o, 4pt))
  ln((120, 200), (120, 1220), stroke: st(o, 4pt))
  ln((120, 900), (400, 900), stroke: st(o, 4pt)); ln((400, 900), (400, 1220), stroke: st(o, 4pt))
  ln((640, 900), (640, 1220), stroke: st(o, 4pt))
  ln((760, 900), (760, 1220), stroke: st(o, 4pt))
  // 叶
  for (x, lab) in ((120, "1"), (200, "2"), (400, "3"), (560, "4"), (760, "5")) {
    txt(x, 1300, lab, size: 9.8pt)
  }
  // 时间标签
  txt(230, 380, "0.1", size: 6.8pt); txt(200, 840, "0.3", size: 6.8pt); txt(420, 870, "0.8", size: 6.8pt); txt(900, 850, "0.4", size: 6.8pt)
  // 小方框
  rect(200, 330, 310, 410, stroke: st(o, 3pt)); rect(240, 760, 340, 850, stroke: st(o, 3pt)); rect(440, 800, 540, 890, stroke: st(o, 3pt)); rect(860, 800, 960, 890, stroke: st(o, 3pt))
  // 括号/弧标
  for (x, y) in ((380, 620), (480, 560), (640, 650), (760, 650), (900, 620)) {
    curve(((x - 20, y), (x, y - 30), (x + 20, y)), stroke: st(o, 3pt))
  }
})
