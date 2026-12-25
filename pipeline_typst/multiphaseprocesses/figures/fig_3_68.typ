// =====================================================================
// 图 3.68 —— 带搅拌釜的高压反应装置与搅拌桨结构示意（编号 1–11）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_68.png（877×692 px）
//
// 内容：
//   * 左：供气系统（1 气瓶、2 减压阀、3 压力表 PI、4 温度计 TI）；
//   * 中：高压搅拌釜（8），釜盖上方三只进料瓶与阀门 5、安全阀 6、切断阀 7，
//          釜内液面、搅拌轴与桨（9），夹套与加热线圈（10），底部出料阀（11）；
//   * 尺寸标注：D（釜径）、d_st（桨径）、h_c（桨离底高度）、H（液位高度）；
//   * 右：搅拌轴/桨的侧视图（h_st、d_st）与俯视图（w_st）。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 877 : 692，宽 17 cm
#let u = 17 / 877
#set page(width: 17cm, height: 692 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.14pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板与线型
#let c-ink   = rgb("#1a1a1a")
#let c-grey  = rgb("#BBBDC0") // 浅灰填充（轴、桨叶）
#let c-grey2 = rgb("#939597") // 中灰（轮毂、环）
#let c-grey3 = rgb("#6D6E70") // 深灰（桨块）
#let ln = stroke(paint: c-ink, thickness: 1.1pt) // 轮廓/管线
#let ln-thin = stroke(paint: c-ink, thickness: 0.8pt) // 尺寸线
#let dash = stroke(paint: c-ink, thickness: 0.8pt, dash: (5pt, 4pt))
#let fill-grey = (fill: c-grey, stroke: ln)
#let fill-grey2 = (fill: c-grey2, stroke: ln)
#let fill-grey3 = (fill: c-grey3, stroke: ln)

// 折线辅助
#let pline(pts, st: ln) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
#let polyfill(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: c-grey, stroke: ln)

// 水平蝴蝶阀（管网中的小阀门）：中心 (cx, cy)，半宽 w，半高 h
#let valve-h(cx, cy, w: 10, h: 7) = {
  draw.line(P(cx - w, cy - h), P(cx + w, cy + h), P(cx + w, cy - h), P(cx - w, cy + h), close: true, fill: white, stroke: ln)
}

// 竖直蝴蝶阀：中心 (cx, cy)
#let valve-v(cx, cy, w: 9, h: 12) = {
  draw.line(P(cx - w, cy - h), P(cx + w, cy - h), P(cx, cy), P(cx - w, cy + h), P(cx + w, cy + h), P(cx, cy), close: true, fill: white, stroke: ln)
}

// 尺寸线端部的短斜/短竖刻度
#let dtick-v(x, y, len: 5) = draw.line(P(x, y - len), P(x, y + len), stroke: ln-thin)
#let dtick-h(x, y, len: 5) = draw.line(P(x - len, y), P(x + len, y), stroke: ln-thin)

// 进料瓶（细长瓶体，尖拱顶，底端在 y=59）
#let bottle(cx) = {
  let w = 7
  draw.line(P(cx - w, 59), P(cx - w, 26), P(cx, 12), P(cx + w, 26), P(cx + w, 59), close: true, fill: white, stroke: ln)
  // 瓶底收口
  draw.line(P(cx - w, 59), P(cx + w, 59), stroke: ln)
}

// 数字标注
#let num(x, y, n) = draw.content(P(x, y), text(size: 8.87pt, weight: "bold", fill: c-ink, n), anchor: "center")

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(877, 692), fill: white, stroke: none)

  // ===================================================================
  // 1. 供气系统（气瓶 1、减压阀 2、PI 3、TI 4）
  // ===================================================================
  {
    // --- 气瓶 1：长颈 + 圆弧肩部 + 瓶身 ---
    draw.line(P(25, 320), P(25, 352), stroke: ln)
    draw.line(P(39, 320), P(39, 352), stroke: ln)
    draw.bezier(P(25, 352), P(12, 370), P(24, 358), P(14, 362), stroke: ln)
    draw.bezier(P(39, 352), P(52, 370), P(40, 358), P(50, 362), stroke: ln)
    draw.line(P(12, 370), P(12, 452), P(52, 452), P(52, 370), stroke: ln)
    // 瓶顶至管网的竖管
    draw.line(P(32, 320), P(32, 288), stroke: ln)

    // --- 主管线 y = 288：气瓶 → 减压阀 → 截止阀 → 立管 x = 228 ---
    draw.line(P(32, 288), P(91, 288), stroke: ln)
    // 减压阀 2：小圆铰点 + 斜向阀瓣 + 竖向短杆 + T 形手柄
    draw.circle(P(95, 286), radius: 4 * u, fill: white, stroke: ln)
    draw.line(P(95, 288), P(118, 293), stroke: ln)
    draw.line(P(118, 282), P(118, 293), stroke: ln)
    draw.line(P(105, 268), P(105, 288), stroke: ln)
    draw.line(P(100, 267), P(110, 267), stroke: ln)
    // 截止阀（水平蝴蝶阀，中心带小圆点）
    draw.line(P(118, 288), P(162, 288), stroke: ln)
    valve-h(174, 288, w: 12, h: 5)
    draw.circle(P(174, 288), radius: 2.5 * u, fill: white, stroke: ln)
    draw.line(P(186, 288), P(228, 288), stroke: ln)
    // 立管 x=228 向下插入釜顶
    draw.line(P(228, 288), P(228, 330), stroke: ln)
  }

  // ===================================================================
  // 2. 仪表：PI（3）与 TI（4）
  // ===================================================================
  {
    // PI 3
    draw.circle(P(198, 221), radius: 21 * u, fill: white, stroke: ln)
    draw.line(P(177, 229), P(219, 229), stroke: ln)
    draw.content(P(198, 236), text(size: 5.12pt, fill: c-ink)[PI], anchor: "center")
    draw.line(P(198, 242), P(198, 288), stroke: ln)
    // TI 4
    draw.circle(P(255, 221), radius: 21 * u, fill: white, stroke: ln)
    draw.line(P(234, 229), P(276, 229), stroke: ln)
    draw.content(P(255, 236), text(size: 5.12pt, fill: c-ink)[TI], anchor: "center")
    draw.line(P(255, 242), P(255, 447), stroke: ln)
  }

  // ===================================================================
  // 3. 釜顶进料瓶与阀门（5、6、7）
  // ===================================================================
  {
    // 四只进料瓶
    for cx in (355, 432, 483, 533) { bottle(cx) }

    // 瓶 1（x=355）：底部阀门 5（钟形阀 + 法兰），立管终止于釜顶（y=343）
    draw.line(P(355, 59), P(355, 70), stroke: ln)
    draw.bezier(P(346, 79), P(364, 79), P(348, 68), P(362, 68), stroke: ln)
    draw.line(P(342, 79), P(368, 79), stroke: ln)
    draw.line(P(342, 91), P(368, 91), stroke: ln)
    draw.line(P(355, 91), P(355, 343), stroke: ln)

    // 安全阀 6：从主立管 y=106 向右引出，经弹簧式安全阀接瓶 2 支路
    draw.line(P(355, 106), P(407, 106), stroke: ln)
    draw.line(P(407, 106), P(407, 81), stroke: ln)
    // 弹簧：顶部短杆 + 小横帽 + 4 圈斜线
    draw.line(P(407, 59), P(407, 63), stroke: ln)
    draw.line(P(405, 63), P(409, 63), stroke: ln)
    for k in range(4) {
      let yy = 65 + k * 3.5
      draw.line(P(410, yy), P(404, yy + 2.5), stroke: ln-thin)
    }
    draw.line(P(407, 77), P(407, 81), stroke: ln)
    // 阀体：右向三角（接瓶 2 支路）+ 下向三角（接阀杆）
    draw.line(P(407, 81), P(419, 74), P(419, 88), close: true, fill: white, stroke: ln)
    draw.line(P(407, 81), P(401, 92), P(413, 92), close: true, fill: white, stroke: ln)
    // 瓶 2 → 竖管至 y=80 → 左行接入右向三角底边
    draw.line(P(432, 59), P(432, 80), P(419, 80), stroke: ln)
    // 阀 7：瓶 3 支路 → 水平 y=182 → T 形手柄手动阀 → 主立管
    valve-h(407, 182, w: 12, h: 6.5)
    draw.line(P(407, 170), P(407, 182), stroke: ln)
    draw.line(P(401, 170), P(413, 170), stroke: ln)
    draw.line(P(419, 182), P(483, 182), stroke: ln)
    draw.line(P(395, 182), P(355, 182), stroke: ln)

    // 瓶 3（x=483）→ 竖管到 y=182（与上述支路相连）
    draw.line(P(483, 59), P(483, 182), stroke: ln)
    draw.line(P(419, 182), P(483, 182), stroke: ln)
    // 阀 7 的 T 形手柄
    draw.line(P(407, 170), P(407, 152), stroke: ln)
    draw.line(P(401, 150), P(413, 150), stroke: ln)

    // 瓶 4（x=533）→ 竖管到 y=283；两股支路 y=233 与 y=283
    draw.line(P(533, 59), P(533, 283), stroke: ln)
    draw.line(P(419, 233), P(533, 233), stroke: ln)
    valve-h(407, 233, w: 12, h: 6.5)
    draw.circle(P(407, 233), radius: 3 * u, fill: c-ink, stroke: none)
    draw.line(P(395, 233), P(355, 233), stroke: ln)
    draw.line(P(419, 283), P(533, 283), stroke: ln)
    valve-h(407, 283, w: 12, h: 6.5)
    draw.circle(P(407, 283), radius: 3 * u, fill: c-ink, stroke: none)
    draw.line(P(395, 283), P(355, 283), stroke: ln)
  }

  // ===================================================================
  // 4. 搅拌釜主体（8）：釜壁、封头、夹套、液面、内件
  // ===================================================================
  {
    // --- 夹套外层（仅下部） ---
    draw.line(P(165, 464), P(165, 537), stroke: ln)
    draw.line(P(395, 464), P(395, 537), stroke: ln)
    draw.line(P(165, 464), P(179, 464), stroke: ln)
    draw.line(P(381, 464), P(395, 464), stroke: ln)
    draw.arc(P(165, 537), start: 180deg, stop: 360deg, radius: (115 * u, 63 * u), stroke: ln)

    // --- 釜内壁 ---
    draw.line(P(179, 369), P(179, 538), stroke: ln)
    draw.line(P(381, 369), P(381, 538), stroke: ln)
    // 上封头（椭圆拱顶，从右端点经顶点到左端点）
    draw.arc(P(381, 369), start: 0deg, stop: 180deg, radius: (101 * u, 51 * u), stroke: ln)
    // 下封头（釜底）
    draw.arc(P(179, 538), start: 180deg, stop: 360deg, radius: (101 * u, 47 * u), stroke: ln)

    // --- 液面 y=429 与液位符号 ---
    draw.line(P(179, 429), P(381, 429), stroke: ln)
    draw.line(P(210, 417), P(224, 417), P(217, 429), close: true, fill: white, stroke: ln)
    draw.line(P(211, 433), P(222, 433), stroke: ln-thin)
    draw.line(P(211, 441), P(222, 441), stroke: ln-thin)
    draw.line(P(211, 448), P(222, 448), stroke: ln-thin)
    // 顶部进料立管伸入液面下（x=355）
    // （管线已在 3 节画到 y=442）

    // --- 电机与搅拌轴 ---
    draw.rect(P(260, 95), P(301, 160), fill: white, stroke: ln)
    // 电机安装横梁
    draw.line(P(245, 112), P(315, 112), stroke: ln)
    draw.line(P(245, 143), P(315, 143), stroke: ln)
    draw.line(P(280, 160), P(280, 507), stroke: ln)

    // --- 搅拌桨（蝴蝶型双叶） ---
    // 左叶片
    draw.bezier(P(280, 509), P(239, 494), P(268, 498), P(250, 493), stroke: ln)
    draw.bezier(P(239, 494), P(239, 523), P(231, 504), P(231, 514), stroke: ln)
    draw.bezier(P(239, 523), P(280, 509), P(250, 526), P(268, 520), stroke: ln)
    // 右叶片（镜像）
    draw.bezier(P(280, 509), P(320, 494), P(292, 498), P(310, 493), stroke: ln)
    draw.bezier(P(320, 494), P(320, 523), P(328, 504), P(328, 514), stroke: ln)
    draw.bezier(P(320, 523), P(280, 509), P(310, 526), P(292, 520), stroke: ln)
    // 桨叶内部浅灰填充效果：用细斜线示意（原图为空心白底）
    // （保持空心白底，与原图一致）

    // --- 底部出料口与阀门 11 ---
    draw.line(P(280, 585), P(280, 598), stroke: ln)
    draw.line(P(271, 598), P(289, 598), P(280, 612), close: true, fill: white, stroke: ln)
    draw.line(P(271, 626), P(289, 626), P(280, 612), close: true, fill: white, stroke: ln)
    draw.line(P(264, 612), P(276, 612), stroke: ln)
    draw.line(P(280, 626), P(280, 633), stroke: ln)

    // --- 加热线圈 10（左侧圆形符号 + W 形折线 + 两条连接管） ---
    draw.line(P(92, 505), P(165, 505), stroke: ln)
    draw.line(P(92, 527), P(165, 527), stroke: ln)
    draw.circle(P(105, 516), radius: 22 * u, fill: white, stroke: ln)
    pline(((92, 505), (113, 516), (92, 527)), st: ln)
  }

  // ===================================================================
  // 5. 尺寸标注：d_st、D、h_c、H
  // ===================================================================
  {
    // d_st：桨径（239 → 320）
    draw.line(P(239, 523), P(239, 550), stroke: dash)
    draw.line(P(320, 523), P(320, 550), stroke: dash)
    draw.line(P(239, 547), P(320, 547), stroke: ln-thin)
    dtick-v(239, 547)
    dtick-v(320, 547)
    draw.content(P(282, 567), text(size: 8.87pt, weight: "bold")[d#sub[st]], anchor: "center")

    // D：釜内径（179 → 381）
    draw.line(P(179, 570), P(179, 650), stroke: dash)
    draw.line(P(381, 570), P(381, 650), stroke: dash)
    draw.line(P(179, 641), P(381, 641), stroke: ln-thin)
    dtick-v(179, 641)
    dtick-v(381, 641)
    draw.content(P(292, 663), text(size: 8.87pt, weight: "bold")[D], anchor: "center")

    // h_c：桨中心到底部
    draw.line(P(320, 507), P(471, 507), stroke: dash)
    draw.line(P(280, 588), P(471, 588), stroke: dash)
    draw.line(P(427, 507), P(427, 588), stroke: ln-thin)
    dtick-h(427, 507)
    dtick-h(427, 588)
    draw.content(P(449, 558), text(size: 8.87pt, weight: "bold")[h#sub[c]], anchor: "center")

    // H：液位高度（液面到釜底）
    draw.line(P(381, 429), P(471, 429), stroke: dash)
    draw.line(P(471, 429), P(471, 588), stroke: ln-thin)
    dtick-h(471, 429)
    dtick-h(471, 588)
    draw.content(P(488, 516), text(size: 8.87pt, weight: "bold")[H], anchor: "center")
  }

  // ===================================================================
  // 6. 右侧：搅拌轴与桨的侧视图 / 俯视图
  // ===================================================================
  {
    // --- 侧视图：搅拌轴 ---
    draw.rect(P(700, 16), P(735, 272), fill: c-grey, stroke: ln)
    // 轴上的圆孔
    draw.circle(P(717, 45), radius: 9 * u, fill: white, stroke: ln)
    // 轴中部的断裂波浪线（两条，中间留白带）
    draw.rect(P(697, 131), P(738, 147), fill: white, stroke: none)
    draw.bezier(P(697, 135), P(738, 135), P(710, 126), P(725, 144), stroke: ln-thin)
    draw.bezier(P(697, 143), P(738, 143), P(710, 134), P(725, 152), stroke: ln-thin)

    // --- 轮毂与桨叶侧视 ---
    draw.rect(P(690, 270), P(745, 315), fill: c-grey2, stroke: ln)
    // 桨叶块：深灰主体 + 两条浅灰带（带圆孔）
    draw.rect(P(627, 315), P(808, 362), fill: c-grey3, stroke: ln)
    draw.rect(P(627, 315), P(652, 362), fill: c-grey, stroke: ln)
    draw.rect(P(706, 315), P(730, 362), fill: c-grey, stroke: ln)
    for cx in (639.5, 718) {
      for cy in (326, 339, 352) {
        draw.circle(P(cx, cy), radius: 5 * u, fill: white, stroke: ln-thin)
      }
    }

    // h_st：桨叶高度
    draw.line(P(826, 315), P(826, 362), stroke: ln-thin)
    dtick-h(826, 315)
    dtick-h(826, 362)
    draw.content(P(852, 346), text(size: 8.87pt, weight: "bold")[h#sub[st]], anchor: "center")

    // d_st：桨叶直径
    draw.line(P(627, 383), P(808, 383), stroke: ln-thin)
    dtick-v(627, 383)
    dtick-v(808, 383)
    draw.content(P(719, 411), text(size: 8.87pt, weight: "bold")[d#sub[st]], anchor: "center")

    // --- 俯视图：四叶十字桨 + 中心轮毂环 ---
    // 上叶片（斜切顶边）
    polyfill(((704, 512), (704, 470), (730, 440), (730, 512)))
    // 下叶片（斜切底边）
    polyfill(((704, 548), (704, 622), (730, 595), (730, 548)))
    // 左叶片
    polyfill(((692, 520), (627, 520), (655, 546), (692, 546)))
    // 右叶片
    polyfill(((742, 520), (785, 520), (810, 546), (742, 546)))
    // 轮毂环
    draw.circle(P(717, 530), radius: 27 * u, fill: c-grey2, stroke: ln)
    draw.circle(P(717, 530), radius: 16.5 * u, fill: white, stroke: ln)

    // w_st：叶片宽度
    draw.line(P(704, 640), P(730, 640), stroke: ln-thin)
    dtick-v(704, 640)
    dtick-v(730, 640)
    draw.content(P(719, 668), text(size: 8.87pt, weight: "bold")[w#sub[st]], anchor: "center")
  }

  // ===================================================================
  // 7. 编号 1–11
  // ===================================================================
  num(32, 407, [1])
  num(105, 260, [2])
  num(200, 191, [3])
  num(253, 193, [4])
  num(374, 63, [5])
  num(426, 102, [6])
  num(407, 157, [7])
  num(320, 380, [8])
  num(299, 474, [9])
  num(98, 486, [10])
  num(309, 619, [11])
})
