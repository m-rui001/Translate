// ============================================================
// 图 19.3 —— Windows 风格“Test UI”对话框：Part A / Part B / Part C
// 三组控件（数字列表、颜色列表、复选框、城市列表、单选区）及其选中/滚动状态
// 原图：figures/fig_19_3.png（1433×825 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1433
#let H = 825
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let line-c = rgb("#7a9ac8")
#let bg = rgb("#f2f2f2")
#let sel-c = rgb("#b8cfe8")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 10pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 窗口外框与标题 ----------
  draw.rect(P(5, 5), P(1428, 820), fill: bg, stroke: (paint: rgb("#6a8ab8"), thickness: 2pt))
  draw.content(P(38, 36), anchor: "west", text(size: 9.7pt, weight: "bold")[测试界面])
  draw.line(P(30, 62), P(1400, 62), stroke: (paint: rgb("#a8c0e0"), thickness: 1.2pt))

  // ---------- 分组框 ----------
  let group(x0, y0, x1, y1, title) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: line-c, thickness: 1.2pt))
    let tw = 62
    draw.rect(P(x0 + 8, y0 - 12), P(x0 + 8 + tw, y0 + 12), fill: bg, stroke: none)
    draw.content(P(x0 + 14, y0), anchor: "west", text(size: 9.7pt, weight: "bold")[#title])
  }
  group(40, 92, 438, 775, [部分 A])
  group(455, 92, 978, 775, [部分 B])
  group(1002, 92, 1395, 775, [部分 C])

  // ---------- 滚动条 ----------
  let sb(x0, y0, x1, y1, thumb0, thumb1) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e6e8ec"), stroke: (paint: line-c, thickness: 1.2pt))
    // 顶部向上箭头按钮
    draw.rect(P(x0, y0), P(x1, y0 + 48), fill: rgb("#eceef2"), stroke: (paint: line-c, thickness: 1.2pt))
    draw.line(P((x0 + x1) / 2, y0 + 14), P(x0 + 8, y0 + 38), P(x1 - 8, y0 + 38),
      fill: ink, stroke: none, close: true)
    // 滑块
    draw.rect(P(x0, thumb0), P(x1, thumb1), fill: rgb("#c4daf2"), stroke: (paint: rgb("#6a8ab8"), thickness: 1.2pt))
    draw.rect(P(x0 + 6, thumb0 + 10), P(x1 - 6, thumb1 - 10), fill: rgb("#dcebfa"), stroke: none)
    let gy = (thumb0 + thumb1) / 2
    for dy in (-8, 0, 8) {
      draw.line(P(x0 + 10, gy + dy - 3), P(x1 - 10, gy + dy - 3), stroke: (paint: rgb("#6a8ab8"), thickness: 0.8pt))
    }
    // 底部向下箭头按钮
    draw.rect(P(x0, y1 - 48), P(x1, y1), fill: rgb("#eceef2"), stroke: (paint: line-c, thickness: 1.2pt))
    draw.line(P((x0 + x1) / 2, y1 - 14), P(x0 + 8, y1 - 38), P(x1 - 8, y1 - 38),
      fill: ink, stroke: none, close: true)
  }

  // ================= Part A =================
  draw.content(P(48, 150), anchor: "west", text(size: 9.7pt, weight: "bold")[V 1])
  draw.content(P(118, 150), anchor: "west", text(size: 9.7pt, weight: "bold")[V 2])
  draw.content(P(240, 150), anchor: "west", text(size: 9.7pt, weight: "bold")[颜色])
  draw.rect(P(44, 175), P(438, 740), fill: white, stroke: (paint: line-c, thickness: 1.2pt))
  // 选中的“5”行（高亮覆盖 V1/V2 两列）
  draw.rect(P(45, 415), P(185, 462), fill: sel-c, stroke: none)
  let yrow(i) = 205 + i * 47
  for i in range(11) {
    let yy = yrow(i)
    draw.content(P(48, yy), anchor: "west", text(size: 9.7pt)[#i])
    draw.content(P(118, yy), anchor: "west", text(size: 9.7pt)[#i])
  }
  sb(185, 175, 230, 740, 235, 345)
  // 颜色列表（Black 选中）
  draw.rect(P(231, 182), P(438, 228), fill: sel-c, stroke: none)
  for (i, cname) in ("黑色", "灰色", "橙色", "紫色", "红色", "黄色").enumerate() {
    draw.content(P(240, yrow(i)), anchor: "west", text(size: 9.7pt)[#cname])
  }

  // ================= Part B =================
  // 两个未选中的复选框
  let checkbox(x0, y0) = {
    draw.rect(P(x0, y0), P(x0 + 60, y0 + 60), fill: rgb("#e8eef6"),
      stroke: (paint: rgb("#6a8ab8"), thickness: 2pt))
    draw.rect(P(x0 + 8, y0 + 8), P(x0 + 52, y0 + 44), fill: rgb("#f6f9fd"),
      stroke: (paint: rgb("#b8cce4"), thickness: 0.9pt))
  }
  checkbox(492, 150)
  draw.content(P(568, 168), anchor: "west", text(size: 9.7pt, weight: "bold")[检查 1])
  checkbox(742, 150)
  draw.content(P(818, 168), anchor: "west", text(size: 9.7pt, weight: "bold")[检查 2])

  draw.content(P(468, 258), anchor: "west", text(size: 9.7pt, weight: "bold")[颜色])
  draw.rect(P(462, 276), P(975, 430), fill: white, stroke: (paint: line-c, thickness: 1.2pt))
  draw.rect(P(463, 278), P(974, 325), fill: sel-c, stroke: none)
  for (i, cname) in ("蓝色", "绿色", "白色").enumerate() {
    draw.content(P(470, 302 + i * 50), anchor: "west", text(size: 9.7pt)[#cname])
  }

  draw.content(P(468, 470), anchor: "west", text(size: 9.7pt, weight: "bold")[城市])
  draw.rect(P(462, 488), P(975, 740), fill: white, stroke: (paint: line-c, thickness: 1.2pt))
  draw.rect(P(463, 490), P(916, 537), fill: sel-c, stroke: none)
  for (i, cname) in ("阿姆斯特丹", "波士顿", "剑桥", "丹佛", "埃因霍温").enumerate() {
    draw.content(P(470, 514 + i * 49), anchor: "west", text(size: 9.7pt)[#cname])
  }
  sb(916, 488, 975, 740, 522, 628)

  // ================= Part C =================
  draw.content(P(1012, 150), anchor: "west", text(size: 9.7pt, weight: "bold")[V 1])
  draw.content(P(1092, 150), anchor: "west", text(size: 9.7pt, weight: "bold")[检查 1])
  draw.line(P(1175, 150), P(1238, 150), stroke: (paint: line-c, thickness: 1.2pt))
  draw.content(P(1258, 150), anchor: "west", text(size: 9.7pt, weight: "bold")[V 2])
  // 左侧 V1 数字列
  for i in range(11) {
    draw.content(P(1008, yrow(i)), anchor: "west", text(size: 9.7pt)[#i])
  }
  // Check 1 / Check 2 分组
  let cgroup(y0, y1, title, checks) = {
    draw.rect(P(1055, y0), P(1245, y1), fill: none, stroke: (paint: line-c, thickness: 1.2pt))
    draw.rect(P(1070, y0 - 12), P(1138, y0 + 12), fill: bg, stroke: none)
    draw.content(P(1078, y0), anchor: "west", text(size: 9.7pt, weight: "bold")[#title])
    for (j, (yy, state)) in checks.enumerate() {
      // 圆形单选按钮
      draw.circle(P(1128, yy), radius: 17 * u, fill: rgb("#eef2f8"),
        stroke: (paint: rgb("#6a8ab8"), thickness: 2pt))
      draw.circle(P(1128, yy), radius: 12 * u, fill: rgb("#d5e2f2"), stroke: none)
      if state == "on" {
        draw.circle(P(1128, yy), radius: 8 * u, fill: rgb("#1a1a1a"), stroke: none)
        draw.rect(P(1158, yy - 23), P(1228, yy + 23), fill: white, stroke: (paint: rgb("#888888"), thickness: 1pt))
        draw.content(P(1162, yy), anchor: "west", text(size: 9.7pt, weight: "bold")[否])
      } else {
        draw.content(P(1162, yy), anchor: "west", text(size: 9.7pt, weight: "bold")[是])
      }
    }
  }
  cgroup(188, 458, [检查 1], ((258, "off"), (388, "on")))
  cgroup(472, 740, [检查 2], ((568, "off"), (695, "on")))

  // 右侧 V2 数字列 + 滚动条
  for i in range(11) {
    draw.content(P(1250, yrow(i)), anchor: "west", text(size: 9.7pt)[#i])
  }
  sb(1338, 175, 1390, 740, 235, 345)

  // 窗口右下角调整大小手柄
  for k in range(4) {
    let o = k * 7
    draw.line(P(1385 + o, 808), P(1420, 773 + o), stroke: (paint: rgb("#8a9ab0"), thickness: 1pt))
  }
}, length: 1cm)
