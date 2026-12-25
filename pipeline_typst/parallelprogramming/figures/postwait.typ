// =====================================================================
// 图 9.4  细粒度主动目标同步中的窗口锁定调用（post / start / complete / wait）
// 原图：pipeline_typst/parallelprogramming/figures/postwait.png（3546×3280 px）
// 两个进程组各有两个进程；虚线是时间线，斜线箭头表示组内消息/同步顺序。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1568
#let H = 1450 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")

// 顶部的进程组圆角框
#let group(x0, x1, a, b, la, lb) = {
  rc(P(x0, 90), P(x1, 260), fill: white, stroke: 1.4pt + rgb("#555555"), radius: 24pt)
  tx(P((x0 + x1) / 2, 25), "组", size: 14pt)
  tx(P(a, 175), la, size: 14pt)
  tx(P(b, 175), lb, size: 14pt)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1568, 1450), fill: white, stroke: none)

  group(0, 665, 125, 535, "0", "1")
  group(950, 1460, 955, 1370, "2", "3")

  // 四条时间虚线（从组框底部向下）
  for x in (125, 540, 955, 1370) {
    ln(P(x, 262), P(x, 1440), thick: 3pt, dash: "dashed")
  }

  // 左侧组：start(0) → post(1) 的斜向消息箭头
  ln(P(125, 465), P(528, 840), thick: 2.4pt, arrow: true, scale: 1.0)
  // 右侧组：start(2) → post(3) 的水平消息箭头
  ln(P(960, 700), P(1360, 720), thick: 2.4pt, arrow: true, scale: 1.0)

  // 事件标签
  tx(P(140, 420), "开始", size: 14pt)
  tx(P(570, 705), "提交", size: 14pt)
  tx(P(185, 935), "完成", size: 14pt)
  tx(P(590, 1350), "等待", size: 14pt)
  tx(P(1370, 420), "提交", size: 14pt)
  tx(P(960, 650), "开始", size: 14pt)
  tx(P(1030, 1030), "完成", size: 14pt)
  tx(P(1410, 1070), "等待", size: 14pt)
})
