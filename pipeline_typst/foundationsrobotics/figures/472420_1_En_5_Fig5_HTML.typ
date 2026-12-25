// 图 5.5  ROS 2 启动文件与对应的 Python 节点描述（原图 1358×498）
// 语义：左右两栏代码截图：左为带行号的 XML launch 文件（TurtleBot3 仿真 + Jackal 模型），
//       右为浅绿底 Python 代码（generate_launch_description 定义三个节点）。
#import "_kit.typ": *

#fig(1358, 498, wcm: 14.0, h => {
  let (P, rect, ln, txt) = (h.P, h.rect, h.ln, h.txt)
  rect(0, 0, 1358, 498, fill: white)

  // ---------- 左栏：XML 启动文件 ----------
  rect(0, 0, 870, 498, fill: rgb("#ffffff"))
  rect(0, 0, 34, 498, fill: rgb("#e8e8ee"))
  for i in range(0, 23) {
    txt(26, 18 + i * 21, str(i + 1), size: 5.6pt, fill: rgb("#7a7a86"), anchor: "east", font: "Courier New")
  }
  ln((34, 0), (34, 498), stroke: st(rgb("#d0d0d8"), 0.6pt))
  ln((2, 486), (868, 486), stroke: st(rgb("#a8a8b6"), 1pt))
  ln((2, 464), (868, 464), stroke: st(rgb("#c0c0cc"), 0.6pt))

  let mono = "Courier New"
  let xml = (
    (17, [\<launch>], rgb("#1f1f1f")),
    (38, [\<arg name="use_sim_time" default="true" />], rgb("#1f1f1f")),
    (59, [\<arg name="gui" default="false" />], rgb("#1f1f1f")),
    (80, [\<arg name="headless" default="true" />], rgb("#1f1f1f")),
    (101, [\<arg name="world_name" default="\$(find robot_manip)/worlds/jackal_maze.world" />], rgb("#1f1f1f")),
    (143, [\<!-- Launch Gazebo with the specified world -->], rgb("#3a7a3a")),
    (164, [\<include file="\$(find gazebo_ros)/launch/empty_world.launch">], rgb("#1f1f1f")),
    (185, [\<arg name="debug" value="0" />], rgb("#1f1f1f")),
    (206, [\<arg name="gui" value="\$(arg gui)" />], rgb("#1f1f1f")),
    (227, [\<arg name="use_sim_time" value="\$(arg use_sim_time)" />], rgb("#1f1f1f")),
    (248, [\<arg name="headless" value="\$(arg headless)" />], rgb("#1f1f1f")),
    (269, [\<arg name="world_name" value="\$(arg world_name)" />], rgb("#1f1f1f")),
    (290, [\</include>], rgb("#1f1f1f")),
    (332, [\<!-- Spawn Jackal -->], rgb("#3a7a3a")),
    (353, [\<include file="\$(find robot_manip)/launch/include/spawn_jackal.launch" >], rgb("#1f1f1f")),
    (374, [\<arg name="init_pose" value="-x 2.0 -y -4.0 -z 1.0" />], rgb("#1f1f1f")),
    (395, [\<arg name="use_state_estimation" value="false" />], rgb("#1f1f1f")),
    (416, [\<arg name="control_config" value="\$(find robot_manip)/config/jackal_control_tf.yaml" />], rgb("#1f1f1f")),
    (437, [\</include>], rgb("#1f1f1f")),
    (479, [\</launch>], rgb("#1f1f1f")),
  )
  for (y, body, col) in xml {
    draw.content(P(42, y), anchor: "north-west", text(size: 6.2pt, fill: col, font: mono, body))
  }
  // 语法高亮：给标签名/属性名/字符串补色块（简化：关键属性与字符串用彩色小覆盖——此处保留主体黑）
  // 行号栏与滚动条分隔
  rect(866, 0, 870, 498, fill: rgb("#e4e4ea"))

  // ---------- 右栏：Python 代码（浅绿底） ----------
  rect(882, 0, 1358, 498, fill: rgb("#d6e8c8"))
  let py = (
    (16, [from launch import LaunchDescription], rgb("#1f3a1f")),
    (34, [from launch_ros.actions import Node], rgb("#1f3a1f")),
    (70, [def generate_launch_description():], rgb("#1f3a1f")),
    (88, [    return LaunchDescription([])], rgb("#1f3a1f")),
    (106, [        Node(], rgb("#1f3a1f")),
    (124, [            package='turtlebot3',], rgb("#1f3a1f")),
    (142, [            namespace='turtlebot1',], rgb("#1f3a1f")),
    (160, [            executable='turtlebot3_node',], rgb("#1f3a1f")),
    (178, [            name='sim'], rgb("#1f3a1f")),
    (196, [        ),], rgb("#1f3a1f")),
    (214, [        Node(], rgb("#1f3a1f")),
    (232, [            package='turtlebot3',], rgb("#1f3a1f")),
    (250, [            namespace='turtlebot2',], rgb("#1f3a1f")),
    (268, [            executable='turtlebot3_node',], rgb("#1f3a1f")),
    (286, [            name='sim'], rgb("#1f3a1f")),
    (304, [        ),], rgb("#1f3a1f")),
    (322, [        Node(], rgb("#1f3a1f")),
    (340, [            package='turtlebot3',], rgb("#1f3a1f")),
    (358, [            executable='mimic',], rgb("#1f3a1f")),
    (376, [            name='mimic',], rgb("#1f3a1f")),
    (394, [            remappings=\[\]], rgb("#1f3a1f")),
    (412, [                ('/input/pose', '/turtlebot1/turtle1/pose'),], rgb("#1f3a1f")),
    (430, [                ('/output/cmd_vel', '/turtlebot2/turtle1/cmd_vel'),], rgb("#1f3a1f")),
    (448, [            \]], rgb("#1f3a1f")),
    (466, [        )], rgb("#1f3a1f")),
    (484, [    \]], rgb("#1f3a1f")),
  )
  for (y, body, col) in py {
    draw.content(P(894, y), anchor: "north-west", text(size: 6.2pt, fill: col, font: mono, body))
  }
})
