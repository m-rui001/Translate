// 图 9.5 一家矿业公司的价值驱动因素（自下而上与利益相关方管理）
#import "../cf_common.typ": *

#fig(685, 412, {
  let bx(x, y, w, h, s, size: 13) = {
    rect(x, y, w, h, fill: white, stroke: 1.8, color: black)
    tb(x + w / 2, y + h / 2, w - 10, s, size: size)
  }
  bx(270, 2, 150, 72, [估值], size: 15)
  bx(78, 116, 140, 70, [销售增长])
  bx(300, 116, 140, 70, [利润率])
  bx(500, 116, 180, 70, [资本])
  bx(2, 226, 150, 66, [价格])
  bx(200, 226, 160, 66, [产量])
  bx(250, 334, 160, 74, [当地利益相关方管理], size: 12.5)
  bx(420, 334, 160, 74, [环境管理], size: 12.5)
  // 连接线
  line(345, 74, 345, 96, color: black, w: 1.8)
  line(148, 96, 580, 96, color: black, w: 1.8)
  line(148, 96, 148, 116, color: black, w: 1.8)
  line(370, 96, 370, 116, color: black, w: 1.8)
  line(580, 96, 580, 116, color: black, w: 1.8)
  line(148, 186, 148, 206, color: black, w: 1.8)
  line(77, 206, 280, 206, color: black, w: 1.8)
  line(77, 206, 77, 226, color: black, w: 1.8)
  line(280, 206, 280, 226, color: black, w: 1.8)
  line(230, 292, 330, 334, color: black, w: 1.8)
  line(370, 186, 370, 334, color: black, w: 1.8)
  line(580, 186, 580, 334, color: black, w: 1.8)
  line(580, 186, 330, 334, color: black, w: 1.8)
})
