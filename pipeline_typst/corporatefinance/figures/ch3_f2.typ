// 图 3.2 世界各地的公司所有权（27 国：广泛持有、家族持有、国家持有比例）
#import "../cf_common.typ": *

#fig(685, 1367, {
  let countries = ("英国", "美国", "澳大利亚", "加拿大", "日本", "瑞士", "爱尔兰", "韩国", "德国", "法国", "荷兰", "芬兰", "意大利", "西班牙", "丹麦", "中国香港", "奥地利", "希腊", "以色列", "新西兰", "挪威", "新加坡", "阿根廷", "比利时", "墨西哥", "葡萄牙", "瑞典")
  let widely = (89, 80, 54, 50, 50, 43, 42, 37, 30, 29, 14, 13, 12, 8, 6, 4, 4, 4, 3, 3, 3, 3, 2, 1, 0, 0, 0)
  let family = (4, 19, 9, 30, 10, 40, 14, 35, 10, 20, 20, 10, 22, 25, 35, 69, 15, 64, 49, 44, 25, 44, 66, 49, 100, 50, 55)
  let state = (0, 0, 4, 0, 4, 0, 15, 30, 19, 5, 34, 49, 44, 19, 5, 68, 0, 30, 38, 25, 38, 43, 19, 4, 0, 25, 9)
  let drawpanel(yoff, title, vals) = {
    let x0 = 70
    let x1 = 660
    let ytop = yoff + 52
    let ybot = yoff + 390
    tc(342, yoff + 18, title, size: 15)
    for v in range(0, 101, step: 10) {
      let y = ym(v, 0, 100, ytop, ybot)
      line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.7)
      tc(x0 - 8, y, str(v) + "%", size: 10, anchor: "east")
    }
    line(x0, ytop, x0, ybot, color: black, w: 1.2)
    line(x0, ybot, x1, ybot, color: black, w: 1.2)
    for i in range(countries.len()) {
      let cx = x0 + 18 + i * 21.5
      let v = vals.at(i)
      let yv = ym(v, 0, 100, ytop, ybot)
      rect(cx - 6, yv, 12, ybot - yv, fill: rgb("#4472c4"), stroke: none)
      tr(cx + 3, ybot + 6, countries.at(i), size: 9.5)
    }
  }
  drawpanel(0, "分散持股比例", widely)
  drawpanel(455, "家族持股比例", family)
  drawpanel(911, "国有持股比例", state)
})
