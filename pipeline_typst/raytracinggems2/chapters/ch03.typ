// 第 3 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(3, [必备的光线生成着色器])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Morgan McGuire、Zander Majercik　NVIDIA
]
#heading(level: 2)[摘要]
任何光线追踪程序中最基础的一步，是产生光线本身的光线生成（“raygen”）程序。本章介绍七种每个工具箱都应当具备的基本投影，并为每一种给出参数化的 raygen 着色器代码。

#heading(level: 2)[3.1　引言]
我们介绍的这些光线生成投影既可用作相机的主光线（又称视图光线或眼睛光线），也可用于光探针计算与光子发射。其中许多投影此前并没有以方便、即插即用的 raygen 形式提供，而是以图像空间变换或光栅化管线顶点程序的形式发表。我们将讨论以下基本投影：；针孔（透视）：标准\/直线\/平面透视投影。；薄透镜：用于产生相机内景深的高斯透镜模型。；广义 Panini：对超宽显示优于针孔投影。；鱼眼：针孔投影的传统宽视场形式。；微透镜阵列：光场平板参数化，即鱼眼网格。；八面体：适用于反射探针。；立方体贴图：包含纹素到光线与光线到纹素两种变换。；正交（平行）：适用于科学与工程可视化。；斐波那契均匀球面：适用于环境光遮蔽与辐射度计算。

对每种投影，我们都提供着色器代码、一张把该投影应用于三维场景的图像，以及何时使用该投影的讨论。我们还给出了使用 Halton 序列进行超采样的亚像素偏移代码。首先讨论共享的相机到世界变换，并用图示给出光线生成模型与参数。本章全部代码均放入公有领域，可无限制使用。

#heading(level: 2)[3.2　相机光线]
#heading(level: 3)[3.2.1　相机空间]
为简单起见，我们把光线的原点空间称为数学相机空间，并设想存在一个带有图像平面的观察者。现实中未必有相机——例如渲染光探针时。本章着色器在相机空间中生成光线，约定 x̂ 向右、ŷ 向上、ẑ 指向观察者。由于光线追踪加速结构通常在世界空间中构建，追踪前必须把这些光线从相机空间变换到世界空间。我们在此给出这一通用变换代码，本章其余部分各光线生成着色器都省略它。设光线定义为：

```
  #ifndef GLSL // For HLSL, OptiX, and CUDA
  # define vec3 float3
  # define mat4x3 float4x3
  # define mat3x3 float3x3
  #endif

  struct Ray {
     vec3 pos; // Origin
     float min; // Distance at which intersection testing starts
     vec3 dir; // Direction (normalized)
     float max; // Distance at which intersection testing ends
  };
```
我们把距离与 vec3 类型交错排列，因为处理大量光线或把光线存入缓冲区时，这样能获得更好的内存 4 向量对齐。相机朝向有多种参数化方式，但我们总假定相机各轴正交归一，相机本身没有被剪切或拉伸。

当相机朝向（即相机到世界变换）由 mat3x3 旋转矩阵 cameraRotation（其各列为相机空间坐标轴）和 vec3 投影中心 #h(0pt, weak: true);cameraTranslation#h(0pt, weak: true); 描述时，相机到世界变换为：

```
    worldRay.dir = matmul(cameraRotation , cameraRay.dir);
    worldRay.pos = cameraTranslation + cameraRay.pos;
```
若相机朝向被打包进单个 mat4x3 矩阵 cameraToWorld，则变换为：

```
    worldRay.dir = matmul(mat3x3(cameraToWorld), cameraRay.dir);
    worldRay.pos = cameraToWorld[3] + cameraRay.pos;
```
最后，当相机由 mat4x3 世界到相机矩阵描述时，变换为：

```
    worldRay.dir = matmul(cameraRay.dir, mat3x3(worldToCamera));
    worldRay.pos = worldToCamera[3] + cameraRay.pos;
```
注意我们遵循 OpenGL 的列主序命名约定：mat4x3 表示“4 列 3 行”。

#heading(level: 3)[3.2.2　近平面与远平面]
光栅化通常需要近 z 裁剪平面；替代方案是极其小心地处理 z = 0 处的奇点，而许多引擎并未为此做好准备。光栅化通常也使用远 z 裁剪平面，尽管数学上远平面并非必需。事实上，当投影矩阵取远平面趋于无穷的极限时，深度缓冲对附近表面反而能获得更好的精度 \[2\]。不过，有限远裁剪平面对于限制可见图元数量非常有用；尤其光栅化的耗时与图元数成线性关系，这是重要的性能优化。数学上光线追踪并不需要近或远裁剪平面，去掉它们实现更简单。但引入它们有几个理由：光线追踪性能通常随光线长度增加而下降，直到光线离开场景包围盒；把光线追踪与光栅化集成到同一管线时，光线追踪结果应与光栅化管线的近远裁剪一致；最后，当物体非常靠近相机时可能变得任意大并使观察者困惑——真实相机不能无限靠近物体，因为相机本身占据空间，这通常由图形系统的物理或 UI 部分解决。

当这些处理过于简单或失效时，裁剪近处物体有时有助于避免其填满屏幕；在工程或调试语境中，裁剪近处物体也便于窥视其内部。当然，有时不裁剪近处物体也有用，例如防止玩家在游戏中穿墙作弊。需要裁剪时，最佳实现方式是修改 ray.min 和 ray.max，而不是移动光线原点；这能保持精度，且光线遍历与求交硬件已经考虑了这些值。对于球面投影、八面体投影以及某些立方体贴图，裁剪“平面”通常是球面，此时令：

```
  ray.min = abs(zNear);
  ray.max = abs(zFar);
```
我们取绝对值，是因为图形系统对裁剪平面参数的正负号约定不同；此处数值必须非负。对其它投影及某些立方体贴图情形，裁剪针对平面进行。但由于光线通常不沿相机空间 ẑ 轴，每条光线的裁剪距离不同，并不等于裁剪平面深度。光线接近裁剪平面的速率是 rayDir 与相机空间 ẑ 轴点积的倒数，而该点积正是方向的 z 分量：

```
  ray.min = abs(zNear) / ray.dir.z;
  ray.max = abs(zFar) / ray.dir.z;
```
不需要裁剪时，只需将近平面设为 0、远平面设为无穷大：

```
  #ifdef GLSL
     // Positive infinity IEEE 754 float32
     const INFINITY = uintBitsToFloat(0x7F800000);
  #elif HLSL
     const INFINITY = asfloat(0x7F800000);
  #else // CUDA/OptiX
  # include <cmath>
  #endif

  ray.min = 0.f;
  ray.max = INFINITY;
```
我们用无穷大的位模式表示来规避 GLSL 与 HLSL 没有标准化无穷大或最大浮点字面量的限制……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-1　Listing 3-1. DirectX MSAA 亚像素偏移，像素中心为 (0.5, 0.5)。（引自 \[10\]。）]
```
    const vec3 s1[] = {{0.5f, 0.5f}};
    const vec3 s2[] = {{0.25f, 0.25f}, {0.75f, 0.75f}};
    const vec3 s4[] = {{0.375f, 0.125f}, {0.875f, 0.375f},
                   {0.625f, 0.875f}, {0.125f, 0.625f}};
    const vec3 s8[] = {{0.5625f, 0.6875f}, {0.4375f, 0.3125f},
                   {0.8125f, 0.4375f}, {0.3125f, 0.8125f},
                   {0.1875f, 0.1875f}, {0.0625f, 0.5625f},
                   {0.6875f, 0.0625}, {0.9375f, 0.9375f}};
    const vec3 s16[] = {{0.5625f, 0.4375f}, {0.4375f, 0.6875f},
                   {0.3125f, 0.375f}, {0.75f, 0.5625f},
                   {0.1875f, 0.625f}, {0.625f, 0.1875f},
                   {0.1875f, 0.3125f}, {0.6875f, 0.8125f},
                   {0.375f, 0.125f}, {0.5f, 0.9375f},
                   {0.25f, 0.875f}, {0.125f, 0.25f},
                   {0.0f, 0.5f}, {0.9375f, 0.75f},
                   {0.875f, 0.0625f}, {0.0625f, 0.0f}};
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-1　Listing 3-1. 生成任意数量低差异……]
```

```
……字面量\/常量，不过厂商支持如 1.\#INF 等扩展。对 OpenGL 4.1 及以上版本，除以零也会生成符号正确的无穷大。

#heading(level: 3)[3.2.3　超采样]
对每个像素或纹素的多条光线贡献取平均，可以降低混叠伪影。这正是光栅化下多重采样抗锯齿（MSAA）\[4\] 与时间抗锯齿（TAA）\[12\] 采用的策略。对光线追踪而言，光线必须在图像空间中偏移，这会改变其方向而不改变原点（正交相机相反）。要对每条光线施加亚像素偏移，只需在计算光线前修改其浮点像素坐标。偏移可手工选择，也可按数学模式生成。每像素 1、2、4、8、16 个采样的标准 DirectX MSAA 子采样模式见……

……亚像素偏移的通用生成模式是清单 3-2 中的 2,3 Halton 序列。由于计算耗时为样本数 N 的 O(N log N)，应当按所需样本数在 CPU 上预先计算，然后传入光线生成着色器。

#heading(level: 3)[3.2.4　视图相机]
如今的消费级现实相机都把图像平面垂直于视图轴放置。职业摄影师也可能使用视图相机，它具有……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-2　Listing 3-2. 生成 N 个 Halton 样本的 C 代码。]
```
  void generateHaltonSequence(int N, int b, float sequence[]) {
     int n = 0, d = 1;
     for (int i = 0; i < N; ++i){
        int x = d - n;
        if (x == 1) {
           n = 1;
           d *= b;
        } else {
           y = d / b;
           while (x <= y) {
              y /= b;
           }
           n = (b + 1) * y - x;
        }
        sequence[i] = (float)n / (float)d;
     }
  }

  void generateSubpixelOffsets(int N, Vector2 offset[]) {

     float xOffset[N];
     float yOffset[N];

     generateHaltonSequence(N, 2, XOffset);
     generateHaltonSequence(N, 3, YOffset);

     for (int i = 0; i < N; ++i) {
        offset[i].x = XOffset[i] - 0.5f;
        offset[i].y = YOffset[i] - 0.5f;
     }
  }
```
……相对视图轴与投影中心旋转、平移图像平面的额外自由度 \[8\]。这种物理设计曾经更常见，也是老式大画幅相机采用手风琴褶皱皮腔镜头的原因。视图相机可实现变形透视投影以及移轴\/倾角对焦。如今这些效果常在数字后期处理中模拟；光线追踪器可通过修改光线生成着色器在相机内生成这些效果。由于并不常见，这里不详细展开变换，但总体思路很简单：在计算从投影中心到虚拟像素的光线之前，先变换三维相机空间中的虚拟像素采样位置。

#heading(level: 3)[3.2.5　参数]
为减小各代码清单篇幅，清单 3-3 把所有投影的全部参数作为全局变量给出。在多数情况下，某些……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-3　Listing 3-3. 本章后续清单使用的全局参数。]
```
    // Edge-to-edge field of view, in radians
    float cameraFOVAngle;

    // 0 = cameraFOV is the horizontal FOV
    // 1 = vertical
    // 2 = diagonal (only used for fisheye lens)
    int cameraFOVDirection;

    // Integers stored as floats to avoid conversion
    vec2 imageSize;

    // Center of projection from cylinder to plane,
    // can be any positive number
    float paniniDistance;

    // 0-1 value to force straightening of horizontal lines
    // (0 = no straightening , 1 = full straightening)
    float paniniVerticalCompression;

    // Scalar field of view in m, used for orthographic projection
    float cameraFovDistance;

    // Lens focal length in meters,
    // would be measured in millimeters for a physical camera
    float lensFocalLength;

    // Ratio of focal length to aperture diameter
    float fStop;

    // Distance from the image plane to the lens
    // The camera is modeled at the center of the lens.
    float imagePlaneDistance;
```
……参数表达式（如视场角的正切）可在着色器外的宿主端预先计算，以避免逐条光线的昂贵运算。这里给出直白的着色器以便推导清晰，并请实现者自行识别这些优化机会。

#heading(level: 2)[3.3　针孔透视]
针孔透视投影模拟具有针孔光圈（即半径趋近于零）的相机。它是光栅化图形常用的直线透视投影，也是艺术家绘制小视场透视草图时使用的投影（见图 3-1）。艺术家所说的“多点”透视（如一点透视、两点透视）只是手工执行针孔投影的技法，对投影本身并无数学意义。……

#fig([图 3-1], [针孔透视投影的俯视标注图（150° 视场）。注意视场极边缘处显著的角向畸变。], image("../figures/ch03_fig01.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 3-2　它适用于精确匹配光栅化管线。注意……]
透视中的“点”是若干三维平行线在图像平面上汇聚的位置，这样的点总是有无穷多个。艺术家只标出少数几个，是因为它们是其构图中的主导线条——例如建筑或道路边缘。成像并不需要透镜，光圈即可成像；当光圈是针孔时，图像清晰。但通过的光量也很少，使真实针孔相机图像非常暗淡（且噪声大）。使用这类相机时，摄影师必须以很长的曝光时间补偿，进而需要静止场景以减小运动模糊。在计算机图形学中，我们可以独立于曝光时间和光圈大小缩放图像强度，因此计算机图形学针孔相机可以生成处处完美对焦、明亮且无光子噪声的图像。对实体相机而言，这类图像变换则更微妙（见第 1 章）。清单 3-4 给出针孔投影，它生成的图像如……

-pixel.y 用于修正屏幕空间上下颠倒的问题（屏幕空间是从左下到右上，而非左上到右下）。针孔投影保持直线，并使沿视图轴等距离的物体按相同比例缩放。当实体显示器是平的且精确匹配虚拟显示参数（包括观察者位置）时，针孔投影对直视前方的眼睛给出正确投影，让观察者把显示器视为通向虚拟世界的窗口——只是没有景深散焦和立体视觉。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-4　Listing 3-4. 针孔透视投影。]
```
    // Pixel is the integer position >= 0 and < imageSize.
    Ray generatePinholeRay(vec2 pixel) {
       float tanHalfAngle = tan(cameraFovAngle / 2.f);
       float aspectScale = (cameraFovDirection == 0) ? imageSize.x : imageSize.
          y;
       vec3 direction = normalize(vec3(vec2(pixel.x, -pixel.y) * tanHalfAngle /
           aspectScale , -1));
       return Ray(vec3(0.f), direction, 0.f, INFINITY);
    }
```
#fig([图 3-2], [针孔透视投影示例。], image("../figures/ch03_fig02.png", width: 11.98cm))
当观察者视线偏离显示中心或头部离开投影中心时，投影与他们把显示器当作窗口时所见的画面不一致。由于人类视觉系统具有适应性，多数人通常注意不到这种不一致，不仅能理解场景，还仍觉得舒适。所有二维艺术与计算机图形一直依赖这一点。我们可以改变参数，例如呈现比显示器实际张角更宽的视场，图像仍然可接受。然而若视场非常宽或为曲面，为居中眼睛营造窗口效果所需的畸变，会让非居中眼睛觉得难以接受。对于超过约 110° 的视场，如 32:9 超宽显示器、曲面显示器、IMAX 影院、投影穹顶等，其他投影可能更有助于减轻轻微晕动感与周边形状畸变。对大视场而言，令人不适的畸变表现为：屏幕中心物体很小、边缘物体严重倾斜，且相机旋转时两区域之间的形状与尺寸变化很快。针孔投影本质上……

……也受限于小于 180° 的视场，因为达到该范围需要无限大的屏幕。

#heading(level: 2)[3.4　薄透镜]
真实相机的大光圈能增加可用光量，从而缩短所需曝光时间、减小运动模糊；但它也会使整幅图像散焦，因为光圈形状会与图像卷积，把画面中每个点变成相互重叠、混合的光圈图像。相机中透镜的作用是使到某一深度的所有光线汇聚在图像平面上，使该平面能在图像中清晰对焦。图形专业人士把弥散圆视为图像平面上被认为可接受地对焦的二维区域；在计算机图形学中，这大约是一个像素的区域。所有其他深度的模糊程度各异，并随距该焦平面的距离增加而增大。对焦场是三维区域，对应在二维中产生小于弥散圆模糊的深度。这种散焦是构图上很有价值的美学工具，可用于弱化背景或极前景的构图元素。景深是对焦场的 z 向范围。大景深适合风光摄影，近处与远处元素都大致清晰；浅景深适合人像与对话场景，可把观众注意力引向特定角色。单只薄透镜可对单一光频率和小图像产生数学上理想的焦点，其半径（以 f 档度量）、曲率（以焦距描述，通常以毫米计）以及与图像平面的距离之间的关系决定景深和对焦平面。在真实相机中，单只透镜会产生色差、因校准误差或大视场造成的桶形畸变、相机机身边缘造成的暗角，以及制造不完美带来的其他畸变。图形系统常模拟这些效果，使图像符合我们习惯在摄影或电影中看到的样貌；讽刺的是，相机厂商也正试图尽量减小这些效果。被随口称为“镜头”的现代相机镜头，其实是一个镜筒，内含多片带不同镀膜的透镜，力求模拟单只理想透镜。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-5　Listing 3-5. 透镜相机投影。]
```
    Ray generateThinLensRay(vec2 pixel, vec2 lensOffset) {

       Ray pinholeRay = pinholeRay(pixel);

       float theta = lensOffset.x * 2.f * pi;
       float radius = lensOffset.y;

       float u = cos(theta) * sqrt(radius);
       float v = sin(theta) * sqrt(radius);

       float focusPlane = (imagePlaneDistance * lensFocalLength) / (
          imagePlaneDistance - lensFocalLength);

       vec3 focusPoint = pinholeRay.direction * (focusPlane / dot(pinholeRay.
          direction, vec3(0.f, 0.f, -1.f)));

       float circleOfConfusionRadius = focalLength / (2.f * fStop);

       vec3 origin = vec3(1.f, 0.f, 0.f) * (u * circleOfConfusionRadius) + vec3
          (0.f, 1.f, 0.f) * (v * circleOfConfusionRadius);

       vec3 direction = normalize(focusPoint - origin);

       return Ray(origin, direction, 0.f, INFINITY);
    }
```
#fig([图 3-3], [每像素 128 条光线的薄透镜投影。], image("../figures/ch03_fig03.png", width: 11.98cm))
在图形学中，常见做法是直接建模单只理想透镜，再对图像做后处理以引入所需的瑕疵 \[1\]。理想透镜的标准模型称为高斯薄透镜模型，可用摄影参数或直接描述所需效果的场景指标来参数化。清单 3-5 给出光线生成着色器及两套参数之间的换算。它需要为每条光线在透镜内取一个随机位置。每像素只用一条光线会得到散焦但含噪声的图像；对每像素多条光线取平均……

#fig([图 3-4], [Panini 投影示意。绿线标出相机视角下的视场；橙线标出虚拟 Panini 相机（把圆柱投影回平面）所对应的拉伸视场。长度 M 用于计算……], image("../figures/ch03_fig04.png", width: 12.49cm))
……会得到更平滑的结果。图 3-3 使用每像素 128 条光线渲染，显然比每像素单条光线的对应图像慢。多光线的成本可以通过多种方式摊销，包括从先前帧重投影，或把光线与像素解耦并复用其命中结果。

#heading(level: 2)[3.5　广义 Panini 投影]
水平视场超过 70° 后，针孔投影中的形状畸变就变得明显。对于很宽（如 160°）的视场，屏幕中心物体相对很小，而两侧物体非常大，使观众在两个区域间移动时感到迷惑。对于超宽屏显示上的游戏与漫游，这一点尤其令人不适，因为感兴趣物体往往被压缩在中心，而周边物体的加速运动很分散注意力。18 世纪的艺术家（如 Panini，也拼作 Pannini）在宽视场构图中面临同样问题，并发展出替代投影。广义 Panini 投影 \[11\] 能保持竖直直线，并在整个视场中大致保持形状与水平直线（见图 3-4 与图 3-5）。它对竖直视场边缘附近直线的畸变最大，这些直线会变成大弧线。图 3-6（中）表明，对……而言 Panini 投影的图像看起来比针孔投影畸变更小。

#note([圆柱上待投影点的坐标(见清单 3-6)。])
#fig([图 3-5], [按 Panini 投影生成光线的俯视图。第二种投影是针孔投影，其中心相对相机位置偏移。红线表示该针孔在图像平面上的投影；蓝线表示相机光线……], image("../figures/ch03_fig05.png", width: 11.98cm))
#fig([图 3-6], [150° 宽水平视场下各投影的对比。上：针孔透视。中：d = 1 的 Panini。下：鱼眼。对宽视场漫游与游戏，我们推荐 Panini。注意针孔与 Panini 投影各自具有……], image("../figures/ch03_fig06.png", width: 11.98cm))
#note([相同水平视场(但垂直视场不同)。])
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-6　Listing 3-6. 广义 Panini 投影。]
```
  Ray paniniRay(vec2 pixel) {
     vec2 pixelCenterCoords = vec2(pixel) + vec2(0.5f) - (imageSize / 2.f);
     vec2 hv = (pixelCenterCoords / (imageSize.y / 2.f)) * (cameraFovAngle /
         2.f) *
        (bool(cameraFovOrientation == 0) ? 1.f : (float)resolution.y /
            resolution.x);

     float halfFOV = cameraFovAngle / 2.f;
     float halfPaniniFOV = atan(sin(halfFOV), cos(halfFOV) + paniniDistance);

     hv *= halfPaniniFOV;

     float M = sqrt(1 - square(sin(hvPan.x) * paniniDistance)) +
         paniniDistance * cos(hvPan.x);

     float x = sin(hvPan.x) * M;
     float z = (cos(hvPan.x) * M) - paniniDistance;

     float S = (d + 1) / (d + z);

     float y = lerp(tan(hv.y) * (d + z), tan(hv.y) * z, verticalCompression);

     vec3 direction = normalize(x, y, -z);

     return Ray(vec3(0.f), 0.f, direction, INFINITY);
  }
```
清单 3-6 实现的广义 Panini 投影推导如下：首先，把三维世界投影到围绕相机的单位半径竖直圆柱上；随后把圆柱针孔投影到位于主相机后方一定距离的第二台相机上。我们把这台两台相机间的距离称为 paniniDistance，可取任意非负数。增大该距离会在两种圆柱投影之间插值：0 = 直线圆柱投影，1 = 圆柱立体投影；当 paniniDistance 趋于无穷时，投影趋近于圆柱正交投影。另一个参数施加竖直压缩以拉直水平线，称为 #h(0pt, weak: true);paniniVerticalCompression#h(0pt, weak: true);，取值从 0（不压缩）到 1（完全压缩）。许多摄影软件会把其他全景格式后处理为 Panini 投影，光栅化游戏引擎也会把针孔投影后处理为 Panini。两种情况下缺点都是：图像中心被扩张处会模糊，边缘被压缩处会走样并出现空白区域。相比之下，光栅化管线……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-7　Listing 3-7. 鱼眼投影。]
```
    Ray generateFisheyeRay(vec2 pixel) {
       vec2 clampedHalfFOV = min(cameraFovAngle , pi) / 2.f;
       vec2 angle = (pixel - imageSize / 2.f) * clampedHalfFOV;

       if (cameraFovOrientation == 0) {
          angle = (pixel - imageSize / 2.f) / imageSize.x;
       } else if (cameraFovOrientation == 1) {
          angle = (pixel - imageSize / 2.f) / imageSize.y;
       } else {
          angle = (pixel - imageSize / 2.f) / length(imageSize);
       }

       // Don't generate rays for pixels outside the fisheye
       // (circle and cropped circle only).
       if (length(angle) > 0.5.f * pi) {
          return Ray(vec3(0.f), 0.0f, vec3(0.f), -1);
       }
       vec3 dir = normalize(vec3(sin(angle.x), -sin(angle.y) * cos(angle.x), -
          cos(angle.x) * cos(angle.y)));
       return Ray(vec3(0.f), 0.f, dir, INFINITY);
    }
```
……可以在顶点着色器中执行 Panini 投影，但由于 Panini 投影不保持所有直线，对大三角形会得到错误的边，以及深度、纹理坐标等属性的错误透视插值。直接对 Panini 投影进行光线追踪能避免所有这些问题。

#heading(level: 2)[3.6　鱼眼]
鱼眼投影是把球面投影到切平面。与使像素间距离相等的针孔投影不同，鱼眼投影使角距离相等。它避免极端视场处物体的倾斜，但会引入显著桶形畸变——直线被渲染为向图像中心外弯的曲线。与针孔投影一样，鱼眼投影以视场为参数；除水平和垂直视场外，鱼眼投影还常以对角视场指定，使鱼眼投影即使在大视场下也能完全填满矩形宽高比。鱼眼投影代码见清单 3-7；水平、垂直、对角 180° 视场的图像见图 3-7。

#fig([图 3-7], [上：鱼眼圆（180° 垂直）。中：裁切圆（180° 水平）。], image("../figures/ch03_fig07.png", width: 11.98cm))
#align(center, image("../figures/ch03_eq08.png", width: 4.40cm))
#heading(level: 2)[3.7　微透镜阵列]
微透镜阵列在近眼显示与光场渲染中有许多应用 \[6, 7\]。标准微透镜阵列是一个二维图像阵列，每幅图像视场相同但投影中心不同。投影中心按相对相机原点的偏移计算，以模拟微透镜阵列相机，生成如图 3-8 所示的微透镜图像。如有需要，各个微透镜也可用薄透镜或鱼眼透镜建模。现实中的近眼显示常使用特定透镜或透镜组合来制作微透镜阵列中的每个微透镜。每个微透镜下形成的图像称为基本图像（elemental image）。透镜后方的显示器使用微透镜阵列投影渲染。由于微透镜阵列要求每个微透镜有不同投影中心，光栅化无法……

#fig([图 3-8], [近眼显示中通过微透镜阵列得到的图像。（图引自 Lanman 与 Luebke \[6\]。）], image("../figures/ch03_fig09.png", width: 11.98cm))
#fig([图 3-9], [作为针孔透镜网格模拟的微透镜阵列。], image("../figures/ch03_fig10.png", width: 12.47cm))
……在单次视图中生成正确的基本图像——每个基本图像都必须单独光栅化。直接对基本图像进行光线追踪可以在单个光线生成着色器中轻松完成，还可根据微透镜设置提供自定义投影或光线模式。图 3-9 给出带针孔投影透镜的微透镜阵列。按透镜数量和透镜……参数化的光线生成着色器代码

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-8　Listing 3-8. 带针孔投影透镜的参数化微透镜阵列。]
```
  Ray generateLensletRay(ivec2 pixel, float numLenses, float lensSeparation) {
     vec2 unitCoord = (pixel.xy - imageSize / 2.f) / length(imageSize);
     float2 lensCenter = round(unitCoord * numLenses) / numLenses;
     float2 lensCoord = (unitCoord - lensCenter) * numLenses;
     vec2 angle = (cameraFovAngle / 2.f) * lensCoord;
     vec3 dir = normalize(tan(angle.x), tan(angle.y), -1);
     return Ray(lensCenter * lensSeparation , 0.f, dir, inf);
  }
```
#fig([图 3-10], [把球面分割为八面体并展平到平面的过程。（图引自 Cigolle 等人 \[3\]。）], image("../figures/ch03_fig11.png", width: 12.49cm))
#heading(level: 2)[3.8　八面体投影]
球面到正方形的投影适用于天空穹顶、反射探针与光场探针。此类投影有很多，包括经典的图形球面贴图与立方体贴图。如图 3-10 所示，球面的八面体映射 \[9\] 畸变相对较低、边界边较少，并把整个球面映射到单个正方形。这些……

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-9　Listing 3-9. 把正方形图像中的像素中心映射到球面八面体光线。]
```
    float signNotZero(in float k) {
       return (k >= 0.f) ? 1.f : -1.f;
    }

    vec2 signNotZero(in vec2 v) {
       return vec2(signNotZero(v.x), signNotZero(v.y));
    }

    vec2 octEncode(vec3 v) {
       float l1norm = abs(v.x) + abs(v.y) + abs(v.z);
       vec2 result = v.xy * (1.f / l1norm);
       if (v.z < 0.f) {
          result = (1.f - abs(result.yx)) * signNotZero(result.xy);
       }
       return result;
    }

    vec3 octDecode(vec2 o) {
       vec3 v = vec3(o.x, o.y, 1.f - abs(o.x) - abs(o.y));
       if (v.z < 0.f) {
          v.xy = (1.f - abs(v.yx)) * signNotZero(v.xy);
       }
       return normalize(v);
    }

    vec3 generateOctahedralRay(vec2 pixel) {
       pixel /= imageSize; // Image is square for octahedral projection.
       pixel = (pixel - vec2(0.5f)) * 2.f;
       return Ray(vec3(0), octDecode(pixel), 0.f, INFINITY);
    }
```
该投影通过把正方形的每个角折向中心，从而双重覆盖一个菱形。在保持边和面的前提下吹胀该形状会得到八面体——八面正多面体——且无畸变；进一步吹胀而不保持边或面，则以极小畸变把该形状映射到完整球面。原正方形内部的像素邻接关系与球面上的邻接关系相同；正方形每条半边都有简单的邻接映射对应到反射半边。正方形四个角都映射到球面上同一点。清单 3-9 取图像中每个纹素中心，经八面体映射投影为光线方向。为方便起见，也给出了从方向到像素的逆映射。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-10　Listing 3-10. 立方体贴图的逐面六纹理投影。]
```
  vec3 generateCubeMapRay(vec2 pixel, int face, int API) {
     // Create the ray in the space of the cube map face.
     Ray cubemapSpaceRay = pinholeRay(pixel);

     mat3x3 faceRotation = { 1.f, 0.f, 0.f,
                       0.f, 1.f, 0.f,
                       0.f, 0.f,-1.f };
     switch(face) {
     case 0: // +x
       faceRotation = { 0.f, 0.f,-1.f,
                    0.f, 1.f, 0.f,
                    1.f, 0.f, 0.f };
     case 1: // -x
       faceRotation = { 0.f, 0.f, 1.f,
                    0.f, 1.f, 0.f,
                    -1.f, 0.f, 0.f };
     case 2: // +y
       faceRotation = {-1.f, 0.f, 0.f,
                    0.f, 0.f,-1.f,
                    0.f,-1.f, 0.f };
     case 3: // -y
       faceRotation = {-1.f, 0.f, 0.f,
                    0.f, 0.f, 1.f,
                    0.f, 1.f, 0.f };
     case 4: // +z
       faceRotation = {-1.f, 0.f, 0.f,
                    0.f, 1.f, 0.f,
                    0.f, 0.f,-1.f };
     case 5: // -z
        // Nothing to do
     }

     return vec3(0, faceRotation * cubemapSpaceRay.direction, 0, inf);
  }
```
#heading(level: 2)[3.9　立方体贴图]
立方体贴图把球面投影到立方体的六个面上。立方体贴图的每个面就是一幅 90° 视场的正方形图像，沿不同坐标轴观察，因此渲染立方体贴图的光线由针孔相机投影生成。但各面的排列顺序与朝向有许多约定。清单 3-10 给出用于针孔投影的 DirectX、Vulkan 与 OpenGL 各面变换矩阵。图 3-11 展示了立方体贴图另一种常见可视化方式：六个面以十字形打包进一张矩形纹理。该图集在运行时的内存与采样效率不高，因为硬件立方体贴图采样与过滤不支持它；但它……

#fig([图 3-11], [以十字形可视化的立方体贴图六面。], image("../figures/ch03_fig12.png", width: 11.98cm))
……可用于可视化与美术编辑，一些引擎直接接受这种格式的立方体贴图。

#heading(level: 2)[3.10　正交投影]
正交投影常见于工程与科学可视化应用，也曾在 2.5D 电子游戏中流行。正交投影中所有相机光线平行，因此没有透视缩放变化；它也是平行光阴影贴图使用的投影。如图 3-12 所示，正交投影保持直线，但不保持长度与角度。正交相机由图像在 World 空间的范围和光圈参数化，因为它没有透视，视场角实际为 0°。清单 3-11 给出正交光线生成着色器。

#fig([图 3-12], [正交投影。], image("../figures/ch03_fig13.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-11　Listing 3-11. 正交投影，其中视场以距离单位而非角度给出。]
```

```
#fig([图 3-13], [球面斐波那契模式（右）通过把旋转规则格点绕在圆柱上（中），再投影到球面（左），均匀且低差异地分布光线方向。（图引自 Keinert 等人 \[5\]。）], image("../figures/ch03_fig14.png", width: 11.98cm))
```
  vec3 generateOrthographicRay(vec2 pixel) {
     pixel *= cameraFovDistance;
     vec3 origin = vec3(pixel, 0.f);
     return Ray(origin, vec3(0.f,0.f,-1.f), 0.f, INFINITY);
  }
```
#heading(level: 2)[3.11　斐波那契球面]
环境光遮蔽、辐射度等算法在球面或半球上对光线采样，然后对结果加权并过滤。经纬度生成方式会产生在极点聚集、赤道附近稀疏的光线，并沿大圆弧排列，从而形成较差的采样模式。在球面上生成均匀分布光线的更好方式是图 3-13 所示的球面斐波那契 \[5\] 模式。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 3-12　Listing 3-12. 使用球面斐波那契映射生成全方向均匀、低差异光线。]
```
    vec3 sphericalFibonacci(float i, float n) {
       const float PHI = sqrt(5) * 0.5f + 0.5f;
       float fraction = (i * (PHI - 1)) - floor(i * (PHI - 1));
       float phi = 2.f * pi * fraction;
       float cosTheta = 1.f - (2.f * i + 1.f) * (1.f / n);
       float sinTheta = sqrt(saturate(1.f - cosTheta*cosTheta));

       return vec3(cos(phi) * sinTheta, sin(phi) * sinTheta, cosTheta);
    }

    Ray generateSphericalFibonacciRay(int index) {
       float numRays = imageSize.x * imageSize.y;
       return Ray(vec3(0.f), 0.f, sphericalFibonacci(index, numRays), inf);
    }
```
清单 3-12 给出生成球面上 n 个斐波那契点中第 i 个的代码，光线生成着色器随后用它产生光线方向。此时“图像”在二维语境中并无意义，但它往往仍是存储光线命中、G-buffer 值等的良好方式，因此我们取 n 为图像尺寸之积。

#heading(level: 2)[参考文献]
#refentry("[1]", [Barsky, B., Horn, D., Klein, S., Pang, J., and Yu, M. Camera models and optical systems used in computer graphics: Part I, object-based techniques. In Computational Science and Its Applications—ICCSA 2003, volume 2669 of Lecture Notes in Computer Science, pages 246–255, May 2003. DOI: 10.1007\/3-540-44842-X\_26.])
#refentry("[2]", [Blinn, J. F. A trip down the graphics pipeline: The homogeneous perspective transform. IEEE Computer Graphics and Applications, 13(3):75–80, 1993. DOI: 10.1109\/38.210494.])
#refentry("[3]", [Cigolle, Z. H., Donow, S., Evangelakos, D., Mara, M., McGuire, M., and Meyer, Q. A survey of efficient representations for independent unit vectors. Journal of Computer Graphics Techniques (JCGT), 3(2):1–30, 2014. http:\/\/jcgt.org\/published\/0003\/02\/01\/.])
#refentry("[4]", [Jimenez, J., Gutierrez, D., Yang, J., Reshetov, A., Demoreuille, P., Berghoff, T., Perthuis, C., Yu, H., McGuire, M., Lottes, T., Malan, H., Persson, E., Andreev, D., and Sousa, T. Filtering approaches for real-time anti-aliasing. In ACM SIGGRAPH 2011 Courses, 6:1–6:329, 2011. DOI: 10.1145\/2037636.2037642.])
#refentry("[5]", [Keinert, B., Innmann, M., Sänger, M., and Stamminger, M. Spherical Fibonacci mapping. ACM Transactions on Graphics, 34:193:1–193:7, Oct. 2015. DOI: 10.1145\/2816795.2818131.])
#refentry("[6]", [Lanman, D. and Luebke, D. Near-eye light field displays. ACM Transactions on Graphics, 32(6):220:1–220:10, 2013. DOI: 10.1145\/2508363.2508366.])
#refentry("[7]", [Levoy, M. and Hanrahan, P. Light field rendering. In Proceedings of SIGGRAPH ’96, pages 31–42, 1996. DOI: 10.1145\/237170.237199.])
#refentry("[8]", [McGuire, M. The Graphics Codex. Casual Effects, 2.14 edition, 2018. http:\/\/graphicscodex.com.])
#refentry("[9]", [Meyer, Q., Süßmuth, J., Sußner, G., Stamminger, M., and Greiner, G. On floating-point normal vectors. Computer Graphics Forum, 29(4):1405–1409, 2010. DOI: https:\/\/doi.org\/10.1111\/j.1467-8659.2010.01737.x.])
#refentry("[10]", [Microsoft Documentation. D3d11 standard multisample quality levels. https:\/\/docs.microsoft.com\/en-us\/windows\/win32\/api\/d3d11\/ne-d3d11- d3d11\_standard\_multisample\_quality\_levels, 2018.])
#refentry("[11]", [Sharpless, T. K., Postle, B., and German, D. M. Pannini: A new projection for rendering wide angle perspective images. In Computational Aesthetics ‘10, pages 9–16, 2010.])
#refentry("[12]", [Yang, L., Liu, S., and Salvi, M. A survey of temporal antialiasing techniques. Computer Graphics Forum, 39(2):607–621, 2020. DOI: 10.1111\/cgf.14018.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
