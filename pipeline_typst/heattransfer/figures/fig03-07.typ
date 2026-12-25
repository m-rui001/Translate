// =====================================================================
// 图 3.7 —— 管壳式换热器的四种典型结构与零部件编号图
// 原图：figures/fig03-07.png（1670×3486 px）
// 四个子图 a–d 及 1–39 号零部件图例。
// 说明：工程剖视图按原图轮廓做简化矢量重绘，编号引线位置对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 3486
#let u = W / 1670
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 简化的换热器外形：cx,cy 中心，L 长，R 半径，管束/折流板示意
#let exchanger(cx, cy, L: 520, R: 88, n-call: 12, kettle: false, split: false) = {
  let x0 = cx - L / 2
  let x1 = cx + L / 2
  // 壳体
  draw.line(..(P(x0, cy - R), P(x1, cy - R), P(x1, cy + R), P(x0, cy + R)), close: true, fill: white, stroke: 2pt)
  // 左封头
  draw.line(..(P(x0, cy - R), P(x0 - 70, cy - R * 0.7), P(x0 - 80, cy), P(x0 - 70, cy + R * 0.7), P(x0, cy + R)), curve: "catmull-rom", stroke: 2pt)
  // 右封头
  if kettle {
    draw.line(..(P(x1, cy - R * 1.1), P(x1 + 110, cy - R * 1.15), P(x1 + 150, cy), P(x1 + 110, cy + R * 0.9), P(x1, cy + R * 0.9)), curve: "catmull-rom", stroke: 2pt)
  } else {
    draw.line(..(P(x1, cy - R), P(x1 + 80, cy - R * 0.7), P(x1 + 90, cy), P(x1 + 80, cy + R * 0.7), P(x1, cy + R)), curve: "catmull-rom", stroke: 2pt)
  }
  // 管束（若干平行线）
  for i in range(5) {
    let y = cy - R * 0.62 + i * R * 0.31
    draw.line(P(x0 - 50, y), P(x1, y), stroke: 1.0pt)
  }
  // 折流板（竖直短线）
  for i in range(6) {
    let x = x0 + 80 + i * (L - 140) / 5
    draw.line(P(x, cy - R * 0.72), P(x, cy + R * 0.72), stroke: 1.2pt)
  }
  // 若为双壳程，画纵向隔板
  if split {
    draw.line(P(x0 - 20, cy + 4), P(x1 + 20, cy + 4), stroke: 1.8pt)
  }
  // 接管（顶部/底部）
  for (nx, ny) in ((x0 + 60, cy - R), (x1 - 60, cy - R), (x0 + 80, cy + R), (x1 - 80, cy + R)) {
    draw.rect(P(nx - 20, ny - 18), P(nx + 20, ny + 18), fill: white, stroke: 1.6pt)
  }
  // 编号引线（小圆圈数字）
  let nums = ()
  for i in range(n-call) {
    let t = i / (n-call - 1)
    let nxp = x0 + 40 + t * (L - 40)
    let top = calc.rem(i, 2) == 0
    let cyc = if top { cy - R - 80 } else { cy + R + 80 }
    draw.line(P(nxp, if top { cy - R } else { cy + R }), P(nxp, cyc), stroke: 0.8pt)
    draw.circle(P(nxp, cyc), radius: 20 * u * 1cm, fill: white, stroke: 1.0pt)
    draw.content(P(nxp, cyc), text(size: fs(19))[#(i + 1)], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1670, 3486), fill: white, stroke: none)

  // a) 单壳程单管程
  exchanger(820, 205, L: 560, n-call: 12)
  draw.content(P(820, 420), text(size: fs(20))[a) 单壳程单管程换热器], anchor: "center")

  // b) 单壳程双管程
  exchanger(820, 760, L: 560, n-call: 12)
  draw.content(P(820, 980), text(size: fs(20))[b) 单壳程双管程换热器], anchor: "center")

  // c) 双管程双壳程
  exchanger(820, 1820, L: 560, n-call: 12, split: true)
  draw.content(P(820, 2050), text(size: fs(20))[c) 双管程双壳程换热器], anchor: "center")

  // d) 分流壳程釜式
  exchanger(820, 2720, L: 560, n-call: 12, kettle: true)
  draw.content(P(820, 2950), text(size: fs(19))[d) 一分为二壳程、双管程釜式换热器], anchor: "center")

  // ---------- 零部件图例（1–39） ----------
  let items = (
    "固定管箱", "固定管箱盖", "固定管箱法兰（管箱或管盖）",
    "固定管箱盖板", "固定管箱接管", "固定管板", "换热管", "壳体",
    "壳盖", "壳体法兰", "固定端接管或壳体法兰", "壳体接管",
    "壳盖法兰", "膨胀节", "浮头管板", "浮头盖",
    "浮头法兰", "浮头背衬装置", "对开剪切环", "套入式背衬法兰",
    "浮头盖（外侧）", "浮头管板裙", "填料箱", "填料", "填料压盖",
    "灯笼环", "拉杆与定距管", "横向折流板或支承板", "防冲板",
    "纵向折流板", "分程隔板", "放空接管", "排液接管", "仪表接管",
    "鞍式支座", "支承托架", "吊耳", "止推环", "液位接管",
  )
  let fs-legend = fs(16)
  let colw = 500 * u * 1cm
  let y0 = 1090
  let lh = 47
  for i in range(13) {
    let yy = y0 + i * lh
    draw.content(P(120, yy), text(size: fs-legend)[#(i + 1). #items.at(i)], anchor: "west")
    draw.content(P(620, yy), text(size: fs-legend)[#(i + 14). #items.at(i + 13)], anchor: "west")
    if i + 26 < items.len() {
      draw.content(P(1120, yy), text(size: fs-legend)[#(i + 27). #items.at(i + 26)], anchor: "west")
    }
  }
})
