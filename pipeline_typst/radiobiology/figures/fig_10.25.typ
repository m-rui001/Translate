// =====================================================================
// 图 10.25 —— 空间环境微生物实体（microbial entity）面临的胁迫：
// 微重力、热极端、辐射、真空 → 通过应激/膜/代谢/遗传改变 → 生存。
// 原图：fig_10.25.png（934×665 px）
// 纯 CeTZ：淡蓝大弧形箭头 Survival、四个紫色椭圆与闪电、左下微生物球体、
// 右侧四组机能文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 665
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#8a3d8c")
#let lblue = rgb("#9ad4ec")

// 闪电（折线三角）
#let bolt(x, y, color: rgb("#8a3d8c")) = {
  let pts = ((x, y), (x + 22, y), (x + 12, y + 34), (x + 26, y + 34), (x, y + 78), (x + 8, y + 44), (x - 4, y + 44))
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: (paint: color, thickness: 3pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 大弧箭头（淡蓝） =================
  // 弧带：从左下 (270, 520) 弯到顶部 (560, 20)，宽约 300
  // 用左右边界点列扫描填充
  let inner = ((280, 590), (360, 610), (450, 605), (540, 560), (600, 480), (630, 380), (650, 280), (665, 180), (680, 120))
  let outer = ((70, 560), (150, 660), (500, 660), (620, 620), (705, 540), (760, 420), (770, 320), (810, 220), (830, 90))
  // 扫描竖线填充
  let n = 0
  // 用竖直扫描 x 70..830，求边界（近似多项式）
  for i in range(0, 140) {
    let t = i / 139
    let x = 100 + t * 680
    // 下边界：从 (280,590) 到 (600,610) 到 (680,120) 的弧
    let yin = if t < 0.25 {
      590 + 20 * calc.sin(t * 4 * calc.pi)
    } else if t < 0.62 {
      605 - 480 * calc.pow((t - 0.25) / 0.37, 2.2)
    } else {
      125 - 40 * (t - 0.62) / 0.38
    }
    let yout = if t < 0.3 {
      600 + 60 * calc.sin(t * 2 * calc.pi)
    } else if t < 0.72 {
      600 - 500 * calc.pow((t - 0.3) / 0.42, 1.8)
    } else {
      100 - 50 * (t - 0.72) / 0.28
    }
    if yout > yin {
      draw.line(P(x, yin), P(x, yout), stroke: (paint: lblue, thickness: 3pt))
    }
  }
  // 箭头头部（顶部蓝三角）
  let tip = ((600, 10), (815, 85), (690, 120))
  // 填充三角
  for i in range(0, 70) {
    let yy = 10 + i * 1.6
    let t = i / 70
    let xl = 600 + t * 90
    let xr = 600 + t * 215
    draw.line(P(xl, yy), P(xr, yy), stroke: (paint: lblue, thickness: 3pt))
  }
  // 三角形描边
  draw.line(P(600, 10), P(815, 85), stroke: (paint: rgb("#3a8ac0"), thickness: 2pt))
  draw.line(P(815, 85), P(690, 120), stroke: (paint: rgb("#3a8ac0"), thickness: 2pt))
  T(700, 50, [存活], size: 24pt, weight: "bold")

  // 弧内四层文字
  T(600, 155, [遗传], size: 15pt, weight: "bold")
  T(600, 180, [改变], size: 15pt, weight: "bold")
  T(565, 265, [代谢], size: 15pt, weight: "bold")
  T(565, 290, [重排], size: 15pt, weight: "bold")
  T(450, 415, [膜相关], size: 15pt, weight: "bold")
  T(450, 440, [调整], size: 15pt, weight: "bold")
  T(430, 545, [应激反应], size: 15pt, weight: "bold")

  // ================= 左侧四个胁迫椭圆 =================
  let ovals = (
    (180, 135, 155, "微重力"),
    (465, 78, 110, "极端\n温度"),
    (400, 240, 165, "辐射"),
    (200, 320, 115, "真空"),
  )
  for (ox, oy, ow, lab) in ovals {
    // 椭圆用水平扫描线
    let rx = ow / 2
    let ry = 42
    for i in range(0, 60) {
      let t = (i / 59) * 2 - 1
      let y = oy + t * ry
      let half = rx * calc.sqrt(calc.max(1 - t * t, 0))
      draw.line(P(ox - half, y), P(ox + half, y), stroke: (paint: purple, thickness: 3pt))
    }
    // 文字
    let lines = lab.split("\n")
    for j in range(lines.len()) {
      T(ox, oy + (j - (lines.len() - 1) / 2) * 24, lines.at(j), size: 15pt)
    }
  }
  // 闪电
  bolt(140, 190)
  bolt(465, 125)
  bolt(330, 290)
  bolt(180, 400)

  // ================= 左下微生物球体 =================
  // 大圆 + 灰色球
  draw.circle(P(205, 535), radius: 140 * u, fill: lblue, stroke: (paint: rgb("#5a9ac0"), thickness: 2pt))
  draw.circle(P(205, 535), radius: 118 * u, fill: rgb("#d8d8d8"), stroke: none)
  // 灰球菌（多个重叠圆）
  for (dx, dy, rr) in ((-35, -10, 55), (10, -45, 45), (45, 15, 58), (0, 30, 62)) {
    draw.circle(P(205 + dx, 535 + dy), radius: rr * u, fill: rgb("#c8c8c8"), stroke: (paint: rgb("#e8e8e8"), thickness: 2pt))
  }
  // 球体表面斑点
  for (dx, dy) in ((-50, -30), (-10, -60), (35, -25), (55, 20), (20, 55), (-35, 50), (-15, 5), (30, -5)) {
    draw.circle(P(205 + dx, 535 + dy), radius: 6 * u, fill: rgb("#a0a0a0"), stroke: none)
  }
  T(205, 565, [空间环境中的], size: 17pt, fill: white, weight: "bold")
  T(205, 592, [微生物实体], size: 17pt, fill: white, weight: "bold")

  // ================= 右侧说明文字 =================
  let right = (
    (150, ("翻译、核糖体结构", "与生物合成、转录、", "DNA 复制、重组", "与修复")),
    (305, ("碳水化合物、脂类、", "氨基酸、氮")),
    (450, ("细胞包膜生物合成、", "细胞完整性、运输、", "能量生成与转换、", "铁利用与摄取、", "趋化性、细胞运动、", "生物膜、群体感应")),
    (595, ("渗透、氧化及一般", "应激反应、碲抗性、", "芽孢形成、分子伴侣")),
  )
  for (ry, lines) in right {
    for j in range(lines.len()) {
      T(675, ry + j * 24, lines.at(j), size: 10.5pt, anchor: "west")
    }
  }
})
