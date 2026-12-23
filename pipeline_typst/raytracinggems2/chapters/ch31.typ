// 第 31 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(31, [用薄透镜模型实现移轴渲染])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Andrew Kensler Amazon,前 Pixar Animation Studios
]
Andrew Kensler Amazon,前 Pixar Animation Studios

#heading(level: 2)[摘要]
移轴镜头是光轴可偏离胶片\/图像传感器中心的镜头,通过旋转实现倾斜(移倾)或平移实现平移。本章回顾光线追踪中的经典薄透镜相机模型(介于简单针孔与复杂镜头系统之间),然后扩展以模拟移轴镜头,并展示如何求解镜头位置以实现任意焦平面。

#heading(level: 2)[31.1　引言]
倾斜镜头常具有很浅的景深,流行用于制造微缩感(图 31-1a)。常用高斯模糊梯度遮罩伪造这种效果,但真实效果可以更细腻有趣;真实与伪造例子见 https:\/\/www.reddit.com\/r\/tiltshift\/。

#note([强调右侧建筑立面;与标准镜头不同,沿街各距离立面都清晰合焦。])
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 31-2　]
另一方面,可偏心的平移镜头可校正透视畸变(楔形失真),并在一、二、三点透视间切换;这些能力常结合为移轴镜头(图 31-1b),早期可在镜头与胶片位于柔性皮腔两端的 view camera 中看到(见 Merklinger \[2\])。摄影综述见第 1 章。31.2 节介绍传统薄透镜模型(由 Potmesil 与 Chakravarty \[3\] 引入计算机图形学,Cook 等 \[1\] 引入光线追踪);31.3 节加入镜头平移;31.4 节改为倾斜镜头;直接控制很棘手,故 31.5 节求解实现任意焦平面的镜头与传感器位置;31.6 节展示更多示例及有趣结果。

#heading(level: 2)[31.2　薄透镜模型]
本章假设一切在相机空间,+bz 沿视线方向,镜头中心在原点。示例代码为左手系 Y 向上相机坐标。镜头前方某距离处的对象点 P 希望成像到镜头后传感器上的 P′;孔径限制穿过镜头的光锥。焦距 f 与镜头、物面、像面上点的垂直距离由高斯薄透镜方程关联:
#eqn("31.1", [ $ frac(1, f) = frac(1, p) + frac(1, p') $ ])
其中 p 为镜头到物距,p′ 为镜头到像面距离。也可反解,焦点所在传感器位置应为:
#eqn("31.2", [ $ p' = frac(p f, p - f) $ ])

#fig([图 31-2], [薄透镜模型的几何。], image("../figures/zh_ch31_fig02.png", width: 11.98cm))
注意符号:对成实像的透镜,f 与两距离为正,而镜头后点的 z 坐标为负。物点不在焦平面则会聚焦到像面外;圆孔径在传感器上形成孔径的像,称为弥散圆;可接受弥散圆大小决定焦平面附近的近、远清晰界限,两界限间距即景深(图 31-3)。这些界限也形成平面。标准镜头下像面、镜头面、焦平面及近远焦面都平行。薄透镜模型还假设物像间光线经薄透镜中心不偏折,故相机空间中两点坐标由简单比例因子关联。渲染时先选所需焦平面的焦距作为式 31.2 的 p,以 s=p′ 为镜头中心到像面距离;对每像素取传感器上位置 P′(P′z=–s),映射到焦平面上聚焦点

#fig([图 31-3], [散焦与弥散圆。物体成像于传感器后方,故其在传感器上形成一小光斑。], image("../figures/zh_ch31_fig03.png", width: 11.98cm))
P(比例因子为常数):
#eqn("31.3", [ $ P = P' frac(f, f - s) $ ])
然后从镜头孔径内随机采样的点 O 向该点方向 bd 投射射线(图 31-4)。下面 GLSL ES(WebGL)示例输入屏幕坐标(短边归一化到 [–1,1])与一对随机数。传感器尺寸即短边尺寸,因此视场角隐含于传感器尺寸、焦距与物距;虽可指定视场反推传感器尺寸,但物理相机传感器尺寸固定,调焦会改变视场角(即 focus breathing,此处已建模)。随机数应在 [0,1]² 均匀分布,理想用拟蒙特卡洛加速收敛。示例用其均匀采样圆盘作为镜头位置,得到完全平整的圆形散景;也可采样多边形、非均匀分布或含圆光圈叶片、灰尘、划痕的密度图,分布选择直接决定散景外观。

#fig([图 31-4], [对镜头采样。射线从镜头上随机点到传感器像素投影到焦平面的位置。], image("../figures/zh_ch31_fig04.png", width: 11.98cm))

```
    void thin_lens(vec2 screen, vec2 random,
               out vec3 ray_origin, out vec3 ray_direction)
    {
       // f : focal_length p : focal_distance
       // n : f_stop P : focused
       // s : image_plane O : ray_origin
       // P' : sensor d : ray_direction

       // Lens values (precomputable)
       float aperture = focal_length / f_stop;
       // Image plane values (precomputable)
       float image_plane = focal_distance * focal_length /
          (focal_distance - focal_length);

       // Image plane values (render-time)
       vec3 sensor = vec3(screen * 0.5 * sensor_size , -image_plane);
       // Lens values (render-time)
       float theta = 6.28318531 * random.x;
       float r = aperture * sqrt(random.y);
       vec3 lens = vec3(cos(theta) * r, sin(theta) * r, 0.0);
       // Focal plane values (render-time)
       vec3 focused = sensor * focal_length /
          (focal_length - image_plane);

       ray_origin = lens;
       ray_direction = normalize(focused - lens);
    }
```
#fig([图 31-5], [为镜头平移而平移传感器。移到图像中心的点 M 不必在焦平面上。], image("../figures/zh_ch31_fig05.png", width: 11.98cm))
#heading(level: 2)[31.3　镜头平移]
加入镜头平移后,传感器中心不再与镜头中心对齐;可视为镜头在镜头面内平移,但更简单的是保持镜头在相机空间原点,平移像面内的传感器(图 31-5):在把像素 P′ 映射到 P 前,只对其 x、y 坐标(不改 z)加平移量。若希望点 M 移到图像中心,可将其经镜头中心投影到像面的 M′,(M′x,M′y,0) 即所需平移:
#eqn("31.4", [ $ M' = M frac(-s, M_z) $ ])
此效果常用于建筑摄影:从街面高度拍摄想看到更高处时,直视前方(图 31-6a)竖直元素线条平行;仅向上转相机会产生透视缩短,使竖线汇聚(图 31-6b,楔形效果)。可以保持视线水平,把传感器相对镜头下移;等价于渲染更宽视场的更大图像再把偏心区域裁回原尺寸(图 31-6c),既能看到更高处,竖线仍保持垂直(图 31-6d),校正透视畸变。水平方向同样可行:图 31-7a 相机在街道中心但右转以免裁掉广告牌;也可保持相机直指街道并把传感器左移,拍到更多右侧场景且水平线平行(图 31-7b)。

#fig([图 31-6], [向上看:(a) 原图直视前方;(b) 向上转相机后竖线不再平行;(c) 更大图像视角更宽;(d) 镜头平移同时保持竖线平行。], image("../figures/zh_ch31_fig06.png", width: 11.98cm))

#fig([图 31-7], [向侧面看。(a) 向右转;(b) 向右平移。], image("../figures/zh_ch31_fig07.png", width: 11.98cm))
平移还能把第一视图的两点透视简化为第二视图的经典单点透视:所有汇聚线汇于一点(可偏心)。谨慎平移也可把三点透视降为两点透视并保持主体构图。view camera 术语中,垂直平移称"rise"\/"fall",水平平移称"shift"\/"cross"。

#heading(level: 2)[31.4　镜头倾斜]
考虑倾斜镜头:view camera 中水平称"swing",垂直称"tilt",二者可组合,数学稍复杂。保持镜头中心在原点,但镜头面现在对齐单位法向 bt。

薄透镜公式关联镜头面到物点与像点的垂直距离,故要用点到 bt 的标量投影(注意符号)计算距离。于是传感器像素位置 P′ 到焦平面点 P 的映射仍为比例关系(如式 31.3),但比例不再恒定:

#eqn("31.5", [ $ P = P' frac(f, f + P' dot bold(t)) $ ])

#fig([图 31-8], [倾斜镜头的几何。], image("../figures/zh_ch31_fig08.png", width: 11.98cm))
在镜头上采样射线起点 O 稍复杂,需要在相机空间中围绕倾斜方向 bt 构建正交基;射线方向基本同前。但镜头倾斜后平面间距变化,焦平面与镜头面可能相交,部分传感器点会映射到镜头面后方;当 bt·P\<0 时为虚像,射线从镜头后方向外发散,须翻转 bd 使其向前进入场景。倾斜镜头光学有有趣推论:Scheimpflug 原理指出,当像面、镜头面与焦平面不平行时,它们形成一个交于公共线的平面束,公共线称 Scheimpflug 线(图 31-9);景深则成为从第二条线(铰链线)发出的楔形。传感器靠近或远离镜头时,焦平面绕铰链线转动,形成次级平面束。

#heading(level: 2)[31.5　控制倾斜]
因此焦平面几乎可放在任意位置,但直接控制镜头倾斜来做到很棘手,摄影师常靠繁琐试错。数字世界中可做得更好:设三点 A、B、C 定义希望聚焦的平面(图 31-10),单位法向 bn,如何求解镜头倾斜 bt 与镜头中心到像面距离 s?已知 A、B 必须聚焦到镜头后同一 z 坐标,由式 31.5 得
#eqn("31.6", [ $ s = frac(f, A dot bold(t) - f) A_z = frac(f, B dot bold(t) - f) B_z $ ])
取右边等式交叉相乘展开整理得
#eqn("31.7", [ $ (A_z B_x - A_x B_z) t_x + (A_z B_y - A_y B_z) t_y = (A_z - B_z) f $ ])
又由 Scheimpflug 原理,像面、焦平面与镜头面交于一线,可表示为
#eqn("31.8", [ $ bold(b)_z dot (bold(n) times bold(t)) = 0 $ ])
展开得 $t_y = t_x n_y / n_x$（31.9）。代入式 31.7 可解 $t_x$,再求其余分量;因假设 bt 为单位长度,$t_z$ 由单位向量约束确定。完整解:
#eqn("31.10", [ $ t_x = frac((A_z - B_z) f, A_z B_x - B_z A_x + (A_z B_y - B_z A_y) n_y / n_x) $ ])
#eqn("31.11", [ $ t_y = t_x n_y / n_x $ ])
#eqn("31.12", [ $ t_z = sqrt(1 - t_x^2 - t_y^2) $ ])
#eqn("31.13", [ $ s = frac(f A_z, A dot bold(t) - f) $ ])
某些焦平面下 $|n_x|$ 可能很小甚至为零,为避免除零或精度问题,若 $|n_x| < |n_y|$ 可对称交换 x、y;若 $n_x = n_y = 0$,则焦平面与像面、镜头面平行,无需倾斜,置 $t_x = t_y = 0$ 再算 $t_z$、$s$ 即退化为标准薄透镜模型。结合平移与倾斜扩展及求解,完整的移轴模型实现如下:

#fig([图 31-9], [Scheimpflug 原理与铰链线。像面、镜头面与焦平面交于公共线(此处垂直于页面);铰链线也垂直于页面。], image("../figures/zh_ch31_fig09.png", width: 11.98cm))
#fig([图 31-10], [控制镜头倾斜。用 A、B、C 定义所需焦平面;画出垂直于页面的 Scheimpflug 线时,三点在二维投影中共线。], image("../figures/zh_ch31_fig10.png", width: 11.98cm))


```
  void tilt_shift(vec2 screen, vec2 random,
              out vec3 ray_origin, out vec3 ray_direction)
  {
     // n : normal A : focus_a
     // t : tilt B : focus_b
     // M : middle C : focus_c
     // M' : shift

     // Focal plane values (precomputable)
     vec3 normal = normalize(cross(focus_b - focus_a,
                            focus_c - focus_a));
     // Lens values (precomputable)
     vec3 tilt = vec3(0.0);
     if (abs(normal.x) > abs(normal.y))
     {
        tilt.x = (focus_a.z - focus_b.z) * focal_length /
           (focus_a.z * focus_b.x - focus_b.z * focus_a.x +
            (focus_a.z * focus_b.y - focus_b.z * focus_a.y) *
            normal.y / normal.x);
        tilt.y = tilt.x * normal.y / normal.x;
     }
     else if (abs(normal.y) > 0.0)
     {
        tilt.y = (focus_a.z - focus_b.z) * focal_length /
           (focus_a.z * focus_b.y - focus_b.z * focus_a.y +
            (focus_a.z * focus_b.x - focus_b.z * focus_a.x) *
            normal.x / normal.y);
        tilt.x = tilt.y * normal.x / normal.y;
     }
     tilt.z = sqrt(1.0 - tilt.x * tilt.x - tilt.y * tilt.y);
     vec3 basis_u = normalize(cross(tilt,
        abs(tilt.x) > abs(tilt.y) ? vec3(0.0, 1.0, 0.0)
                            : vec3(1.0, 0.0, 0.0)));
     vec3 basis_v = cross(tilt, basis_u);
     float aperture = focal_length / f_stop;
     // Image plane values (precomputable)
     float image_plane = focus_a.z * focal_length /
        (dot(focus_a, tilt) - focal_length);
     vec2 shift = middle.xy / middle.z * -image_plane;

     // Image plane values (render-time)
     vec3 sensor = vec3(screen * 0.5 * sensor_size + shift,
                    -image_plane);
```
#fig([图 31-11], [焦点对齐穿过球心的平面。(a) 未显示焦平面;(b) 黄色高亮焦平面。], image("../figures/zh_ch31_fig11.png", width: 11.98cm))
```
       // Lens values (render-time)
       float theta = 6.28318531 * random.x;
       float r = 0.5 * aperture * sqrt(random.y);
       vec3 lens = (cos(theta) * basis_u +
                sin(theta) * basis_v) * r;
       // Focal plane values (render-time)
       vec3 focused = sensor * focal_length /
          (focal_length + dot(sensor, tilt));
       float flip = sign(dot(tilt, focused));

       ray_origin = lens;
       ray_direction = flip * normalize(focused - lens);
    }
```
#heading(level: 2)[31.6　结果]
图 31-11 展示倾斜镜头测试场景,用三球球心作为三点求解镜头方向与传感器距离;三球虽距相机不同,均完美合焦;焦平面与盒子相交,在网格纹理上沿对角线呈现清晰外观。虽场景简单,散焦已比简单梯度模糊视觉复杂得多。计算机每帧求解倾斜后可轻松做动画:例如让任意三个主体移动时保持合焦,其余场景虚化;或保持焦平面在世界空间固定而移动相机。移轴渲染可能性很多。

#fig([图 31-12], [散景。(a) 标准薄透镜聚焦蓝球时的圆形散景;(b) 倾斜镜头聚焦三球时的椭圆散景。], image("../figures/zh_ch31_fig12.png", width: 11.98cm))
另一个有趣效果与散景有关:图 31-12a 与上例类似,但盒子网格纹理换成很小亮点,用标准薄透镜聚焦中距离蓝球,周围亮点为通常的圆形散景;若采用前面穿过三球球心的倾斜,部分散景会拉长成椭圆(图 31-12b)。直观上,从各亮点经镜头的光锥看,图像传感器现以斜角切割,故散景形成圆锥曲线。本章移轴模型已纳入 Pixar RenderMan 的生产相机投影插件;本章渲染图均由 RenderMan 生成,包含 $thin_("lens")()$ 与 $"tilt"_("shift")()$ 示例代码并重现图 31-11a、31-12 场景的完整演示见 Shadertoy https:\/\/www.shadertoy.com\/view\/tlcBzN 与本书源码网站。

#heading(level: 2)[致谢]
感谢 Pixar RenderMan 团队支持本工作(在作者加入 Amazon 前完成);城市场景使用 Mike Judge 的 "Mini Mike's Metro Minis" 素材,CC BY 4.0 许可。

#heading(level: 2)[参考文献]
#refentry("[1]", [Cook, R. L., Porter, T., and Carpenter, L. Distributed ray tracing. SIGGRAPH Computer Graphics, 18(3):137–145, 1984.])
#refentry("[2]", [Merklinger, H. M. Focusing the View Camera. v. 1.6.1 first internet edition, 2010. http:\/\/www.trenholm.org\/hmmerk\/FVC161.pdf.])
#refentry("[3]", [Potmesil, M. and Chakravarty, I. A lens and aperture camera model for synthetic image generation. SIGGRAPH Computer Graphics, 15(3):297–305, 1981.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
第五部分 求交

#heading(level: 2)[第五部分 求交]
通过追踪理想射线确定物体在投影面上的位置,著名地归功于 16 世纪画家 Albrecht Dürer,比计算机器构想早数百年。即便在三维计算机图形学中,光线追踪也很早出现:Arthur Appel 关于三维物体视觉仿真的论文可追溯到 1968 年。如今射线\/物体求交数学已研究透彻,但不断增长的处理能力与实用的硬件加速实时光线追踪提供了新语境,邀请我们重新审视现有算法并发明推动模拟三维世界复杂度更进一步的新算法。本部分兼顾两类:第 32 章《用洛伦兹变换实现快速鲁棒的射线\/OBB 求交》与第 33 章《复杂分形的实时渲染》是讲解两类重要射线\/物体求交理论与实践的教程;第 34 章《提高求交程序中的数值精度》描述提高射线\/图元求交数值稳定性的广泛适用技术,技术不新但文献描述不足、许多从业者不了解;第 35 章《Blobby 的光线追踪》提出一种求交广泛使用的隐式曲面类的新方法,利用其局部支撑推导区间以高效剔除求交计算;第 36 章《弯曲射线遍历》介绍梯度场断层成像思想,并给出追踪穿过空间变化折射率体积的实用算法,可用于可视化及从采集数据重建可压缩流。

第 37 章《小体素场景的光线追踪》比较在提供硬件加速光线追踪的 GPU 上实现体素遍历的不同方式的内存与性能需求。

Angelo Pesce

