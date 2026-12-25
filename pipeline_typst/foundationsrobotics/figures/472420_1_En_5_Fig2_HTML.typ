// 图 5.2  ROS 工作区文件夹结构（手机/IDE 资源管理器截图重绘）
// 原图 472×1681
#import "_kit.typ": *
#fig(472, 1681, wcm: 6.2, h => {
  let (P, rect, txt, pl, ln) = (h.P, h.rect, h.txt, h.pl, h.ln)
  let head = rgb("#3c6ba6")
  let fold = rgb("#8a8a8a")
  let dark = rgb("#4a4a4a")
  let fs = 8pt
  let mono = "Consolas"
  // 顶部蓝色标题栏
  rect(0, 0, 472, 60, fill: head, stroke: none)
  // 折叠箭头与工程图标
  pl(((26, 24), (34, 32), (42, 24)), stroke: st(white, 1.5pt))
  rect(62, 12, 90, 46, fill: none, stroke: st(white, 1.4pt), radius: 2pt)
  ln((70, 26), (82, 26), stroke: st(white, 1pt))
  ln((70, 33), (78, 33), stroke: st(white, 1pt))
  txt(106, 30, [mobile_manip_ws], size: 10pt, fill: white, anchor: "west")
  // 树形数据：(缩进级别, 图标类型, 名称, 展开?)
  let rows = (
    (0, "folder-closed", ".git", false),
    (0, "folder-closed", "build", false),
    (0, "folder-closed", "devel", false),
    (0, "folder-dark", "doc", false),
    (0, "folder-dark", "scripts", false),
    (0, "folder-dark-exp", "src", true),
    (1, "folder-dark", "common_gazebo_models", false),
    (1, "folder-dark", "dingo", false),
    (1, "folder-dark", "dingo_robot", false),
    (1, "folder-dark", "industrial_core", false),
    (1, "folder-dark", "jackal", false),
    (1, "folder-dark-exp", "mobile_manip", true),
    (2, "folder-dark", "config", false),
    (2, "folder-dark", "include", false),
    (2, "folder-dark", "launch", false),
    (2, "folder-dark", "maps", false),
    (2, "folder-dark", "models", false),
    (2, "folder-dark", "params", false),
    (2, "folder-dark", "rviz", false),
    (2, "folder-dark", "scripts", false),
    (2, "folder-dark", "src", false),
    (2, "folder-dark", "srv", false),
    (2, "folder-dark", "urdf", false),
    (2, "folder-dark", "worlds", false),
    (2, "file", "CMakeLists.txt", false),
    (2, "file", "package.xml", false),
    (1, "folder-dark", "puma_motor_driver", false),
    (1, "folder-dark", "realsense_simulator", false),
    (1, "folder-dark", "realsense-occupancy", false),
    (1, "folder-dark-exp", "ros_kortex", true),
    (1, "file-cpp", "CMakeLists.txt", false),
  )
  let y0 = 86
  let dy = 50.5
  for (i, r) in rows.enumerate() {
    let (lvl, kind, name, open) = r
    let y = y0 + i * dy
    let x = 42 + lvl * 66
    // 展开/折叠箭头
    if open {
      pl(((x - 12, y - 5), (x, y - 5), (x - 6, y + 7)), stroke: none, fill: dark, close: true)
    } else {
      pl(((x - 10, y - 8), (x + 2, y), (x - 10, y + 8)), stroke: none, fill: dark, close: true)
    }
    let ix = x + 22
    if kind == "folder-closed" or kind == "folder-dark" or kind == "folder-dark-exp" {
      let fc = if kind == "folder-closed" { fold } else { dark }
      // 文件夹图标：主体 + 左上方标签页
      rect(ix, y - 12, ix + 44, y + 20, fill: if kind == "folder-closed" { none } else { fc }, stroke: st(fc, 2.4pt), radius: 1pt)
      rect(ix, y - 18, ix + 20, y - 10, fill: if kind == "folder-closed" { white } else { fc }, stroke: st(fc, 2.4pt), radius: 1pt)
    } else if kind == "file" {
      // 文档图标
      rect(ix, y - 18, ix + 34, y + 20, fill: white, stroke: st(dark, 1.4pt))
      for k in (0, 1, 2) {
        ln((ix + 7, y - 8 + k * 9), (ix + 27, y - 8 + k * 9), stroke: st(dark, 1.1pt))
      }
    } else {
      // C++ 文件图标
      rect(ix, y - 18, ix + 42, y + 20, fill: white, stroke: st(dark, 1.4pt))
      txt(ix + 21, y + 1, [C++], size: 5.5pt, weight: "bold")
    }
    txt(ix + 58, y, name, size: fs, anchor: "west", font: mono)
  }
})
