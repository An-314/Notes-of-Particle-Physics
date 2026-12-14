#import "@preview/scripst:1.1.3": *
#let dif = math.upright("d")

#pagebreak(weak: true)

#show figure: set block(breakable: true)

= 量子电动力学 (Quantum Electrodynamics) <chap5-qed>

// 资料：files/第五章2026-秋-QED1.pdf（35页）、第五章2026-秋-QED2.pdf（39页）、第五章2026-秋-QED3.pdf（50页）。
// 页码以各PDF的物理页为准。

// QED1 第1–2、8页。第1、8页的重复目录由本章各节标题体现。
本章通过两项精密实验引入量子电动力学（quantum electrodynamics，QED）。第一章关于场与探测器的讨论，在这里落实为如何把原子态或自旋取向转化为探测器信号。第二章的Dirac方程给出电子自旋磁矩的$g=2$预言。第三章的守恒律和选择定则决定哪些跃迁能被微波驱动。第四章用共振与寿命辨认强子态，本章继续用共振辨认原子能级，并建立理解强相互作用所需的规范场论基础。第五至七章从电磁、强和弱相互作用出发，进一步讨论粒子的内部结构和相互作用规律。

== QED的背景与建立

// QED1 第3–5页。相互作用强度为源表的数量级示意。
=== 电磁相互作用与强相互作用

标准模型以量子色动力学（QCD）描述强相互作用，以电弱理论（EW）统一描述电磁与弱相互作用。低能下可单独用QED描述带电粒子和光子的相互作用。粒子实验涉及的引力效应通常可忽略。以强相互作用强度归一为1，可以用下表记忆不同作用的数量级和典型过程。各作用的相对大小随过程及能标而变。

#figure(
  table(
    columns: (auto, auto, 1fr, 1fr),
    table.header([相互作用], [相对强度示意], [场量子], [典型现象]),
    [强], [$approx 1$], [胶子（无质量）], [原子核与强子],
    [电磁], [$approx 10^(-3)$], [光子（无质量）], [原子壳层、电学],
    [弱], [$approx 10^(-5)$], [$W^+, W^-, Z^0$（有质量）], [放射性$beta$衰变],
    [引力], [$approx 10^(-38)$], [假设的引力子], [天体运动],
  ),
  caption: [四种基本相互作用的数量级示意],
)

#figure(
  image("pic/ch5/qed1-mediator-analogy.png", width: 63%),
  caption: [两船交换球时动量改变，用于类比粒子通过交换场量子而相互作用],
)

三代基本费米子均为自旋$1/2$。以$e>0$为电荷单位，带电轻子$e, mu, tau$的电荷都是$-1$，同时参与电磁和弱相互作用。中微子$nu_e, nu_mu, nu_tau$电中性，参与弱相互作用。上型夸克$u,c,t$的电荷为$+2/3$，下型夸克$d,s,b$为$-1/3$，两类夸克都参与强、电磁和弱相互作用。

#figure(
  image("pic/ch5/qed1-sm-fermions.png", width: 82%),
  caption: [基本费米子的三代分类与相互作用],
)

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    table.header([性质], [QED], [QCD]),
    [相互作用对象], [电荷], [色荷],
    [规范群], [$"U"(1)$], [$"SU"(3)$],
    [媒介粒子], [一种光子，电中性], [八种胶子，携带色荷],
    [耦合], [$alpha=e^2/(4 pi) approx 1/137$（低能）], [$alpha_s=g_s^2/(4 pi)$，随能标显著变化],
    [势与物理性质],
    [Coulomb势的径向标度为$alpha/r$。真空极化使有效电荷随尺度变化，带电粒子可独立存在],
    [重夸克与反夸克的有效势常写作$V(r)=-4 alpha_s/(3 r)+sigma r$（略去加性常数）。短程渐近自由，长程色禁闭],

    [计算与检验],
    [用Feynman规则作微扰展开，经正则化与重整化给出可检验预言，如Lamb位移和$g-2$],
    [高能硬过程可作微扰计算，低能软过程需结合非微扰方法与实验],
  ),
  caption: [QED和QCD的比较],
)

#figure(
  grid(
    columns: (1fr, 1.18fr, 1fr, 1fr),
    gutter: 0.7em,
    align: horizon,
    image("pic/ch5/qed1-electron-electron.png", width: 100%),
    image("pic/ch5/qed1-ep-structure.png", width: 100%),
    image("pic/ch5/qed1-pion-nucleon.png", width: 100%),

    image("pic/ch5/qed1-alpha-s-pdg.png", width: 100%),
  ),
  caption: [从左至右为双电子散射、电子探测质子的弹性散射及$pi^- p arrow pi^0 n$的夸克层次示意。中图电磁交换探测质子的电磁顶点$Gamma_mu (q)$，顶点中的质子结构由强相互作用决定。最右图是PDG（2023年8月）的$alpha_s (Q^2)$测定值与随$Q$的演化],
)


// QED1 第6–7页。Pohl等实验原图为 Nature 466, 213–216 (2010)。
=== 质子电荷半径

质子内部的夸克和胶子由强相互作用束缚。对外部电磁探针而言，质子的非点状电荷和电流分布反映在电磁形状因子中。质子均方电荷半径可由束缚态的光谱或由弹性电子散射确定。

#figure(
  grid(
    columns: (0.8fr, 1.2fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch5/qed1-proton-structure.png", width: 80%),
    image("pic/ch5/qed1-muonic-hydrogen-comparison.png", width: 100%),
  ),
  caption: [质子内部结构示意及普通氢、$μ$子氢的轨道尺度比较],
)

==== $μ$子氢Lamb位移

普通氢原子的能级依次受到Dirac精细结构、QED辐射修正、涉及核自旋的超精细结构以及质子有限尺寸的影响。质子的电荷分散在一个有限体积内，使靠近原点处的吸引作用减弱。对$Z=1$的氢样体系，最低阶有限尺寸修正可写成接触势
$
  delta V(bold(r))= (2 pi alpha)/3 chevron.l r_("Ep")^2 chevron.r delta^3(bold(r))
$
取期望值，并使用非相对论氢样$S$态在原点的波函数模方$abs(psi_(n 0)(0))^2=(m_r alpha)^3/(pi n^3)$，得到
$
  Delta E_("有限尺寸") & = (2 pi alpha)/3 chevron.l r_("Ep")^2 chevron.r abs(psi_(n L)(0))^2 \
                       & = (2 alpha^4)/(3 n^3) m_r^3 chevron.l r_("Ep")^2 chevron.r delta_(L 0), quad
                         m_r=(m_ell m_p)/(m_ell+m_p)
$
这里$m_r$是约化质量，$m_ell=m_e$或$m_mu$。$L>0$的非相对论波函数在原点消失，最低阶修正集中于$S$态。$μ$子氢的负$μ$子质量比电子大，约化质量增大、轨道收缩，质子尺寸效应按$m_r^3$增强。

#figure(
  image("pic/ch5/qed1-ordinary-hydrogen-levels.png", width: 72%),
  caption: [普通氢能级从Bohr能级、Dirac精细结构到Lamb位移、超精细结构和质子有限尺寸的示意。$F$是包括核自旋在内的总角动量],
)

Pohl等在氢气靶中制备$μ$子氢，以多程腔内的脉冲激光驱动亚稳$2S$态向$2P$态跃迁，并探测随后$2P arrow 1S$释放的约$2 "keV"$ X射线。扫描激光频率得到共振峰，再结合QED、反冲与质子结构的能级计算反推出$r_p$。2010年的结果为$r_p=0.84184(67) "fm"$，与当时采用的CODATA值$0.8768(69) "fm"$相差$5.0$个标准差。这项历史差异引发了质子半径之谜。#link("https://doi.org/10.1038/nature09250")[Pohl等，Nature 466, 213–216 (2010)]。

#figure(
  image("pic/ch5/qed1-muonic-hydrogen-beam.png", width: 79%),
  caption: [2010年$μ$子氢实验的束线、氢气靶和多程激光腔],
)

#figure(
  grid(
    columns: (0.87fr, 1.13fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch5/qed1-muonic-hydrogen-levels.png", width: 100%),
    image("pic/ch5/qed1-muonic-hydrogen-resonance.png", width: 100%),
  ),
  caption: [$μ$子氢的级联、激光激发和能级间隔，以及约$49.9 "THz"$附近的共振数据。图中保留了当时CODATA与电子散射的参照位置],
)

==== 电子–质子弹性散射

电子和质子可通过交换一个虚光子发生弹性散射。令$Q^2=-q^2>0$为四动量转移的平方，$tau=Q^2/(4m_p^2)$，$theta$为实验室系电子散射角。在单光子交换近似下，未极化Rosenbluth微分截面为
$
  (frac(upright(d) sigma, upright(d) Omega))_0
  = (frac(upright(d) sigma, upright(d) Omega))_("Mott")
  [frac(G_E^2(Q^2)+tau G_M^2(Q^2), 1+tau)
    +2tau G_M^2(Q^2) tan^2(theta/2)]
$
Mott因子给出点状散射的基准（含相应的运动学反冲因子），$G_E$和$G_M$分别是电和磁的Sachs形状因子。对质子，$G_E^p (0)=1$，低$Q^2$展开为
$
  G_E^p (Q^2)=1-Q^2/6 chevron.l r_("Ep")^2 chevron.r+O(Q^4),
  quad
  r_p^2=chevron.l r_("Ep")^2 chevron.r
  =-6 lr(frac(upright(d) G_E^p (Q^2), upright(d) Q^2) |)_(Q^2=0)
$
因此，散射法测量低动量转移处的截面，并从电形状因子在零点的斜率提取半径。光谱法通过有限尺寸造成的能移提取同一个均方电荷半径。两种测量需要不同的实验处理和理论修正。

#figure(
  grid(
    columns: (1.03fr, 0.97fr),
    gutter: 0.9em,
    align: horizon,
    image("pic/ch5/qed1-ep-one-photon.png", width: 80%), image("pic/ch5/qed1-proton-radius-comparison.png", width: 80%),
  ),
  caption: [单光子交换图及质子半径历史结果对比。横轴为$r_p$，图中按来源保留各中心值、误差与参照带],
)

=== 量子电动力学的形成

// QED1 第9–10页。
QED是发展最早的量子场论之一，描述*电磁场同带电轻子、夸克等粒子*之间的相互作用。基本过程包括光子的发射与吸收、带电粒子的产生与湮灭、带电粒子之间的散射以及光子与带电粒子的散射。它适用于原子、分子、凝聚态、核和粒子物理，基本假设明确，并且可进行高精度实验检验。

1927年，Paul Dirac提出辐射与物质相互作用的量子理论，把电磁辐射场量子化，将光的吸收、受激发射和自发发射纳入同一描述。Wolfgang Pauli、Eugene Wigner、Pascual Jordan和Werner Heisenberg也推动了这一理论的发展。1932年，Enrico Fermi对辐射量子理论作了系统阐述。1930年代对高阶过程的计算暴露出困难，电子自能与真空极化涉及紫外发散，Bloch、Nordsieck和Weisskopf等人的工作也揭示了软光子和高阶辐射修正的问题。

// QED1 第11–13页。
=== 从实验偏差到重整化

1947年6月的Shelter Island会议上，Willis Lamb报告了氢原子$2S_(1/2)$与$2P_(1/2)$的能级差，Isidor Isaac Rabi报告了氢和氘超精细结构测量中的偏差。Kramers等在会前提出把自相互作用中普遍出现的电子自能吸收进质量的重新定义。Hans Bethe在会后返程的火车上用这个思路估算能移，把束缚态的自能同自由电子自能比较，得到接近实验的约$1040 "MHz"$。#link("https://doi.org/10.1103/PhysRev.72.339")[Bethe，Phys. Rev. 72, 339 (1947)]。

Dirac已在1933年讨论了有效电荷。真空极化使探针测得的电荷随尺度变化。束缚电子的辐射自能则会影响原子能级，一种直观图像是电磁真空涨落使电子在未扰动位置附近发生微小位移。$S$态和$P$态的波函数在核附近的分布不同，$2S_(1/2)$的自能位移比$2P_(1/2)$大，因此两者原有的简并被解除。

// #figure(
//   grid(
//     columns: (1.4fr, 0.62fr, 0.85fr),
//     gutter: 0.8em,
//     align: horizon,
//     image("pic/ch5/qed1-dirac-chalkboard.png", width: 100%),
//     image("pic/ch5/qed1-bethe.png", width: 98%),
//     image("pic/ch5/qed1-hydrogen-orbitals.png", width: 88%),
//   ),
//   caption: [Dirac、Bethe及氢原子的$2S$和$2P$轨道概率分布示意。$2S$在原点有非零振幅],
// )

1940年代中后期，朝永振一郎、Julian Schwinger和Richard Feynman分别发展了相对论QED。系统的*重整化*把紫外发散逐阶吸收到质量、电荷及场归一化等参数的定义中，从而给出有限的物理预言。1949年，Freeman Dyson说明了这些表述之间的等价性。朝永、Schwinger与Feynman因此共同获得1965年Nobel物理学奖。

// #figure(
//   image("pic/ch5/qed1-qed-nobel.png", width: 87%),
//   caption: [朝永振一郎、Julian Schwinger和Richard Feynman],
// )

// QED1 第14–15页。
=== 束流磁共振与微波技术

1930年代，Rabi、Jerrold Zacharias、Sidney Millman和Polykarp Kusch等人在哥伦比亚大学发展了分子束磁共振，把微小磁矩的测量转换成共振频率测量。Rabi（1898–1988）出生于奥匈帝国的波兰裔犹太家庭，1927年在哥伦比亚大学获物理学博士学位，后赴欧洲在Otto Stern的实验室学习原子束与分子束技术。Rabi因记录原子核磁性质的共振方法获1944年Nobel物理学奖。1939年，他所在的团队测出了氘核的电四极矩。

第二次世界大战期间，Rabi任MIT Radiation Laboratory副主任，参与雷达研发。哥伦比亚大学的相关团队开展了磁控管等微波器件研究。雷达技术推动了微波源、谐振腔和微波频率测量的发展，为战后的精密光谱实验提供了条件。Lamb与Retherford测得氢的能级位移，Kusch与Foley测得电子磁矩偏离Dirac值。两项实验把不同微观态的响应转化为易于精确读出的共振信号，成为检验QED辐射修正的基准。

// #figure(
//   image("pic/ch5/qed1-rabi.png", width: 29%),
//   caption: [Isidor Isaac Rabi（1898–1988）],
// )

Rabi支持并指导Schwinger，也延揽Willis Lamb、Polykarp Kusch、Charles Townes和Norman Ramsey等人。他公开支持吴健雄获Nobel奖，1954年在Oppenheimer听证会上为其作证。Rabi参与创建Brookhaven国家实验室，也是推动建立CERN的科学家之一。

== Lamb–Retherford与$g-2$实验

// QED1 第16–19页。
=== 氢原子精细结构与Dirac简并

氢原子电子态记作$n L_j$。$n$是主量子数，$L=0,1,dots,n-1$是轨道角动量量子数，分别记为$S,P,D,F,dots$。电子自旋为$1/2$，电子总角动量量子数为$j$。电子速度典型地满足$beta=v/c approx 10^(-2)$，最低阶可用Coulomb势$V(r) prop -1/r$中的Schrödinger方程描述。能量只依赖$n$，得到Bohr能级
$
  E_n=-frac(R h c, n^2)=-frac(13.6 "eV", n^2)
$
$R$为Rydberg常数，在能量尺度$R h c$中体现$alpha^2$的依赖。$n=2$和$n=1$间的粗结构间距为
$
  E_2-E_1=R h c(1-1/4)=3/4 R h c=10.2 "eV"
$
分辨率提高后，同一谱线可分解成若干邻近谱线。

精细结构包括相对论动能、spin–orbit耦合和Darwin项等Dirac修正。对氢原子，展开至相对主能量的$alpha^2$阶，得到
$
  E_(n,j) =
  -frac(R h c, n^2) [1+ frac(alpha^2, n) (frac(1, j+1/2)-frac(3, 4n))]
$
$L>0$时有$j=L+1/2$和$j=L-1/2$两种可能，$S$态只有$j=1/2$。固定$n$，不计各$j$内部的磁简并，$n L_j$一共有$2n-1$种，但能量只由$n,j$决定，只有$n$个不同值。特别地，Dirac方程在静态点Coulomb势中预言$E(2S_(1/2))=E(2P_(1/2))$。

#figure(
  image("pic/ch5/qed1-dirac-fine-structure.png", width: 86%),
  caption: [氢原子的Dirac精细结构。横向按轨道角动量$L$列出各态，右侧按$j$归并能级。框出的是$n=2$的简并对],
)

// 源第19页 Houston 与 Hsieh 条目的“～%”缺少数字。
早期对Balmer-$alpha$精细结构的测量已显示可能存在移位。1933年，Caltech的Houston和Hsieh得到比Dirac结果偏小的间隔，考虑了电子自能修正的可能。Cornell的Gibbs和Williams用相似的方法发现$2S$态可能有位移。1938年，Williams用冷却到约$100 "K"$的氘放电灯压低Doppler展宽，分辨出$3P_(1/2) arrow 2S_(1/2)$谱线，所得间隔比Dirac预言大。当时各组结果的误差和差异较大，量子场论的发散问题也使高阶修正难以计算。

// QED1 第20–22页。1947年初报与较晚的精密数值分开。
=== Lamb位移与亚稳态

1947年，Lamb和Retherford用微波实验发现$2S_(1/2)$高于$2P_(1/2)$，初报的间隔约$1 "GHz"$。这一位移的近似值为
$
  frac(Delta E_"L", h)
  = frac(E(2S_(1/2))-E(2P_(1/2)), h)
  = (1057.8 plus.minus 0.1) "MHz"
$
这对应约$4.375 "μeV"$。作为后续精密测量的例子，Lundeen和Pipkin在1981年得到$1057.845(9) "MHz"$。这类测量要求在*经典外场中的Dirac方程之外加入电磁场自身的量子涨落*。#link("https://doi.org/10.1103/PhysRev.72.241")[Lamb与Retherford，Phys. Rev. 72, 241 (1947)]，#link("https://doi.org/10.1103/PhysRevLett.46.232")[Lundeen与Pipkin，Phys. Rev. Lett. 46, 232 (1981)]。

#figure(
  grid(
    columns: 1.27fr,
    gutter: 1em,
    align: horizon,
    image("pic/ch5/qed1-lamb-hydrogen-levels.png", width: 50%),
  ),
  caption: [氢的$n=1,2$能级和微波激发路线，精细结构间距约$45.2 "μeV"$；$6.3 "μeV"$的原标注与Lamb位移的频率换算不符，应为约$4.375 "μeV"$],
)

$2S_(1/2)$是亚稳态。$2S_(1/2) arrow 1S_(1/2)$的电偶极单光子跃迁因$Delta L=0$而禁戒。电偶极选择定则要求$Delta L=plus.minus 1$。$2S_(1/2) arrow 2P_(1/2)$虽然符合轨道选择定则，能级差很小，所以自发辐射速率受$omega^3$因子强烈抑制。可用寿命相差悬殊的$2S$态与$2P$态把跃迁转化为束流损失信号。

实验中约$100 "μs"$的飞行时间已足够区分两类原子。$2P$的衰变在纳秒尺度上发生，自由氢原子$2S$态的自然寿命约$122 "ms"$，主要通过双光子过程衰变。#link("https://doi.org/10.1103/PhysRevLett.77.255")[Cesar等，Phys. Rev. Lett. 77, 255 (1996)]。

// QED1 第22–28页。
=== 选态、射频泵浦与探测

Lamb–Retherford实验用外加静磁场分开磁子能级。忽略超精细结构并在线性Zeeman近似下，
$
  E_(J,m_J)(B) approx E_J (0)+mu_B B g_J m_J,
  quad
  Delta E_"Zeeman" approx mu_B B g_J m_J
$
其中$mu_B$为Bohr磁子，$g_J$为该能级的Landé因子。$m_J$标记电子总角动量沿磁场的投影。固定$B$并扫描频率时，满足$h nu=Delta E(B)$就发生共振。当时成熟的是波长约$3 "cm"$、频率约$10 "GHz"$的微波技术。实际可固定射频频率并扫描磁场，用三个Zeeman共振点的移动外推零场间距。

#figure(
  image("pic/ch5/qed1-lamb-resonance-schematic.png", width: 61%),
  caption: [射频频率固定、扫描磁场时的探测电流。共振处电流减小，图线为读出原理示意],
)

#figure(
  image("pic/ch5/qed1-lamb-apparatus.png", width: 97%),
  caption: [氢原子束装置。沿束流依次为氢分子解离炉、电子轰击激发区、射频腔、金属电极探测器及弱电流计，灰色区域施加垂直图面的可调静磁场],
)

*制备氢原子束。* 在约$2500 "K"$的炉内，约$65%$的$"H"_2$解离成氢原子。原子由小孔射出，速度分布可用热运动尺度估计，代表性速度约$8000 "m/s"$。由于$1S_(1/2) arrow 2S_(1/2)$的电偶极单光子激发禁戒，使用约$10 "eV"$量级的电子轰击原子，使少量电子进入$2S_(1/2)$。到达探测器的亚稳组分约占束流的$10^(-8)$。

*磁场选态。* 电子自旋、轨道运动分别有$g_S=2$和$g_L approx 1$的Dirac预测。随$B$增大，$2S_(1/2)$的$m_J=-1/2$支路与$2P_(1/2)$支路接近并可越过。原子在磁场中运动时，其静止系存在约为$bold(v) times bold(B)$的运动电场。由此产生的Stark混合可使相近的$2S$和$2P$亚能级发生猝灭，优先除去$m_J=-1/2$支路，高场下仍有$m_J=+1/2$的亚稳原子到达下游。以$8000 "m/s"$估算，$100 "μs"$可飞行$0.8 "m"$，$10 "ns"$内仅可飞行$0.08 "mm"$。#link("https://doi.org/10.1103/PhysRev.79.549")[Lamb与Retherford，Phys. Rev. 79, 549 (1950)，§16]。

#figure(
  image("pic/ch5/qed1-lamb-zeeman.png", width: 62%),
  caption: [氢原子$2S_(1/2)$与$2P_(1/2)$的Zeeman分裂。纵轴以频率单位表示能量，横轴为磁场],
)

*射频泵浦。* 保持静磁场，$2S_(1/2),m_J=+1/2$的原子进入射频腔。电偶极选择定则$Delta m_J=0,plus.minus 1$允许激发到$2P_(3/2)$的$m_J=3/2,1/2,-1/2$，到$m_J=-3/2$的跃迁需$Delta m_J=-2$，为禁戒。三条共振满足
$
  h nu_m (B)=E(2P_(3/2),m;B)-E(2S_(1/2),1/2;B),
  quad m=3/2,1/2,-1/2
$
进入$2P_(3/2)$的原子很快衰变到$1S_(1/2)$，于是到达探测器的$2S$原子数减少。

*钨电极探测。* 到达钨表面的$2S_(1/2)$原子退激发，释放约$10.2 "eV"$，足以使电极表面发射电子。装置示意采用约$6 "eV"$的钨逸出功估计。电极收集发射的电子，再由弱电流计读出。共振使金属上可退激发的亚稳原子减少，于是探测电流出现谷值。

// QED1 第29–30页。
=== 外推零场间距

固定微波频率，扫描磁场并记录电流最小的位置，再改变频率重复。线性Zeeman区可用
$
  nu_m(B) approx nu_0 + frac(mu_B, h) B (g_(P_(3/2)) m - g_(S_(1/2))/2),
  quad nu_0=frac(E(2P_(3/2))-E(2S_(1/2)), h)
$
拟合三组共振点。线性项是末态和初态的两个Zeeman位移之差。三条拟合线在$B=0$交于同一频率，约$10 "GHz"$。Dirac理论把$2S_(1/2)$和$2P_(1/2)$视为简并，故对应的零场值约$11 "GHz"$。二者相减得到$2S_(1/2)$相对于$2P_(1/2)$上移约$1 "GHz"$的结果。更精密的分析要计入超精细结构和非线性Zeeman效应。

#figure(
  image("pic/ch5/qed1-lamb-resonance.png", height: 9cm),
  caption: [三支跃迁的共振频率与磁场。实线为实验拟合，虚线为Dirac情形。两个零场截距相差约$1 "GHz"$],
)

*讨论*

+ 不加磁场，能否测出Lamb位移？
+ 实验前假设$E(2S_(1/2))>E(2P_(1/2))$。如果两者次序相反，会发生什么？

*解答*

+ 可以。零场时可扫描约$1.06 "GHz"$的微波，直接驱动$2S_(1/2)$与$2P_(1/2)$之间的跃迁，并由下游亚稳原子数的下降读出共振。此时没有用来分辨磁子态的Zeeman分裂，精密测量还要处理超精细结构与谱线宽度。Lundeen与Pipkin在1975年用分离振荡场方法完成了零场测量。#link("https://doi.org/10.1103/PhysRevLett.34.1368")[Phys. Rev. Lett. 34, 1368 (1975)]。
+ 若$E(2S_(1/2))<E(2P_(1/2))$，由$2S_(1/2)$到$2P_(1/2)$的共振对应吸收微波。$2P_(3/2)$与$2S_(1/2)$的零场间隔也会大于$2P_(3/2)$与$2P_(1/2)$的间隔，因此实验外推的截距将高于Dirac值。$2S$和$2P$磁子态的接近与交叉位置随能级次序改变，需重新选择能在束线上存活的$2S$磁子态。

// QED1 第31–32页。
=== 自由Dirac方程与电子磁矩

自旋$1/2$的自由粒子由Dirac场$psi(x)$描述。取$hbar=c=1$，其Lagrange密度为
$
  cal(L)_0=overline(psi)(x)(i gamma^mu partial_mu -m)psi(x),
  quad overline(psi)=psi^dagger gamma^0
$
Euler–Lagrange方程为
$
  partial_mu (frac(partial cal(L)_0, partial(partial_mu phi_i)))=frac(partial cal(L)_0, partial phi_i)
$
把$psi$和$overline(psi)$当作独立变分变量，对$overline(psi)$变分得
$
  (i gamma^mu partial_mu-m) psi=0
$
平面波分量满足$E^2=bold(p)^2+m^2$。量子化后，正负频部分分别联系粒子和反粒子，自由Dirac理论因此包含与电子对应的正电子。电子内禀自旋算符为
$
  bold(S)=1/2 bold(Sigma)=1/2 mat(bold(sigma), 0; 0, bold(sigma))
$
其中$bold(sigma)$为Pauli矩阵组成的三分量。耦合到外磁场后，从Dirac理论的非相对论极限得到自旋磁矩
$
  H_"int" = -bold(mu)_S dot.op bold(B), quad
  bold(mu)_S = g_S frac(q, 2m_e) bold(S), quad g_S=2
$
这里$q=-e$为电子电荷，$e>0$。写回$hbar$，Bohr磁子和*核磁子*分别为
$
  mu_B=frac(e hbar, 2m_e)=5.788 times 10^(-11) "MeV" space "T"^(-1),
  quad mu_N=frac(e hbar, 2m_p)
$
把电子自旋与轨道角动量以$hbar$为单位（以下记$bold(S),bold(L)$），有
$
  bold(mu)_S=-g_S mu_B bold(S),quad
  bold(mu)_L=-g_L mu_B bold(L),quad
  g_S=2, quad g_L approx 1
$
原子的磁矩包含*核磁矩、电子自旋磁矩与电子轨道磁矩*。核磁矩以$mu_N$为单位，还要乘由核结构决定的因子。

#figure(
  image("pic/ch5/qed1-dipole-field.png", width: 25%),
  caption: [自旋与磁偶极矩的示意。对负电电子，磁矩与其自旋方向相反],
)

忽略核自旋的耦合，电子总角动量为$bold(J)=bold(L)+bold(S)$。Landé因子用$bold(L)$、$bold(S)$各自沿$bold(J)$的投影计算。由$2 bold(S) dot.op bold(J)=bold(J)^2+bold(S)^2-bold(L)^2$得
$
       g_J & = a(J,L,S)g_L+b(J,L,S)g_S, \
  b(J,L,S) & = frac(J(J+1)+S(S+1)-L(L+1), 2J(J+1)), quad a=1-b
$
原子中不同的$(J,L,S)$组合提供不同的权重，因此可以用多个谱线的Zeeman分裂区分$g_L$和$g_S$。

// QED1 第33页。
=== 磁共振与电子磁矩偏差

Rabi的束流磁共振以静磁场下的Larmor进动频率作为可测量量。对于相邻磁子态，$h nu=mu_B abs(g_J) B$。施加垂直于静磁场的交变磁场，共振时可改变$m_J$，并通过束流方向或强度变化读出。$J=1/2$时，两个磁子态之间的跃迁对应自旋取向翻转。

1940年代，Nafe、Nelson和Rabi对氢及氘的$1S$基态超精细分裂进行了精确测量。以当时的核磁矩计算，两种分裂间隔与理论相差约$0.2%$。Kusch和Millman的质子磁矩实验也提示电子磁矩取Dirac值时存在不一致。按Kusch回顾，质子磁矩的两种测法约差$0.1%$，用他们的磁矩预测氢的超精细分裂约差$0.25%$。1947年，Gregory Breit提出电子的自旋磁矩可能有$g_S>2$。#link("https://doi.org/10.1103/PhysRev.73.718")[Nafe与Nelson，Phys. Rev. 73, 718 (1948)]，#link("https://www.nobelprize.org/uploads/2018/06/kusch-lecture.pdf")[Kusch，Nobel演讲 (1955)]，#link("https://doi.org/10.1103/PhysRev.72.984")[Breit，Phys. Rev. 72, 984 (1947)]。

对匀强磁场中的带电粒子，还可把自旋进动频率与轨道回旋频率直接相减。取$bold(B)$为正轴，且速度垂直于磁场，用带符号的角频率表示
$
  omega_c=-frac(q B, gamma m), quad
  omega_s=-g frac(q B, 2m)-(1-gamma)frac(q B, gamma m)
$
两者分别是轨道回旋频率和自旋进动频率。相对进动频率为
$
  omega_a=omega_s-omega_c=-frac(g-2, 2)frac(q B, m), quad a=frac(g-2, 2)
$
如果定义为$omega_c-omega_s$，右侧应变号。这个可观测的相对进动也用于后面的$μ$子$g-2$实验。

#figure(
  image("pic/ch5/qed1-spin-and-momentum.png", width: 25%),
  caption: [匀强磁场中带电粒子的动量与自旋相对进动示意，频差大小正比于$abs(g-2)$],
)

// QED1 第34–35页。
=== Kusch–Foley原子束实验

Kusch和Foley用原子束磁共振分辨不同电子态的$g_J$。静磁场确定Zeeman分裂，空间非均匀的磁场则作用在磁偶极矩上并使束流偏转。装置的四个部分依次是

#figure(
  table(
    columns: (auto, 1fr),
    table.header([装置部分], [功能]),
    [原子炉、狭缝], [产生并准直原子束],
    [非均匀磁场A], [使不同$m_J$的原子沿不同轨迹运动，配合狭缝选择磁子态],
    [C区静磁场与射频磁场], [静磁场分开能级。射频场在共振时驱动$Delta m_J=plus.minus 1$的跃迁],
    [非均匀磁场B、探测器], [按离开C区后的$m_J$分离各轨迹，把磁响应变化转成探测束流强度变化],
  ),
  caption: [Kusch–Foley原子束磁共振实验的各部分],
)

#figure(
  grid(
    columns: 3.6fr,
    gutter: 1em,
    align: horizon,
    image("pic/ch5/qed1-kusch-apparatus.png", width: 100%),
  ),
  caption: [Kusch–Foley装置中的原子束轨迹：A磁铁与狭缝选态，C区的射频场驱动跃迁，B磁铁使改变了磁子态的原子走向不同轨迹],
)

*思考*　原子是电中性的，为什么能够在磁场中偏转？

*解答*　原子可以具有磁偶极矩$bold(mu)$。相互作用能$U=-bold(mu) dot.op bold(B)$在非均匀磁场中随位置变化，磁偶极受到$bold(F)=-nabla U=nabla(bold(mu) dot.op bold(B))$。不同$m_J$对应不同的磁矩投影，因此可沿不同方向偏转。

实验选用Ga、In、Na的电子态，通过测量几组$(J,L,S)$对应的Zeeman分裂或$g_J$比值，利用$g_J=a g_L+b g_S$作线性拟合，由已知的权重$(a,b)$分别提取$g_L$和$g_S$。1947年首先公布了Ga原子的两个电子态间的$g$值比及其与Dirac理论的偏差。1948年进一步比较Ga、In、Na几种电子态，辨认异常来自电子的自旋磁矩。#link("https://doi.org/10.1103/PhysRev.72.1256.2")[Kusch与Foley，Phys. Rev. 72, 1256 (1947)]。

#figure(
  table(
    columns: (auto, 1fr, auto),
    table.header([原子与电子态], [轨道和自旋贡献], [$g_J$]),
    [Na，$attach(S, tl: 2)_(1/2)$], [$L=0$，主要测自旋磁矩], [$g_S$],
    [Ga、In，$attach(P, tl: 2)_(1/2)$], [轨道和自旋贡献部分抵消], [$(4 g_L-g_S)/3$],
    [Ga，$attach(P, tl: 2)_(3/2)$], [轨道和自旋以另一组权重相加], [$(2 g_L+g_S)/3$],
  ),
  caption: [不同原子态的Landé因子],
)

Kusch–Foley得到
$
  g_S/2=1.00119 plus.minus 0.00005,
  quad a_e=frac(g_S-2, 2)=0.00119 plus.minus 0.00005
$
电子磁矩大小比Dirac值大约$0.12%$。Kusch因精确测定电子磁矩，与研究氢精细结构的Lamb共同获得1955年Nobel物理学奖。#link("https://doi.org/10.1103/PhysRev.74.250")[Kusch与Foley，Phys. Rev. 74, 250 (1948)]。

// 来源：files/第五章2026-秋-QED2.pdf。第1页目录与第2页复习沿用前两节。
=== $μ$子的反常磁矩

// QED2，第3–4页。
$μ$子的质量约为电子的$207$倍。1950年代以来，QED的高阶修正逐步可以精确计算，再加入强子和电弱效应，就可用$μ$子磁矩检验不同味轻子的电磁耦合，并约束可能的新相互作用。对较重的虚粒子，若偶极修正中的轻子手征翻转由轻子质量产生，贡献常按轻子质量的平方增长。这是$μ$子对许多重尺度效应比电子更灵敏的原因。

以量子数单位的自旋算符$bold(S)$表示磁矩，恢复$hbar$时有
$
  bold(mu)_mu = g_mu (q_mu hbar)/(2m_mu) bold(S), quad
  a_mu equiv (g_mu-2)/2, quad q_(mu^plus)=+e, quad q_(mu^minus)=-e
$
在理想的储存环中，$bold(beta) perp bold(B)$、电场引起的修正可忽略时，自旋相对于动量方向的进动角频率为
$
  bold(omega)_a = bold(omega)_s - bold(omega)_c
  = -a_mu q_mu/m_mu bold(B)
$
$g_mu=2$时自旋与动量方向同速转动。反常磁矩使两者的夹角随时间变化。正$μ$子通过$mu^+ -> e^+ nu_e overline(nu)_mu$衰变，较高能正电子的出射方向和母粒子自旋相关，环内量能器记录的正电子计数因此带有$omega_a$的振荡。用核磁共振校准$μ$子所经历的磁场，并校正束流运动与电场效应，就能从进动频率提取$a_mu$。
#figure(
  grid(
    columns: (0.9fr, 1.1fr),
    gutter: 1em,
    align: horizon,
    image("pic/ch5/qed2-muon-orbits.png", width: 100%), image("pic/ch5/qed2-muon-bnl.png", width: 100%),
  ),
  caption: [自旋相对动量方向的进动示意与2011年BNL E821结果的比较图。图中各理论估计有不同中心值和不确定度，偏差约为$3 sigma$。],
)

$μ$子$g-2$实验从Columbia University的Nevis实验室、CERN发展到Brookhaven National Laboratory（BNL）和Fermilab（FNAL）。Fermilab沿用了从Brookhaven迁移的储存环超导磁铁，结合更强的$μ$子束和改进的量能器、束流跟踪器与磁场测量提高了精度。

#figure(
  image("pic/ch5/qed2-muon-storage-ring.png", width: 87%),
  caption: [储存环的束流注入和正电子探测示意，以及从Brookhaven到Fermilab的磁铁运输与安装。],
)

// QED2，第5–6页。第6页并列的2023年论文与2025年最终数据分开标明。
Fermilab于2021年发表首轮结果。和BNL合并后的实验平均值，与Muon $g-2$ Theory Initiative在2020年白皮书（WP20）给出的标准模型计算比较为
$
                       a_mu^("SM, WP20") & = 0.00116591810(43), quad 0.37 "ppm", \
                      a_mu^("exp, 2021") & = 0.00116592061(41), quad 0.35 "ppm", \
  a_mu^("exp, 2021") - a_mu^("SM, WP20") & = 0.00000000251(59) approx 4.2 sigma
$
#figure(
  image("pic/ch5/qed2-muon-2021.png", width: 45%),
  caption: [2021年的BNL和Fermilab测量、合并平均及其与WP20预测的差异。],
)
#link("https://doi.org/10.1103/PhysRevLett.126.141801")[Muon $g-2$ Collaboration，Phys. Rev. Lett. *126*, 141801（2021）]。

2023年，Fermilab将前三个运行期合并，得到$a_mu^("FNAL")=116592055(24) times 10^(-11)$。当时加上BNL的实验世界平均为$116592059(22) times 10^(-11)$。#link("https://doi.org/10.1103/PhysRevLett.131.161802")[Muon $g-2$ Collaboration，Phys. Rev. Lett. *131*, 161802（2023）]。

2025年，Fermilab发表全部六个运行期的最终合并值
$
  a_mu^("FNAL", 2025)
  = (116592070.5 plus.minus underbrace(11.4, "stat.")
    plus.minus underbrace(9.1, "syst.")
    plus.minus underbrace(2.1, "ext.")) times 10^(-11)
$
三项分别为统计、系统与外部输入的不确定度。论文将Fermilab合并值写为$1165920705(148) times 10^(-12)$，相对精度为127 ppb。2025年新增数据给出$1165920710(162) times 10^(-12)$，和BNL合并后的实验世界平均为$1165920715(145) times 10^(-12)$。Muon $g-2$ Theory Initiative的2025年白皮书（WP25）采用基于格点QCD的最低阶强子真空极化评估，给出的标准模型结果为
$
  a_mu^("SM, WP25") = (116592033 plus.minus 62) times 10^(-11).
$
FNAL最终值与WP25相差约$0.6 sigma$，二者在引述的不确定度内相容。2021年的$4.2 sigma$采用的是当时的测量平均与WP20预测。#link("https://doi.org/10.1103/7clf-sm2v")[Muon $g-2$ Collaboration，Phys. Rev. Lett. *135*, 101802（2025）]。#link("https://doi.org/10.1016/j.physrep.2025.08.002")[Muon $g-2$ Theory Initiative，Phys. Rep. *1143*, 1–158（2025）]。

#figure(
  image("pic/ch5/qed2-muon-2025.png", width: 76%),
  caption: [BNL和Fermilab各数据组的测量、Fermilab合并值与2025年的实验世界平均。],
)

J-PARC探索以不同储存和聚焦方案独立测量$μ$子反常磁矩。其他可能的研究平台包括CERN和HIAF。

== 量子场论

// QED2，第7页。
=== 经典外场和量子辐射场

在给定原子核的经典库仑势$V(r) prop -1/r$时，氢原子的Dirac能级（扣除静质量，展开到精细结构修正）为
$
  E_(n,j) = - (R h c)/n^2
  [1 + alpha^2/n (1/(j+1/2)-3/(4n))] + O(m_e alpha^6)
$
这里$R$为在相应质量近似下的Rydberg常量。能级只依赖主量子数$n$和总角动量$j$，所以$2 S_(1/2)$与$2 P_(1/2)$简并。Dirac方程
$
  (i gamma^mu partial_mu - m) psi = 0
$
在耦合到经典外磁场后，非相对论极限的自旋项为
$
  H_"spin" = - bold(mu) dot.op bold(B), quad
  bold(mu) = 2 q/(2m) bold(S), quad g=2
$
这些基准值分别缺少Lamb移位和反常磁矩。QED同时量子化轻子场$hat(psi)$和辐射场$delta hat(A)_mu$，可把总电磁势写成$A_mu^"ext"+delta hat(A)_mu$。外部原子核或磁体提供给定经典外场，量子场之间的耦合给出辐射修正。辐射场的量子激发是光子。

#figure(
  image("pic/ch5/qed2-dirac-qed.png", width: 84%),
  caption: [给定外场中的Dirac描述与包含量子辐射场的QED描述。],
)

// QED2，第8–10页。
=== 场的量子激发和真空

经典力学以微粒及其轨迹描述物质，经典电磁学则把电磁场作为能携带能量、动量和角动量的动力学系统。量子场论以场为基本描述对象，各种场可以定义在同一时空点。由自由场构造的Fock空间包含真空和不同粒子数的态。某一自由场的单粒子态是它的一量子激发，例如在自由真空上作用电子产生算符可写出波包态
$
  ket(e^- thin ";" thin f) = b_f^dagger ket(0)_"free"
$
$f$指定该电子的波包（含动量、自旋信息）。相应场处于怎样的激发态，决定了可探测粒子的数目及其运动状态。光子的质量为零，电磁场依然可携带能量和动量。

#figure(
  image("pic/ch5/qed2-field-states.png", width: 85%),
  caption: [自由场真空以及一个电子和一个质子的激发态。横向为位置，波包表示该场有一个粒子激发。],
)

相互作用可改变粒子数。原子和辐射场的能量交换有三个例子。

- 基态原子与辐射场真空组成最低能的系统，基态原子保持稳定。
- 基态原子吸收频率合适的光子后进入激发态，光子数减一。
- 激发态原子即使处于辐射场真空中也能自发退激，产生一个光子。

物理真空是完整相互作用量子场体系的最低能态。自由场极限下可以分别用各自由场的基态构造真空。处于真空的场没有可通过降低自身能量交给吸收式探测器的能量。场之间的耦合仍可通过关联函数和辐射修正影响可测的能级。

// QED2，第11–12页。第11页右侧波包仍画为衰变前，按反应式列出衰变后的场激发。
=== 粒子产生与消灭

中子通过弱相互作用发生$beta^-$衰变，
$
  n -> p+e^-+overline(nu)_e
$
初态的中子是中子场的一量子激发。在以核子场和轻子场表示的低能图像中，弱相互作用使中子场退激发，同时产生质子场、电子场和电子反中微子场各一个量子。初态总电荷为零，末态质子和电子的电荷相抵。

#figure(
  image("pic/ch5/qed2-neutron-decay.png", width: 38%),
  caption: [中子$beta^-$衰变的过程示意],
)
#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    align: (left, center, center),
    table.header([场的粒子激发], [衰变前], [衰变后]),
    [光子$gamma$], [0], [0],
    [中子$n$], [1], [0],
    [质子$p$], [0], [1],
    [电子$e^-$], [0], [1],
    [电子反中微子$overline(nu)_e$], [0], [1],
  ),
  caption: [最低阶$beta^-$衰变中各场的粒子数变化。原图右半仍画了衰变前的中子波包，这里依照反应式列出两态。],
)

#block(breakable: false)[
  *思考题（多选）* 关于量子场论，下列说法正确的是

  - A. 各种不同粒子的场在空间中相互重叠地充满全空间
  - B. 真空中充满各种场
  - C. 粒子和场具有同等的地位
  - D. 所有的场都处于基态时为物理真空

  答案为A、B、D。D在自由场描述中可逐场理解。存在相互作用时，物理真空应理解为完整场体系的共同最低能态。
]

== 规范对称与相互作用

// QED2，第13–14页。统一采用 (+,−,−,−)；原第14、17、22页 Maxwell 动能项的正号据此更正。
=== 电磁势的局域规范变换

取自然单位制$hbar=c=1$和Heaviside–Lorentz单位制，度规为$eta_(mu nu)=diag(1, -1, -1, -1)$。电磁四势、四维梯度与四维电流为
$
  A^mu=(phi, bold(A)), quad A_mu=(phi,-bold(A)), quad
  partial_mu=(partial_t,nabla), quad J^mu=(rho,bold(j))
$
电场和磁场分别为$bold(E)=-nabla phi-partial_t bold(A)$、$bold(B)=nabla times bold(A)$。引入反对称的电磁场强张量
$
  F_(mu nu) = partial_mu A_nu - partial_nu A_mu
$
将电磁势作局域规范变换
$
  A_mu -> A'_mu=A_mu-partial_mu alpha(x)
$
后，光滑函数$alpha(x)$满足混合偏导数可交换，因此
$
  F'_(mu nu)
  = F_(mu nu) - partial_mu partial_nu alpha + partial_nu partial_mu alpha
  = F_(mu nu)
$
电磁场$bold(E),bold(B)$及其观测结果相同。$alpha(x)$为常数时，$A_mu$本身也保持不变。

含外部电流源的电磁场Lagrangian密度为
$
  cal(L)_"EM"=-1/4 F_(mu nu) F^(mu nu)-J^mu A_mu
$
第一项是无源场的动能项，其局域规范不变性来自$F_(mu nu)$的不变性。直接加入$A_mu A^mu$则破坏该变换下的不变性，QED中的光子是无质量的。对$A_nu$应用Euler–Lagrange方程有
$
  partial_mu pdv(cal(L)_"EM", (partial_mu A_nu))
  = pdv(cal(L)_"EM", A_nu)
$
利用$pdv(cal(L)_"EM", (partial_mu A_nu))=-F^(mu nu)$，得到有源Maxwell方程和连续性方程
$
                partial_mu F^(mu nu) & = J^nu \
                     partial_nu J^nu & = partial_nu partial_mu F^(mu nu)=0 \
  partial_t rho+nabla dot.op bold(j) & =0
$
在SI约定下，有源Maxwell方程右侧带$mu_0$。外部电流守恒时，相互作用项的变化$J^mu partial_mu alpha$只是全微分，于边界项消失时作用量不变。

对电荷守恒的实验检验包括对假想中子衰变$n->p nu_e overline(nu)_e$的分支比限制，以及对电子衰变$e^- -> nu gamma$的寿命限制，
$
  Gamma(n->p nu_e overline(nu)_e)/Gamma(n->"all") & < 8 times 10^(-27) quad (68% " C.L."), \
                            tau_(e^- -> nu gamma) & >= 6.6 times 10^28 " yr" quad (90% " C.L.")
$
电荷严格守恒时，电子作为最轻的带电粒子是稳定的。#link("https://pdg.lbl.gov/2025/reviews/rpp2025-rev-conservation-laws.pdf")[Particle Data Group，Tests of Conservation Laws]。#link("https://doi.org/10.1103/PhysRevLett.115.231802")[Borexino Collaboration，Phys. Rev. Lett. *115*, 231802（2015）]。

荷守恒是$"U"(1)$规范变换不变性（gauge invariance）的必然结果。

// QED2，第16–18页。以 q 保留电荷符号，q_e=-e。规范函数重标度为 psi' = exp(i q alpha) psi。
=== 从全局相位到QED Lagrangian

自由Dirac场的Lagrangian密度为
$
  cal(L)_D = overline(psi)(i gamma^mu partial_mu-m)psi, quad
  overline(psi)=psi^dagger gamma^0
$
对$overline(psi)$变分即得自由Dirac方程。全局$"U"(1)$变换$psi->e^(i q alpha)psi$、$overline(psi)->overline(psi)e^(-i q alpha)$中，常数相位在双线性项中相消。相应的守恒电流和电荷为
$
  J^mu=q overline(psi) gamma^mu psi, quad
  partial_mu J^mu=0, quad Q=integral upright(d)^3 x J^0
$
电子带符号的电荷为$q_e=-e$，所以电子流的电荷密度为$J^0=-e psi^dagger psi$（在量子理论中作为正常序算符理解）。

要求相位可以依赖时空点时，普通导数会作用在相位因子上，自由Dirac项多出一项
$
  cal(L)'_D = cal(L)_D-q overline(psi) gamma^mu psi partial_mu alpha
$
引入规范场$A_mu$及相互作用密度
$
  cal(L)_"int"=-J^mu A_mu=-q overline(psi) gamma^mu psi A_mu
$
由于$J^mu$在局域相位下不变，$A'_mu=A_mu-partial_mu alpha$给出
$
  cal(L)'_"int" = cal(L)_"int" + q overline(psi) gamma^mu psi partial_mu alpha
$
两个附加项相消。等价地可用规范协变导数
$
  D_mu equiv partial_mu+i q A_mu, quad
  D'_mu psi' = e^(i q alpha)D_mu psi
$
从而得到完整的QED Lagrangian密度和耦合的运动方程
$
            cal(L)_"QED" & = overline(psi)(i gamma^mu D_mu-m)psi - 1/4 F_(mu nu)F^(mu nu) \
  (i gamma^mu D_mu-m)psi & =0, quad
                           partial_mu F^(mu nu)=q overline(psi) gamma^nu psi
$
第一式的物质场部分含自由Dirac项和相互作用项。电磁场是带电物质场产生的，同时又作用于物质场。相对论协变允许全局相位对称，局域$"U"(1)$是进一步用于构造相互作用的规范要求。

#figure(
  image("pic/ch5/qed2-nuclear-scattering.png", width: 88%),
  caption: [电子与原子核交换一个光子。两个顶点分别为电子流和原子核电荷流与同一电磁场的耦合。],
)

// QED2，第19页。
=== 相互作用下的Dirac场

在给定外场的单粒子Dirac理论中，$psi^dagger psi$给出电子的位置概率密度。在QED中，$psi$是场算符，其自由场展开含电子湮灭算符与正电子产生算符，$overline(psi)$的展开含电子产生与正电子湮灭算符。相互作用可改变自由粒子基底的占据数，电荷仍守恒。原子束缚态的辐射修正可包含虚光子和虚$e^-e^+$对；对稳定原子的观测仍给出其固定的总电荷。

#figure(
  image("pic/ch5/qed2-nuclear-radiative-corrections.png", width: 48%),
  caption: [电子与重核相互作用时，可在单光子交换的基础上加入更高阶的交换与辐射修正。],
)

// QED2，第15、20页。
=== 标准模型的规范群

QED的电磁规范群为$"U"(1)_"em"$，QCD的色规范群为$"SU"(3)_C$，电弱理论的规范群为$"SU"(2)_L times "U"(1)_Y$。色$"SU"(3)_C$作用于色自由度并决定强相互作用的规范耦合。强子分类的味$"SU"(3)$作用于轻夸克的味，是因夸克质量差与电磁效应而破缺的近似全局对称性。重子数和轻子数属于不同于电荷的相加量，最小标准模型中的相应全局守恒在某些条件下可被量子效应破坏，例如电弱异常可使$B+L$改变。QED的规范耦合是讨论QCD与电弱理论的基础。

#block(breakable: false)[
  *思考题（单选）* 强相互作用场理论的规范变换对称群是

  - A. $"SU"(2)$
  - B. $"SU"(3)$
  - C. $"SU"(2) times "U"(1)$
  - D. $"U"(1)$

  答案为B，具体是色$"SU"(3)_C$。
]

== Feynman图与规则

// QED2，第21页。
=== 交换玻色子与跃迁振幅

设两种粒子$a$和$b$都能与玻色子$V$耦合。弹性散射$a+b->a+b$的最低阶交换图含两个相互作用顶点和一条$V$内线。在动量空间，图的振幅由$a$处的顶点因子、$V$的传播子和$b$处的顶点因子相乘得出。传播子给出场在两点之间传播的量子振幅。$a$与同一场耦合时，也可以作出自行发射并重新吸收$V$的自能图。

#figure(
  image("pic/ch5/qed2-boson-exchange.png", width: 72%),
  caption: [玻色子$V$的两种贡献。左图为$a$的自能图，右图为$a$和$b$交换$V$产生的弹性散射。],
)

// QED2，第22–23页。
=== 从S矩阵展开得到单光子交换

考虑$e^-(p_1)+mu^-(p_2)->e^-(p_3)+mu^-(p_4)$。两个轻子的电荷均为$-e$。为便于区分带电流与自旋量双线性，记
$
  j_ell^mu=overline(psi)_ell gamma^mu psi_ell, quad
  J_ell^mu=-e j_ell^mu, quad ell=e,mu
$
相互作用密度为$cal(L)_"int"=-A_mu (J_e^mu+J_mu^mu)$，由于其中没有时间导数，$cal(H)_"int"=-cal(L)_"int"$。相互作用绘景中的时间演化为
$
  S=T exp[i integral upright(d)^4 x cal(L)_"int" (x)],
  quad S_(f i)=bra(f) S ket(i)
$
连接初末态的二阶项为
$
  S_(f i)^((2))
  = i^2/2! integral upright(d)^4 x integral upright(d)^4 y
  bra(f) T[cal(L)_"int" (x) cal(L)_"int" (y)] ket(i)
$
$T$表示时间排序。一个顶点耦合电子，另一个耦合$μ$子，两种分配给出相同的积分，抵消$1/2!$。电子和$μ$子流的矩阵元分别为
$
   j_e^mu (x) & =overline(u)(p_3) gamma^mu u(p_1)
                e^(i (p_3-p_1) dot.op x) \
  j_mu^nu (y) & =overline(u)(p_4) gamma^nu u(p_2)
                e^(i (p_4-p_2) dot.op y)
$
每项含一个消灭入射粒子和产生出射粒子的矩阵元。两处光子场作收缩，在Feynman规范下得到光子传播子
$
  bra(0) T[A_mu (x) A_nu (y)] ket(0) = i D_(mu nu) (x-y) = integral (upright(d)^4 k)/(2pi)^4
  (-i eta_(mu nu))/(k^2+i epsilon) e^(-i k dot.op (x-y))
$
令$U_e^mu=overline(u)(p_3)gamma^mu u(p_1)$，$U_mu^nu=overline(u)(p_4)gamma^nu u(p_2)$，代入二阶项即
$
  S_(f i)^((2)) & =(i e)^2 integral (upright(d)^4 k)/(2pi)^4
                  U_e^mu (-i eta_(mu nu))/(k^2+i epsilon) U_mu^nu \
                & quad times [integral upright(d)^4 x e^(i(p_3-p_1-k) dot.op x)]
                  [integral upright(d)^4 y e^(i(p_4-p_2+k) dot.op y)]
$
两个顶点的时空积分分别给出$(2pi)^4 delta^((4))(p_3-p_1-k)$和$(2pi)^4 delta^((4))(p_4-p_2+k)$。若把动量转移方向取为从电子到$μ$子，则$q=p_1-p_3=p_4-p_2=-k$，传播子分母中的不变量为$t=q^2$。做掉$k$积分后，连通部分满足
$
  S_(f i)^((2)) & = i (2pi)^4 delta^((4))(p_3+p_4-p_1-p_2) cal(M) \
         cal(M) & = e^2/(t+i epsilon)
                  [overline(u)(p_3)gamma^mu u(p_1)][overline(u)(p_4)gamma_mu u(p_2)]
$
两体散射在质心系中的微分截面为
$
  (upright(d) sigma)/(upright(d) Omega)
  = 1/(64 pi^2 s) (abs(bold(p)_f))/(abs(bold(p)_i)) abs(cal(M))^2,
  quad s=(p_1+p_2)^2
$
对非极化实验，取初态自旋平均、末态自旋求和后的振幅平方。Feynman规则可以直接写出上述振幅的两个流和一个传播子。

// QED2，第24–25页。
=== 线、外腿与典型图

图中的直线表示费米子，箭头指示费米子数流。在约定时间向右的图中，粒子箭头与时间同向，反粒子箭头与时间反向。光子常画成波线，胶子画成螺旋线，$W$、$Z$可按约定画成虚线或波线，用粒子标签区分。入射和出射粒子的线叫外腿，其四动量在质壳上，外态还带有自旋或偏振信息。两个顶点之间的内线按传播子处理，内线四动量由顶点守恒条件和环路积分确定。

#figure(
  image("pic/ch5/qed2-line-notation.png", width: 73%),
  caption: [费米子直线及光子、胶子、$W$和$Z$的线型约定。],
)
#figure(
  image("pic/ch5/qed2-loop-examples.png", width: 79%),
  caption: [电子与原子核交换光子、电子自能、光子真空极化及含一个真空极化插入的电子与原子核散射。],
)

电子自能来自电子线上发出并再吸收虚光子的环路。光子真空极化图中的闭合电子线表示电子–正电子环，可作为修正插入光子传播子。对同一组外态，所有相关图的振幅先相加再取模平方，因而可以互相干涉。

// QED2，第26–27页。
=== 非相对论散射与Yukawa势的Fourier变换

质量为$M$的散射中心提供静态中心势。忽略它的反冲，设入射粒子$a$的耦合为$g$，力心的耦合为$g_0$，媒介子质量为$m$。粒子的势能为$g phi(r)$，初末态用平面波近似。此段以$p_1,p_2$标记$a$的初、末动量，定义三动量转移$bold(q)=bold(p)_2-bold(p)_1$。最低阶Born近似给出*散射振幅正比于势的Fourier变换*
$
  f(bold(q)) prop braket(psi_f, g phi, psi_i)
  = g integral e^(i bold(q) dot.op bold(r)) phi(r) upright(d)^3 r
$
这里略去外态归一化与散射振幅的整体常数。平面波相位也可以取共轭约定，球对称势使Fourier变换在$bold(q)->-bold(q)$下不变。

#figure(
  image("pic/ch5/qed2-static-exchange.png", width: 43%),
  caption: [在静态散射中心的近似下，粒子$a$通过质量为$m$的媒介子交换动量。],
)

令$q_3=abs(bold(q))$，把极轴取在$bold(q)$方向，令$z=cos theta$。对方位角和极角积分，
$
  f(bold(q)) & =2pi g integral_0^infinity upright(d)r r^2 phi(r)
               integral_(-1)^1 upright(d)z e^(i q_3 r z) \
             & =4pi g integral_0^infinity upright(d)r r^2 phi(r)
               (sin(q_3 r))/(q_3 r)
$
有质量媒介子对应的Yukawa势和力程为
$
  phi(r)=g_0/(4pi r) e^(-r/R)=g_0/(4pi r)e^(-m r), quad R=1/m
$
代入后有
$
  f(bold(q)) & =g_0 g integral_0^infinity upright(d)r e^(-m r) (sin(q_3 r))/q_3 \
             & =g_0 g/(2 i q_3) [1/(m-i q_3)-1/(m+i q_3)] \
             & = (g_0 g)/(abs(bold(q))^2+m^2)
$
取$m->0$恢复Coulomb势交换的$1/abs(bold(q))^2$因子。

// QED2，第28–30页。第28页“顶点能量、动量不守恒”更正为各顶点四动量守恒，内线可离壳。
=== 相对论散射与传播子

散射中心质量$M$有限时，和粒子$a$*同时交换能量和三动量*。在图示的标号下，$p_1+p_3=p_2+p_4$，即
$
  E_1+E_3=E_2+E_4, quad
  bold(p)_1+bold(p)_3=bold(p)_2+bold(p)_4
$
定义四动量转移$k=p_2-p_1=p_3-p_4$，得到
$
  t=k^2=(E_2-E_1)^2-abs(bold(p)_2-bold(p)_1)^2
  =(E_4-E_3)^2-abs(bold(p)_4-bold(p)_3)^2
$
#figure(
  image("pic/ch5/qed2-relativistic-exchange.png", width: 35%),
  caption: [质量有限的散射中心可以反冲，两个顶点都满足四动量守恒。],
)

每个顶点都满足四动量守恒。对*内线*，可以有$k^2 != m^2$，称为*离壳*，其图示对应*虚粒子*。$t$是内线四动量的Lorentz不变量，媒介子的质量平方是传播子极点处的$m^2$。虚粒子是微扰展开中传播子的记号，不对应可单独探测的自由传播粒子或可测的寿命。

相对论标量交换的动量依赖可写为，散射振幅的相对论形式以及传播子的贡献
$
  f(t)=(g_0 g)/(m^2-t), quad Pi(t)=1/(m^2-t)
$
这里保留分母的动量依赖，按实际场的Feynman规则还要乘$i$因子、$i epsilon$处方和相应的自旋张量。静态极限$k^0 approx 0$给出$t approx -abs(bold(q))^2$，于是恢复Yukawa势的结果。散射截面或衰变宽度由全振幅的模平方与相空间共同决定。

#block(breakable: false)[
  *思考题（单选）* 若图中1、2是质量相同的入射和出射粒子，四动量转移$t$满足

  - A. $t>0$
  - B. $t<0$
  - C. $t<=0$
  - D. 都有可能

  答案为C。质量为$m_a>0$时，在$p_1$的静止系，$t=2m_a (m_a-E_2)<=0$，零转移时取等号。两个质量都为零的外动量也满足$t=-2 E_1 E_2(1-cos theta)<=0$。
]

// QED2，第31–34页。
=== 电磁顶点与微扰阶数

带电费米子$f$的电荷为$q_f=z e$，相互作用密度为
$
  -q_f A_mu overline(psi)_f gamma^mu psi_f
$
$overline(psi)_f gamma^mu psi_f$是矢量流，与经典电磁势的量子对应的 $A_mu$ 反应，电磁四势 $A_mu$ 是由于另一个带电费米子产生的光子场。

图中入、出射费米子通过$u(p_i)$与$overline(u)(p_f)$接在顶点，内部光子场可与另一带电流耦合。一个顶点的精确因子是$-i q_f gamma^mu$。由于$alpha=e^2/(4pi)$，固定$z$时顶点耦合与$z sqrt(alpha)$成正比。

#figure(
  image("pic/ch5/qed2-qed-vertex.png", width: 79%),
  caption: [费米子与光子相互作用顶点的示意。图中的$z sqrt(alpha)$表示耦合强度的比例关系。],
)
#figure(
  image("pic/ch5/qed2-ordering.png", width: 54%),
  caption: [电子–$μ$子散射的同一个协变交换图可画成不同形状。图形上各线的斜率或长度不决定动量和传播时间。],
)

电子和$μ$子的树图由两个电磁顶点与一条光子传播子组成，外态四动量固定时内线转移也随之固定。
$
  cal(M) prop (sqrt(alpha) A_mu overline(psi)_e gamma^mu psi_e)
  (sqrt(alpha) A_nu overline(psi)_mu gamma^nu psi_mu)
  (1/(-t))
  prop alpha/(m_gamma^2-t)
$
$m_gamma=0$，传播子的标量分母与$1/(-t)$同阶，振幅正比于$e^2$或$alpha$，最低阶截面正比于$alpha^2$。一个Feynman图给出微扰展开的一项。同一过程的多图振幅及各阶修正都可以有贡献，耦合小时高阶项通常受到额外耦合因子的抑制。

#block(breakable: false)[
  *思考题（多选）* 关于某一个Feynman图，下列说法正确的是

  - A. 代表某个反应的全部跃迁振幅
  - B. 代表某个反应的部分跃迁振幅
  - C. 是$S$矩阵元按相互作用项进行微扰展开中的某一项
  - D. 如果耦合常数小，高阶Feynman图贡献较小

  答案为B、C、D。D指微扰展开可用时按耦合常数计数的通常情形。
]

// QED2，第35页。原 t 道说明误复制了 s 道的湮灭过程。
=== Mandelstam变量与交换道

对过程$A(p_1)+B(p_2)->C(p_3)+D(p_4)$，从这里恢复统一的初态$p_1,p_2$和末态$p_3,p_4$标号，
$
  s=(p_1+p_2)^2, quad t=(p_1-p_3)^2, quad u=(p_1-p_4)^2
$
$s$是质心系总能量平方，$t$和$u$分别是直接与交叉四动量转移的平方，并有$s+t+u=m_1^2+m_2^2+m_3^2+m_4^2$。

#figure(
  image("pic/ch5/qed2-channels.png", width: 64%),
  caption: [左图是$e^-e^+ -> mu^-mu^+$的$s$道湮灭，右图是$e^-mu^- -> e^-mu^-$的$t$道交换。],
)

- $s$道中，虚光子承载粒子–反粒子初态的总四动量$q=p_1+p_2$，$q^2=s>0$为*类时*，再在另一顶点耦合至末态粒子对。
- $t$道中，一个带电粒子将$q=p_1-p_3$传递给另一个带电粒子。弹性散射中有限角度对应的四动量转移满足$q^2=t<0$，为*类空*，零转移时$t=0$。

// QED2，第36–37页。统一以入射电子和出射电子夹角定义 theta，并更正 t、u 对应的半角函数。
=== Feynman规则与电子–$μ$子散射截面

动量空间的QED规则如下，光子传播子取Feynman规范。

#figure(
  table(
    columns: (1fr, 1fr),
    align: (left, center),
    table.header([图元], [振幅因子]),
    [入射费米子、出射费米子], [$u(p)$、$overline(u)(p)$],
    [入射反费米子、出射反费米子], [$overline(v)(p)$、$v(p)$],
    [入射光子、出射光子], [$epsilon_mu(p)$、$epsilon_mu^*(p)$],
    [光子传播子], [$(-i eta_(mu nu))/(k^2+i epsilon)$],
    [费米子传播子], [$(i (gamma^rho k_rho + m))/(k^2-m^2+i epsilon)$],
    [QED顶点], [$-i q_f gamma^mu$],
  ),
  caption: [QED外腿、传播子与顶点的动量空间规则。],
)

对每一图，在费米子线上按费米子数流排列旋量与矩阵、收缩指标，在各顶点守恒四动量。对每个独立环路动量按$(upright(d)^4 k)/(2pi)^4$积分，闭合费米子环带一个负号；交换相同的外部费米子时计入相应的相对负号。把相同初末态的各图振幅相加。

#figure(
  image("pic/ch5/qed2-muon-scattering.png", width: 57%),
  caption: [电子流、光子传播子和$μ$子流构成的树级$t$道图。下文把度规统一记为$eta_(mu nu)$，并保留传播子的$i epsilon$。],
)

对电子和$μ$子，两顶点因子均为$+i e gamma^mu$。直接写出
$
  i cal(M)
  =[overline(u)(p_3)(i e gamma^mu)u(p_1)]
  (-i eta_(mu nu))/(t+i epsilon)
  [overline(u)(p_4)(i e gamma^nu)u(p_2)]
$
这与$S$矩阵二阶展开的连通振幅一致。略去离开$t=0$极点的$i epsilon$。非极化时，取入射两粒子自旋的$1/4$平均并对末态自旋求和，用完备性关系$sum_r u_r (p) overline(u)_r (p)=gamma^rho p_rho+m$。记
$
  T_(a b)^(mu nu)(m) & = upright("tr")[(gamma^rho p_(a rho)+m) gamma^mu
                         (gamma^lambda p_(b lambda)+m) gamma^nu] \
                     & =4[p_a^mu p_b^nu+p_a^nu p_b^mu-(p_a dot.op p_b-m^2)eta^(mu nu)]
$
那么
$
  overline(abs(cal(M))^2)
  =e^4/(4 t^2) T_31^(mu nu)(m_e) T_(42 mu nu)(m_mu)
$
在高能运动学中可忽略轻子质量时，迹收缩给出
$
  T_31^(mu nu)(0) T_(42 mu nu)(0) & approx 32[(p_3 dot.op p_4)(p_1 dot.op p_2)
                                      +(p_3 dot.op p_2)(p_1 dot.op p_4)] \
                                  & approx 8(s^2+u^2) \
          overline(abs(cal(M))^2) & approx 2 e^4 (s^2+u^2)/t^2
$
质量修正的比较应使用质量平方，例如$s,-t >> m_e^2,m_mu^2$的区域可采用这一近似。

在质心系的无质量近似下，各外粒子的能量均为$E$。以$theta$表示入射电子与出射电子的夹角，则
$
  s & =4E^2 \
  t & approx -2 p_1 dot.op p_3=-2E^2(1-cos theta)
      =-4E^2 sin^2(theta/2) \
  u & approx -2 p_1 dot.op p_4=-2E^2(1+cos theta)
      =-4E^2 cos^2(theta/2)
$
这个角度约定与$t$道的前向极限$t->0$一致。代入得
$
  overline(abs(cal(M))^2)
  approx 2e^4 (1+cos^4(theta/2))/(sin^4(theta/2))
$
弹性散射有$abs(bold(p)_f)=abs(bold(p)_i)$，两种轻子可区分，于是
$
  (upright(d)sigma)/(upright(d)Omega) & = 1/(64 pi^2 s) overline(abs(cal(M))^2) \
                                      & approx e^4/(32 pi^2 s) (s^2+u^2)/t^2
                                        = alpha^2/(2s)(s^2+u^2)/t^2
$

// QED2，第38–39页。
#block(breakable: false)[
  *思考题（多选）* 电磁相互作用中每个顶点贡献的振幅正比于

  - A. $q^2$
  - B. $alpha$
  - C. $sqrt(alpha)$
  - D. $q$

  答案为C、D。这里$q$表示费米子的带符号电荷。固定其电荷数$z$时，有$q=z e=z sqrt(4 pi alpha)$。
]

#figure(
  image("pic/ch5/qed2-positron-scattering.png", width: 31%),
  caption: [电子–正电子弹性散射的$t$道贡献。该过程还存在$s$道湮灭图。],
)

对单光子交换的树图，每个顶点贡献一个电荷因子，内部光子线给出分母依赖$1/(-t)$及Lorentz指标收缩。对给定的真实外态，用完整振幅的模平方和相空间即可计算轻子散射截面。

// 来源：files/第五章2026-秋-QED3.pdf，第1–50页。第1页为目录。
// 第2页复习承接 Feynman 规则。源页写 -i cal(M)，本章统一把图给出的连通矩阵元记为 i cal(M)。
在 $e^-(p_1)+mu^-(p_2) arrow e^-(p_3)+mu^-(p_4)$ 的树图中，$q=p_1-p_3=p_4-p_2$，$t=q^2$ 由外线动量固定。取 $e>0$，两种轻子的电荷皆为 $-e$，
$
  i cal(M)_t =
  [overline(u)(p_3)(i e gamma^mu)u(p_1)]
  (-i eta_(mu nu)/t)
  [overline(u)(p_4)(i e gamma^nu)u(p_2)]
$
两端分别为电子流和μ子流。质心系的二体微分截面为
$d sigma / d Omega = (p_f / p_i) abs(cal(M)_(f i))^2 / (64 pi^2 s)$，其中无极化时对初态自旋平均、对末态自旋求和。光子线上插入圈图后，$q$ 仍由外线固定，同时新增的圈动量需要积分。

== 无穷大问题与重整化 <qed-renormalization>

// 第3–8页；Halzen 与 Martin, Quarks and Leptons, §7.2；Griffiths, Introduction to Elementary Particles, §7.9。
=== 微扰展开与真空极化

固定初、末态的粒子种类和动量后，微扰展开的每一项由相应阶数的 Feynman 图给出。每幅图依 Feynman 规则给出一个分振幅，同一初、末态的分振幅应先相加。以电子在核电荷 $Z e$ 上的散射为例，树图振幅正比于 $e^2$，即 $alpha=e^2/(4 pi)$ 的领头阶（leading order，LO）。一个虚圈通常多出两个 QED 顶点，振幅正比于 $e^4$，即 $alpha^2$ 的次领头阶（next-to-leading order，NLO）。
#figure(image("pic/ch5/qed3-expansion.png", width: 78%), caption: [给定电子–原子核散射初、末态的分振幅及其高阶图])
#figure(
  image("pic/ch5/qed3-lo-nlo.png", width: 70%),
  caption: [领头树图和三类虚圈修正。(a) 光子真空极化，(b) 顶点修正，(c) 两侧的电子自能],
)

以 $u_i,u_f$ 分别表示入射、出射电子旋量，重核外源的电流为 $j^nu$。树级振幅是
$
  - i cal(M)^(0)=(i e overline(u)_f gamma^mu u_i)
  (-i eta_(mu nu)/q^2)(-i j^nu (q))
$
在真空极化修正中，虚光子与闭合的虚电子–正电子圈耦合。两段光子线携带相同的动量 $q$，圈中两段费米子线的动量可取 $p$ 和 $q-p$，并对 $p$ 积分。闭合费米子圈带来 $-1$。令
$
  S_F (p) = i ((gamma^a p_a)+m)/(p^2-m^2+i epsilon),
  quad D_(mu nu)(q) = -i eta_(mu nu)/(q^2+i epsilon)
$
则一圈项写成
$
  i cal(M)_("vp") & =
                    (i e overline(u)_f gamma^mu u_i) D_(mu a)(q)
                    I^(a b)(q) D_(b nu)(q) (-i j^nu(q)), \
       I^(a b)(q) & =
                    -integral (d^4 p)/(2 pi)^4
                    upright("tr")[ (i e gamma^a) S_F (p) (i e gamma^b) S_F (p-q)]
$
圈上反向携带 $q-p$ 的线，若按费米子流定向，传播子中的动量为 $p-q$。规范不变性要求光子二维点函数对 $q$ 横向。按这里的符号约定，圈张量正比于 $-i(q^2 eta^(a b)-q^a q^b) I(q^2)$。夹在守恒电流之间时只剩下 $-i q^2 eta^(a b)I(q^2)$ 一项。
$
  I^(a b)(q) = -i (q^2 eta^(a b)-q^a q^b) I(q^2)\
  I(q^2) = integral (d^4 p)/(2 pi)^4
  (e^2 upright("tr")[(gamma^a p_a+m) gamma^b (gamma^c (p_c-q_c)+m)] eta_(a b))/((p^2-m^2+i epsilon)((p-q)^2-m^2+i epsilon))
$
#figure(image("pic/ch5/qed3-loop-integrand.png", width: 32%), caption: [真空极化图中的传播子、顶点和动量标记])

电子与原子核($Z e$)相互作用，定义截止上限；一圈积分的标量因子可用能标 $M$ 截断写为
$
  I(q^2) =
  alpha/(3 pi) integral_(m^2)^(M^2) (d p^2)/p^2
  - (2 alpha)/pi integral_0^1 d z z(1-z)
  ln(1 - (q^2 z(1-z))/m^2 - i epsilon)
$
当 $M arrow infinity$，第一项对数紫外发散。

对类空动量 $-q^2 ≫ m^2$，保留主对数有
$
  I(q^2) approx alpha/(3 pi) ln(M^2/(-q^2))
$
对 $abs(q^2) ≪ m^2$ 则展开参数积分，
$
  I(q^2) = alpha/(3 pi) ln(M^2/m^2)
  + alpha/(15 pi) q^2/m^2 + O((q^2/m^2)^2)
$
这两个近似适用于各自的动量区域。$M$ 也常记为 $Lambda$，引入它是为了暂时保留有限的积分表达式。

=== 电荷、质量和外线重整化

对静止重核，取 $j^0(q)=Z e$，$bold(j)=bold(0)$。树图和真空极化相加，在低动量展开中得到
$
  - i cal(M) & = (i e overline(u)_f gamma_0 u_i) (-i/q^2)
               [1-alpha/(3 pi) ln(M^2/m^2)-alpha/(15 pi) q^2/m^2+O(e^4)](-i Z e)
$
把紫外发散项放入重新定义的电荷(或耦合常数）的步骤称为*重整化*
$
         e_R & equiv e [1-e^2/(12 pi^2) ln(M^2/m^2)]^(1/2) \
  - i cal(M) & = (i e_R overline(u)_f gamma_0 u_i) (-i/q^2)
               [1-e_R^2/(60 pi^2) q^2/m^2](-i Z e_R)
$
如果$M -> oo$，无穷大问题被吸收到一个重新定义的“有效”量。

上式略去更高阶的 $q^2/m^2$ 和圈图项。用测量确定的 $e_R$ 表达结果后，对数发散进入裸参数和重整化参数之间的关系。去除正则化截断是逐阶进行的极限，平方根式本身是有限阶表达式。

*电荷的重整化因子由同一条光子线的真空极化给出，与外线上是电子还是$μ$子无关*。各带电轻子和夸克都可在圈中贡献。在 $e^- mu^- arrow e^- mu^-$ 中，
$
  i cal(M) =
  (i e overline(u)_e gamma^mu u_e)
  (-i eta_(mu nu)/q^2)(1+ dots)
  (i e overline(u)_mu gamma^nu u_mu)
$
把各端裸电荷换成 $e_R$ 可吸收真空极化的共同紫外因子，剩余有限部分依赖于动量。电子和$μ$子带同量电荷，测量也检验这一普适性。
#figure(
  image("pic/ch5/qed3-lepton-polarization.png", width: 43%),
  caption: [电子–$μ$子散射的真空极化图，可在光子线上插入其他带电费米子圈],
)

Ward–Takahashi 恒等式给出 $Z_1=Z_2$。其中$Z_1$是顶点重整化因子，$Z_2$是费米子场的重整化因子。两者对电荷重整化的紫外因子逐阶抵消，最终电荷重整化由光子场因子 $Z_3$ 决定。顶点和自能修正仍可各自含有紫外项、有限项或红外项。
- 电荷修正只来自于真空极化的贡献
- 在紫外发散区间，顶点修正和自能修正的两个过程精确相互抵消
- 在更高阶的修正中，顶点修正和自能修正的紫外发散也都相互抵消
- 红外发散无法抵消
// 第9页。源页将两侧自能插入画在同一幅图中，顶点式也保留原动量约定。
=== 顶点、自能与红外正则化

把顶点换成含一圈修正的 $Gamma_mu^(("1-loop"))(p_f,p_i)$ 时，振幅的一部分形如
$
  - i cal(M)_("vertex") tilde.op
  overline(u)(p_f) Gamma_mu^(("1-loop"))(p_f,p_i)u(p_i)
  (-i eta^(mu nu)/q^2)(-i j_nu (q))
$
低动量展开下，重整化后的电流顶点为
$
  -e overline(u)_f
  { gamma_mu [1+alpha/(3 pi) q^2/m^2 (ln(m/m_gamma)-3/8)]
    - alpha/(2 pi) (i sigma_(mu nu) q^nu)/(2 m) }u_i
$
#figure(image("pic/ch5/qed3-vertex.png", width: 19%), caption: [光子线上出现一圈修正的电子顶点])

电子自能 $Sigma(p)$ 插入前后的传播子满足
$
  i/(gamma^a p_a-m_0) arrow i/(gamma^a p_a-m_0-Sigma(p))
  approx Z_2 i/(gamma^a p_a-m),
  quad m=m_0+delta m
$
例如在入射电子腿上，截肢和取极点留数之前的自能插入形式是
$
  overline(u)(p_f)(i e gamma^mu)
  S_0(p_1)(-i Sigma(p_1))u(p_i)
  D_(mu nu)(q)(-i j^nu)
$
其中 $S_0(p_1)=i/(gamma^a (p_1)_a-m_0+i epsilon)$。外线传播子有极点，须先按留数处理再取在壳极限；另一侧的自能插入也要计入。相应的场强因子为
$
  Z_2 approx 1-alpha/(2 pi)
  (ln(Lambda^2/m^2)+2 ln(m_gamma/m)+dots)
$
#figure(image("pic/ch5/qed3-self-energy.png", width: 31%), caption: [入射与出射电子线各自的自能插入])

令光子暂时具有很小的质量 $m_gamma$ 可以分离红外发散。$m_gamma arrow 0$ 时，单独的虚光子贡献出现红外对数。对分辨率有限的散射测量，同时纳入不可分辨的实软光子发射，其红外项才与虚修正合并而给出有限的可观测量。

== Lamb 位移与反常磁矩的 QED 解释 <qed-radiative-observables>

// 第10–11页；Halzen 与 Martin, Quarks and Leptons, §7.2。
=== Lamb 位移

低动量展开中的真空极化项给 Coulomb 势增加一个接触项。用三维 Dirac $delta$ 函数写成
$
  V(r) = - (Z e_R^2)/(4 pi r) - (Z e_R^4)/(60 pi^2 m^2) delta^3(bold(r)) \
  Delta E_(n l) = - (Z e_R^4)/(60 pi^2 m^2) bra(n l) delta^3(bold(r)) ket(n l)
$
只有 $l=0$ 的 $s$ 态在原点有非零波函数。对氢原子（$Z=1$），取 $alpha_R=e_R^2/(4 pi)$ 和 $italic("Ry")=m alpha_R^2/2$，忽略约化质量修正，
$
  Delta E_(n l) =
  - (e_R^4)/(60 pi^2 m^2) abs(psi_(n 0)(0))^2 delta_(l 0)
  = -(8 alpha_R^3)/(15 pi n^3) italic("Ry") delta_(l 0)
$
氢 $2 S_(1/2)-2 P_(1/2)$ 位移的典型近似分解为真空极化 $-27 "MHz"$、电子自能的质量重整化贡献 $+1017 "MHz"$、反常磁矩贡献 $+68 "MHz"$，共约 $1058 "MHz"$。主要贡献来自*电子自能*；各项的划分依赖所取的计算组织方式。
#figure(image("pic/ch5/qed3-lamb-contributions.png", width: 88%), caption: [氢 Lamb 位移的三类辐射修正及其近似频移])

=== 电子的 $g-2$

将树级 Dirac 电流用 Gordon 恒等式分解，沿用上一节的 $q=p_i-p_f$，电子的顶点修正为
$
  -e overline(u)_f Gamma_mu^(("1-loop"))(p_f,p_i)u_i\
  = -e overline(u)_f
  { gamma_mu [1+alpha/(3 pi) q^2/m^2 (ln(m/m_gamma)-3/8)]
    - alpha/(2 pi) (i sigma_(mu nu) q^nu)/(2 m) }u_i
$
顶点修正导致磁矩的额外修正
$
  -e overline(u)_f gamma_mu u_i =
  -e/(2 m) overline(u)_f [(p_f+p_i)_mu-i sigma_(mu nu) q^nu]u_i
$
静态极限下，顶点的一圈 Pauli 项把自旋耦合系数乘以 $1+alpha/(2 pi)$。电子的磁矩算符以及相应的 $g$ 因子是
$
  bold(mu)_e=-e/(2 m)(1+alpha/(2 pi))bold(sigma),
  quad g_e=2+alpha/pi,
  quad a_e equiv (g_e-2)/2=alpha/(2 pi)
$
$alpha/(2 pi)$ 是 Schwinger 的最低阶 QED 修正。早期结果曾将理论 $a_e=(1 159 655.4 plus.minus 3.3) times 10^(-9)$ 和实验 $a_e=(1 159 657.7 plus.minus 3.5) times 10^(-9)$ 比较，两者在当时精度内一致。*电子磁矩的主要贡献来自于电子的顶点修正*。
// #figure(
//   image("pic/ch5/qed3-schwinger.png", width: 49%),
//   caption: [Schwinger 墓碑上刻有最低阶反常磁矩系数 $alpha/(2 pi)$],
// )

// 第12–13页。2020 年理论白皮书与 Fermilab 最终实验各自按版本注明。
=== $μ$子的 $g-2$

$μ$子质量约为电子的 $207$ 倍。在由同一高能标 $Lambda_("NP")$ 控制、且轻子耦合可比的模型中，新物理的偶极矩贡献常估算为
$
  a_l^(("NP")) tilde.op c m_l^2/Lambda_("NP")^2,
  quad (Delta a_mu^(("NP")))/(Delta a_e^(("NP"))) tilde.op
  (m_mu/m_e)^2 approx 207^2 approx 4.3 times 10^4
$
最低阶有 $a_l=alpha/(2 pi)+a_l^(("NP"))+dots$，这解释了μ子磁矩对这类新物理的灵敏度。精密预言还包括更高圈的 QED 贡献、含其他轻子的圈、强子贡献和电弱贡献。以电子的展开为例，
$
  g_e/2 & = 1+C_2 (alpha/pi)+C_4 (alpha/pi)^2+C_6 (alpha/pi)^3 \
        & quad + C_8 (alpha/pi)^4+C_10 (alpha/pi)^5
          + a_(mu tau)+a_("hadronic")+a_("EW")
$
$a_(mu tau)$ 表示质量依赖的其他轻子圈项。五圈 QED 对应 $alpha^5$，也称按电荷 $e$ 展开的第十阶；同一阶通常包含多幅 Feynman 图。
#figure(
  image("pic/ch5/qed3-anomaly-corrections.png", width: 90%),
  caption: [电子反常磁矩的高阶 QED、其他轻子圈、电弱和强子修正示意],
)

2020 年 Muon $g-2$ Theory Initiative 白皮书将五圈 QED、依赖 $e^+e^- arrow "hadrons"$ 数据的强子真空极化、电弱修正及格点 QCD 等输入结合，得到当时的标准模型预言
$
  a_mu^(("SM")) & = a_mu^(("QED"))+a_mu^(("EW"))
                  +a_mu^(("HVP, LO"))+a_mu^(("HVP, NLO"))+a_mu^(("HVP, NNLO")) \
                & quad +a_mu^(("HLbL"))+a_mu^(("HLbL, NLO")) \
                & = 116 591 810(43) times 10^(-11)
$
其中 HVP 为强子真空极化，HLbL 为强子光–光散射。#link("https://arxiv.org/abs/2006.04822")[T. Aoyama 等，Physics Reports 887 (2020), 1–166]。
#figure(
  image("pic/ch5/qed3-muon-sm.png", width: 100%),
  caption: [μ子反常磁矩中高阶 QED、强子真空极化和强子光–光散射贡献的代表图组],
)

Fermilab 实验的全部运行数据合并给出
$
  a_mu^(("FNAL")) =
  (116 592 070.5 plus.minus 11.4_"stat."
    plus.minus 9.1_"syst."
    plus.minus 2.1_"ext.") times 10^(-11)
$
三项误差分别来自统计、实验系统效应和外部常数。该数值是 Fermilab 实验的最终组合值。#link("https://arxiv.org/abs/2606.17323")[Muon $g-2$ Collaboration，最终测量报告]。
相同的结果写作 $116 592 0705(148) times 10^(-12)$，加入 Brookhaven 结果后的实验世界平均为 $116 592 0715(145) times 10^(-12)$。#link("https://muon-g-2.fnal.gov/result2025.pdf")[Fermilab 2025 年 Run 1–6 公布结果]。

理论比较取决于强子真空极化的评估。2025 年 Theory Initiative 更新采用格点 QCD 结果评估领头阶强子真空极化，得 $a_mu^(("SM"))=116 592 033(62) times 10^(-11)$，与上述实验世界平均相差约 $0.6$ 个标准差。#link("https://doi.org/10.1016/j.physrep.2025.08.002")[R. Aliberti 等，2025 年标准模型预言更新]。

== 精细结构常数的跑动 <qed-running-alpha>

量子场论中遇到的无限大问题由*重整化*来解决。在QED中，两个量——*电荷和质量*——需要重整化。精细结构常数也需要做相应修正
$
  alpha = e^2/(4 pi)
$

// 第14–20页。对数公式统一用正的尺度平方 K²=|q²|。第23–25、34–35页图保留源图的 Q² 记号。
=== 裸电荷、参考尺度与真空屏蔽

电荷和质量是 QED 中需要由实验输入确定的参数，场强也需要相应的重整化。光子自能可在传播子上重复插入，其几何级数给出随动量变化的等效电荷。实验上观察的电荷是所有这些圈图过程（光子自能）之和。

设 $e_0$ 为裸电荷，$alpha_0=e_0^2/(4 pi)$。在扣除点 $q^2=-mu^2$，
$
   e(mu^2) & =e_0 [1+e_0^2 A_1(mu^2)+e_0^4 A_2(mu^2)+dots] \
           & =e_0 [1-1/2 I(-mu^2)+O(e_0^4)] \
  e^2(K^2) & approx e_0^2/(1+I(q^2)),
             quad K^2 equiv abs(q^2)
$
其中 $q$ 是光子线的四动量，$I(q^2)$是圈图积分，$mu$是参考尺度，$K$是动量转移的绝对值。实验上测得的电荷是 $e(mu^2)$，而不是裸电荷 $e_0$。在低动量转移下，$e(mu^2)$ 与经典库仑定律一致。随着动量转移增大，真空极化的屏蔽效应减弱，等

#figure(
  image("pic/ch5/qed3-effective-charge.png", width: 65%),
  caption: [在参考尺度 $mu$ 上把光子自能圈重求和，$e_0$ 为裸电荷，$e$ 为测得的重整化电荷],
)
#figure(
  image("pic/ch5/qed3-effective-coupling.png", width: 82%),
  caption: [有效电磁耦合与树图、顶点圈和真空极化圈的关系。电荷紫外因子的确定仍需合并电子场修正],
)

只含电子圈时，类空高能近似取
$
     Pi(K^2) & =1/(3 pi) ln(K^2/M^2) \
  alpha(K^2) & =alpha_0/(1-alpha_0 Pi(K^2)), quad
               alpha^(-1)(K^2) approx alpha_0^(-1)-Pi(K^2)
$
把它与参考点 $K^2=mu^2$ 的实验输入相减，
$
  alpha^(-1)(K^2)-alpha^(-1)(mu^2)
  approx Pi(mu^2)-Pi(K^2)=-1/(3 pi) ln(K^2/mu^2) \
  alpha(K^2) approx alpha(mu^2)/(1-alpha(mu^2)/(3 pi) ln(K^2/mu^2))
$
两个尺度之间的变化*消去了任意截断* $M$。$mu$ 具有能量量纲，是约定选取的扣除尺度；需从实验确定的是该尺度上的耦合 $alpha(mu^2)$，或与它等价的边界条件。其他基本相互作用的重整化耦合也随尺度跑动，各自由相应理论确定变化规律。

介质分子在电荷周围发生极化，反号电荷偏向中心，削弱较远处感受到的电场。真空极化也可以用屏蔽图像来理解。以电子为中心，*虚正电子*一侧偏向中心，虚电子一侧偏外。对给定的*散射构型*，提高动量转移可缩短分辨距离，探测到的屏蔽减少，等效电荷增大。
#figure(
  grid(
    columns: (1fr, 1.5fr),
    gutter: 1em,
    align: center + horizon,
    image("pic/ch5/qed3-dielectric-screening.png", width: 100%),
    image("pic/ch5/qed3-vacuum-screening.png", width: 100%),
  ),
  caption: [左为电介质中中心电荷的屏蔽。右为真空极化及长、短距离探针对电子电荷的分辨示意],
)

=== 带电粒子阈值和实验输入

对于散射实验的有效耦合常数，也随距离改变，量化来说是四动量转移的平方$K^2$。
- 所有基本相互作用的耦合常数$alpha$都是$K^2$的函数。这些函数都由相应理论的重整化来确定，都存在一个要由实验来确定的标度常数。
- 如果仅考虑一种带电费米子，电子。真空涨落仅包含虚的正负电子对。
- $μ$即为要由实验来确定的标度常数，具有能量量纲。
- 耦合常数仅与四动量转移平方的绝对值有关，与其符号无关。

在一个活跃味数固定的尺度区间内，用 $z_f$ 代替单一电子圈的因子 $1$。求和中 $Q_f$ 以 $e$ 为单位，轻子的色重数为 $1$，夸克为 $3$。领头对数下，
$
              z_f & =sum_f N_(c,f) Q_f^2 \
       alpha(K^2) & approx alpha(mu^2)/(1-z_f alpha(mu^2)/(3 pi) ln(K^2/mu^2)) \
  alpha^(-1)(K^2) & approx alpha^(-1)(mu^2)-z_f/(3 pi) ln(K^2/mu^2)
$
$K>2m_f$ 可用作计入该费米子的粗略判据。例如 $10 "GeV"<K<100 "GeV"$ 时，
$
  z_f=3_"leptons"+3 (4/9) times 2_(u,c)+3 (1/9) times 3_(d,s,b)
  =20/3 approx 6.67
$
#figure(image("pic/ch5/qed3-active-loops.png", width: 33%), caption: [真空极化中的其他带电轻子及夸克圈])

因此 $alpha^(-1)$ 对 $ln(K^2/mu^2)$ 近似分段线性，跨过新的活跃味区间时斜率改变。精确的类空真空极化对阈值的过渡是平滑的，类时 $q^2>4m_f^2$ 的函数有支割并可出现吸收虚部。因此以 $abs(q^2)$ 统一能标的写法是领头对数近似，分析类时实验时需使用相应的解析延拓和阈值效应。

// 第21页。课堂单选题，1分。
*单选题*　在以上微扰近似适用的范围内，$alpha(K^2)$ 随 $K^2$ 增大如何变化？

A. 变小　　B. 变大　　C. 说不清楚　　D. 都有可能

答案 B。增大 $K$ 使分母减小，因此 $alpha(K^2)$ 增大。

// 第22页。原历史值及 2007 年勘误。
实验测量的是一定能标上的截面、磁矩等可观测量，再由 QED 计算抽取 $alpha$。2006 年单电子量子回旋器的磁矩测量相对精度约 $0.7 times 10^(-12)$，结合包含 $891$ 幅八阶（四圈）图的 QED 计算，曾得到
$
  alpha^(-1)(0)=137.035999710 plus.minus 0.000000096
  quad ("2006 年原发表值")
$
相对不确定度为 $0.70 times 10^(-9)$。2007 年对八阶 QED 计算的更正将这一反推结果修订为 $137.035999070(98)$。#link("https://doi.org/10.1103/PhysRevLett.97.030802")[Gabrielse 等，2006 年原文]；#link("https://doi.org/10.1103/PhysRevLett.99.039902")[2007 年勘误]。

- $alpha^(-1)$的$Q^2$依赖比较简单
  $
    alpha^(-1) (Q^2) = alpha^(-1) (mu^2) - z_f/(3 pi) ln(Q^2/mu^2)
  $
- $alpha^(-1)$是$ln(Q^2/mu^2)$的 线性函数，在某些虚粒子产生阈的时候存在阶跃
- $alpha$不是实验测量量，只是特定$Q^2$条件下的可测量量（如反应截面）经由QED的计算抽取出$α$
- $Q^2=0$时的$α$由电子磁矩测量确定，耦合常数的精度为十亿分之0.7，磁矩测量的精度为万亿分之0.7

// 第23–25页。原图的横轴 Q 为动量模，类空图的 -Q² 为正的尺度平方。
=== 正负电子对撞机上的测量

耦合常数随$Q^2$的变化，被称为*跑动*，已经在正负电子对撞机上对$Q^2 > 0$的类时动量转移和$Q^2 < 0$的类空动量转移进行了检验。

在正负电子对撞机上，$s$ 道湮灭 $e^-+e^+ arrow f^-+f^+$ 的虚光子有 $q^2=s>0$，可用费米子对产生截面检验类时跑动。Bhabha 弹性散射的 $t$ 道虚光子有 $q^2=t<0$，用它的角分布可检验类空跑动。
#figure(
  image("pic/ch5/qed3-timelike.png", width: 85%),
  caption: [费米子对产生的 $s$ 道树图以及插入一圈、多圈的光子真空极化图],
)

在 $Z$ 质量处，Burkhardt 与 Pietrzyk 于 2001 年根据 $e^+ e^- arrow "hadrons"$ 截面做色散积分，评估了五味强子真空极化，得到 $alpha^(-1)(M_Z^2)=128.936 plus.minus 0.046$。该历史值来自色散评估。OPAL 在 LEP 用高于 $Z$ 共振的费米子对测量检验跑动，图中的 OPAL 点位于该较高能区。#link("https://www.sciencedirect.com/science/article/abs/pii/S0370269301003938")[Burkhardt 与 Pietrzyk，2001]；#link("https://arxiv.org/abs/hep-ex/9708024")[OPAL 的费米子对测量]。
#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 0.8em,
    align: center + horizon,
    image("pic/ch5/qed3-timelike-data.png", width: 98%), image("pic/ch5/qed3-spacelike-data.png", width: 98%),
  ),
  caption: [不同对撞实验抽取的 $alpha^(-1)$。左为类时数据，包含 PEP、DORIS、PETRA、TOPAZ、TRISTAN 与 OPAL；右为类空 Bhabha 散射数据。实验随能标的趋势和 QED 跑动一致],
)

QED是一个很漂亮的理论，预言被实验精确检验。

=== Landau 极点

但重整化有一个逻辑陷阱，称为*Landau 极点*。
$
  alpha(Q^2) approx alpha(mu^2)/(1-z_f alpha(mu^2)/(3 pi) ln(Q^2/mu^2))
$
存在分母$=0$的情况。形式上将含全部带电轻子和六味夸克的 $z_f=8$ 带入领头对数公式，分母在
$
  Lambda_("EM")=mu exp((3 pi)/(2 z_f alpha(mu^2)))
$
处为零。以 $mu=M_Z$ 输入 $alpha(M_Z^2)$，得到 $Lambda_("EM")$ 约为 $10^35 "GeV"$，且从较小能标趋近时 $alpha arrow +infinity$。这一形式奇点远高于约 $10^19 "GeV"$ 的 Planck 能标。在逼近极点之前微扰已失效，电弱理论也在远低于该尺度的能区发挥作用。这个外推说明低能 QED 的跑动公式存在适用边界。

== 正负电子湮灭与 Bhabha 散射 <qed-ee-collisions>

// 第27–32页。M. Thomson, Modern Particle Physics, 第6章；曾谨言《量子力学（卷 II）》第304–314页。
=== $e^+e^- arrow mu^+mu^-$ 的树级截面

正负电子对撞可以产生丰富的*共振态*，也可用来精确测量*轻子对*过程。过程可以很容易用QED描述，在实验上末态容易测量。

考虑 $e^-+e^+ arrow mu^-+mu^+$ 的单光子交换贡献，虚光子为 $J^(P C)=1^(--)$。令 $theta$ 为质心系中 $mu^+$ 与 $e^-$ 的夹角，$p_i,p_f$ 为入射与出射三动量的模。取 $s ≫ m_e^2,m_mu^2$ 时，$p_f approx p_i$。二体微分截面与自旋求和为
$
  dv(sigma, Omega_f) & =(1/((8 pi)^2 s)) (p_f/p_i)
                       overline(sum_("initial")) sum_("final") abs(cal(M)_(f i))^2 \
                     & approx 1/((8 pi)^2 s) 1/4 sum_("spin") abs(cal(M)_(f i))^2
$
而由QED理论计算得
$
  1/4 sum_("spin") abs(cal(M)_(f i))^2 & = (4 pi alpha)^2 (1+cos^2 theta) \
                    dv(sigma, Omega_f) & =alpha^2/(4 s)(1+cos^2 theta)
$
#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    align: center + horizon,
    image("pic/ch5/qed3-muon-pair.png", width: 94%), image("pic/ch5/qed3-muon-angle.png", width: 94%),
  ),
  caption: [左为正负电子湮灭到$μ$子对的单虚光子树图。右为质心系散射角的定义],
)

// 第29页。课堂主观题，2分。
*思考题*　为何两个类点粒子的高能散射截面反比于 $s$？

*微分截面反比于质心系能量平方（$s$）是类点粒子高能碰撞（远大于粒子和媒介子质量）的普遍规律。*自然单位下 $[sigma]=["长度"]^2=["能量"]^(-2)$。远高于外线和媒介子的质量，固定角度的单尺度过程只剩 $s$ 提供量纲，因此树级截面有 $1/s$ 因子。波动图像下，尺度也可估算为 $lambda tilde.op 1/p tilde.op 1/sqrt(s)$，面积相应为 $lambda^2 tilde.op 1/s$。有限质量、跑动耦合和前向区域等可引入其他依赖。

微分截面的两个特征：
- 反比于质心系能量平方
- 散射角度依赖

=== 螺旋度与角分布

媒介子是光子，其自旋沿某个轴的投影是$+1$或$-1$。

在无质量近似中，矢量耦合选择正负电子螺旋度相反的初态 $L R$ 或 $R L$。两粒子沿相反方向运动，故其沿共同轴的自旋投影同向。若以 $e^+$ 运动方向为初态轴，产生的虚光子对应 $m=+1$ 或 $m=-1$。类似地，取 $mu^+$ 运动方向为末态轴，$m'=+1$ 或 $m'=-1$。四种允许的初态和末态组合各在相应的正交自旋态中，以各自的振幅平方计入非极化截面。
#figure(
  image("pic/ch5/qed3-muon-helicity.png", width: 72%),
  caption: [矢量顶点允许的四种螺旋度组合，$L R arrow L R$、$L R arrow R L$、$R L arrow L R$ 和 $R L arrow R L$],
)

不同投影轴之间的振幅正比于自旋一的 Wigner 小 $d$ 矩阵元。若两轴均沿正粒子方向，旋转角 $chi=pi-theta$。矩阵元为
$
  d^1_(1,1)(chi) = d^1_(-1,-1)(chi) = (1+cos chi)/2 \
  d^1_(1,-1)(chi) = d^1_(-1,1)(chi) = (1-cos chi)/2
$
换用 $e^-$ 定义的入射轴会交换两类组合，角因子模方求和仍与 $1+cos^2 theta$ 成正比。初态四种自旋组合整体取 $1/4$ 平均。这一角分布也适用于高能极限下通过矢量光子产生的其他自旋 $1/2$ 费米子对。
$
  1/4 sum_("spin") abs(cal(M)_(f i))^2 = (4 pi alpha)^2 (1+cos^2 theta)
$
对$μ$子对，积分后得到
$
  sigma(e^+e^- arrow mu^+mu^-)
  = (4 pi)/3 alpha^2/s
  approx (86.8 "nb")/(s\/"GeV"^2)
$
数值系数使用低能精细结构常数；精密的高能截面还计入 $alpha$ 跑动和电弱贡献。

// 第33页。
=== 正负电子湮灭的强子截面

$e^-+e^+ arrow "hadrons"$ 的总强子截面随质心能量呈现丰富的共振峰，例如 $rho,omega,phi,J\/psi,psi',Upsilon,Z$。远离峰区，连续谱总体随 $1/s$ 下降，而开启新的强子或夸克产生通道时，相对于 $mu^+mu^-$ 的比值呈阶跃式变化。
#figure(
  image("pic/ch5/qed3-hadrons.png", width: 97%),
  caption: [正负电子湮灭的强子截面。虚线为约 $87 "nb"/(s/"GeV"^2)$ 的μ子对截面参照线],
)

// 第34–35页。L3 的 198 GeV 图是 189–209 GeV 数据的展示。
=== 类空 Bhabha 散射

对$K^2<0$的情况，利用$t$道过程，测量正负电子对弹性散射的微分截面。$e^-+e^+ arrow e^-+e^+$ 的弹性过程称为 Bhabha 散射。用入射电子与出射电子的夹角 $theta$ 表示，在忽略电子质量的极限下，
$
  abs(q^2)=-t=s/2 (1-cos theta)\
  theta=0 ==> abs(q^2)=0, quad theta=180 degree ==> abs(q^2)=s
$
$t$ 道交换对角分布尤其是前向区域很重要，$s$ 道及其相干干涉也应在精密计算中考虑。图示重复插入真空极化圈，用 $alpha(t)$ 改写截面中相应的电磁耦合。
#figure(
  grid(
    columns: (1fr, 1.75fr),
    gutter: 0.7em,
    align: center + horizon,
    image("pic/ch5/qed3-bhabha-angle.png", width: 100%), image("pic/ch5/qed3-bhabha-polarization.png", width: 100%),
  ),
  caption: [Bhabha 散射的电子散射角定义，以及 $t$ 道光子树图与真空极化图],
)

LEP 的 L3 实验选取 $sqrt(s)=189$–$209 "GeV"$ 的 Bhabha 事件，远离 $s$ 道 $Z$ 共振，达到 $1800 "GeV"^2 < -t < 21600 "GeV"^2$ 的动量转移范围。图以 $sqrt(s)=198 "GeV"$ 展示 $abs(cos theta)$ 的折叠角分布，相当于将两半球折到 $0 degree$–$90 degree$。实验数据支持由真空极化引起的 $alpha$ 跑动。#link("https://arxiv.org/abs/hep-ex/0507078")[L3 Collaboration 的大动量转移测量]。
#figure(
  image("pic/ch5/qed3-l3-bhabha.png", width: 45%),
  caption: [L3 的 $dif sigma\/dif abs(cos theta)$ 角分布。实线为含跑动 $alpha$ 的标准模型计算，点线固定 $alpha=1/137.04$],
)

// 第36页为备用页分隔；第37–50页的补充材料合编于本节。
== 交叉、反粒子与场论补充 <qed-complements>

// 第37–39页。
=== Mandelstam 不变量与交叉

对 $a+b arrow c+d$，四动量守恒给出
$
      s & =(p_a+p_b)^2=(p_c+p_d)^2 \
        & =(E_a+E_b)^2-abs(bold(p)_a+bold(p)_b)^2
          =(E_c+E_d)^2-abs(bold(p)_c+bold(p)_d)^2 \
      t & =(p_c-p_a)^2=(p_d-p_b)^2 \
        & =(E_c-E_a)^2-abs(bold(p)_c-bold(p)_a)^2
          =(E_d-E_b)^2-abs(bold(p)_d-bold(p)_b)^2 \
      u & =(p_a-p_d)^2=(p_b-p_c)^2 \
  s+t+u & =m_a^2+m_b^2+m_c^2+m_d^2
$
所以在给定外线质量的二体反应中只有两个独立的 Lorentz 标量，可选 $s,t$。固定外线自旋时还须保留相应自旋指标。散射区中 $s>=0$，弹性散射的 $t<=0$。两过程的振幅可通过将一条外线移到反应式的另一边并以反粒子代替，作解析延拓联系。举例来说，
$
  e^-+e^+ arrow mu^-+mu^+,
  quad e^-+mu^- arrow e^-+mu^-
$
交换线平方在前者为 $s$，在后者为 $t$。类时 $s$ 的平方根可解释为中间量子态的不变质量，适当的动力学允许出现 $J\/psi$ 等共振；类空转移 $t<0$ 时，$sqrt(-t)$ 描述的是转移动量尺度。
#figure(image("pic/ch5/qed3-crossed-channels.png", width: 77%), caption: [类时湮灭图和类空弹性散射图通过交叉联系])

对 $a=c$、$b=d$ 的 Bhabha 散射，外线既可以按湮灭方式也可以按交换方式连接。从 Feynman 规则得到的两个振幅（含相应费米子符号）应作相干和，$abs(cal(M)_s+cal(M)_t)^2$ 包含 $2 upright("Re")(cal(M)_s cal(M)_t^*)$ 的干涉。
#figure(image("pic/ch5/qed3-bhabha-diagrams.png", width: 78%), caption: [Bhabha 散射的 $s$ 道和 $t$ 道树图])

// 第40–44页。原页将第二幅 Compton 图称为 t 道；使用标准 Mandelstam 定义时它是 u 道。
=== Compton 散射、传播子与反粒子

在 $e^-(p)+gamma(k) arrow e^-(p')+gamma(k')$ 的 Compton 散射中，两个 QED 顶点沿电子线有两种排列。入射电子先吸收入射光子的图含动量 $p+k$ 的电子传播子，分母为 $s-m^2+i epsilon$。先发射出射光子的图含动量 $p-k'$ 的电子传播子，分母为 $u-m^2+i epsilon$。以 $t$ 道称呼第二张图，用的是交换图的示意名称。按上述 Mandelstam 定义，该图走 $u$ 道。
#figure(
  image("pic/ch5/qed3-compton.png", width: 66%),
  caption: [Compton 散射的两个电子交换树图，分别为 (a) $s$ 道和 (b) $u$ 道],
)

*画图题*　画出 $e^+e^- arrow gamma gamma$ 和 $gamma gamma arrow e^+e^-$ 的 Feynman 图。

每个过程都有两幅树图。一条有向费米子线连接电子和正电子，两处顶点分别接到两条外光子线。固定外光子标签后，交换它们在电子线上的附着顺序即得第二幅图。在湮灭过程，两段内部动量按外线标记分别可取 $p_(e^-)-k_1$、$p_(e^-)-k_2$。逆过程把外光子的初态和末态角色交换，仍有两种附着方式。

在位置空间，可考察构成同一电子传播子的两个顶点 $A,B$ 的相对时间顺序。设 $Delta t=t_B-t_A$、$Delta x=x_B-x_A$，对沿 $x$ 的 Lorentz boost，
$
  t'_B=gamma_("boost")(t_B-beta_("boost")x_B), quad
  t'_A=gamma_("boost")(t_A-beta_("boost")x_A) \
  Delta t'=gamma_("boost")(Delta t-beta_("boost")Delta x)
  =gamma_("boost")Delta t(1-beta_("boost") beta)
$
$
  beta=(Delta x)/(Delta t), quad abs(beta_("boost"))<1
$
类时间隔中 $abs(beta)<1$，$Delta t'$ 与 $Delta t$ 同号。类空间隔中 $abs(beta)>1$，可选速度使 $beta_("boost") beta>1$ 而交换两事件的时间先后。以 $beta>1$ 为例，可取 $1/beta < beta_("boost") < 1$。两种时间排序都在时间有序传播子中出现，一个粒子的反时间排序部分可以用反粒子的正时间排序来表示。
#figure(
  image("pic/ch5/qed3-compton-cones.png", width: 95%),
  caption: [同一拓扑中的顶点间隔。(a) 顶点 $B$ 在 $A$ 的未来光锥内；(b) 两顶点类空；(c) Lorentz boost 可交换类空两顶点的时间顺序],
)

实粒子的运动学给出 $E^2-bold(p)^2=gamma^2(1-beta^2)m_0^2=m_0^2$。虚传播子的 $q^2=E_V^2-bold(p)_V^2$ 则可为负，且与某对顶点的坐标间隔属于不同的变量。类空间隔下传播函数可非零。$(Delta x)/(Delta t)$ 是顶点连线的斜率，内部线不定义超光速粒子轨迹；可观测的局域物理量在类空间隔满足微因果性。

相对论性量子场中的粒子和反粒子可以对应不同态，也可互为同一态。这个结论同时适用于费米子和玻色子。光子和 $Z$ 为自身的反粒子，$W^+$ 与 $W^-$ 互为反粒子。八个胶子的色空间可选两个对角方向和六个非对角方向，在色流基底下后六个构成三对共轭颜色组合。
#figure(
  image("pic/ch5/qed3-boson-propagation.png", width: 73%),
  caption: [同一 $t$ 道光子交换的两种画法，传播线的弯折方向可自由重画],
)

// 第45–46页；Griffiths, Introduction to Elementary Particles, Ch. 10。
=== 外场、协变导数和 Euler–Lagrange 方程

可将电磁势拆为动力学场 $A_mu$ 和其他源产生的给定外场 $B_mu$。以带符号的电荷 $q_e$ 表示耦合（电子 $q_e=-e$），Dirac 场及其伴随旋量为 $psi$、$overline(psi)=psi^dagger gamma^0$，协变导数和 Lagrangian 密度为
$
    D_mu & =partial_mu+i q_e (A_mu+B_mu) \
  cal(L) & =i overline(psi) gamma^mu partial_mu psi
           -q_e overline(psi) gamma^mu (A_mu+B_mu) psi
           -m overline(psi) psi-1/4 F_(mu nu)F^(mu nu) \
         & =overline(psi)(i gamma^mu D_mu-m)psi-1/4 F_(mu nu)F^(mu nu)
$
四项分别给出物质场动能、与规范场的耦合、物质场质量、动力学规范场的动能。取 $F^(mu nu)=partial^mu A^nu-partial^nu A^mu=-F^(nu mu)$，在度规 $(+,-,-,-)$ 下，
$
  F^(mu nu)=mat(
    0, -E_x, -E_y, -E_z;
    E_x, 0, -B_z, B_y;
    E_y, B_z, 0, -B_x;
    E_z, -B_y, B_x, 0
  )
$
此矩阵中的 $bold(B)$ 是磁场，$B_mu$ 是给定的外电磁四势。场论对每个场分量 $phi_i (x,y,z,t)$ 以及其导数写 Euler–Lagrange 方程，
$
  partial_mu ((partial cal(L))/(partial(partial_mu phi_i)))=(partial cal(L))/(partial phi_i)
$
独立变分 $overline(psi)$、$psi$ 与 $A_nu$，得到带外场的 Dirac 方程、其伴随方程与非齐次 Maxwell 方程，
$
                     0 & = i gamma^mu partial_mu psi
                         - q_e gamma^mu (A_mu+B_mu)psi - m psi \
                     0 & = i (partial_mu overline(psi)) gamma^mu
                         + q_e overline(psi)gamma^mu (A_mu+B_mu) +m overline(psi) \
  partial_mu F^(mu nu) & = q_e overline(psi)gamma^nu psi equiv j^nu=(rho,bold(j))
$
齐次 Maxwell 方程由 $F^(mu nu)$ 的定义给出。以上对 $A_mu$ 变分时把 $B_mu$ 保持为给定外场。

// 第47–48页；M. Thomson, Modern Particle Physics, §5.3。
=== 从 Dirac 方程到相互作用顶点

令 $q_e$ 为粒子的电荷，$A_mu$ 为它所耦合的电磁四势。将含相互作用的 Dirac 方程
$(i gamma^mu partial_mu-q_e gamma^mu A_mu-m)psi=0$
左乘 $gamma^0$，利用 $(gamma^0)^2=1$ 分离时间导数，
$
  i partial_t psi =(-i gamma^0 bold(gamma) dot nabla + q_e gamma^0 gamma^mu A_mu +m gamma^0)psi,
  quad hat(H) psi = i partial_t psi
$
Hamiltonian 的自由部分是 $m gamma^0-i gamma^0 bold(gamma) dot nabla$，相互作用的势能算符为
$
  hat(V)_D=q_e gamma^0 gamma^mu A_mu,
  quad hat(V)_D^(("time"))=q_e A_0=q_e phi
$
从入射态 $psi(p_1)$ 到出射态 $psi(p_3)$，用 $psi^dagger=(psi^*)^T$ 写矩阵元，
$
  bra(psi(p_3)) hat(V)_D ket(psi(p_1))
  arrow psi_f^dagger q_e gamma^0 gamma^mu A_mu psi_i
  =A_mu (q_e overline(psi)_f gamma^mu psi_i)
$
量子化后 $psi$ 含粒子湮灭和反粒子产生两部分，$overline(psi)$ 含粒子产生和反粒子湮灭两部分。对所画外线，前者给入射粒子的旋量，后者给出射粒子的伴随旋量。若以 Lagrangian 相互作用项 $-q_e A_mu overline(psi)gamma^mu psi$ 展开 $S$ 矩阵，顶点因子为 $-i q_e gamma^mu$。
#figure(image("pic/ch5/qed3-dirac-vertex.png", width: 29%), caption: [外场耦合的 Dirac 粒子顶点及其动量标记])

// 第49–50页；Halzen 与 Martin, Quarks and Leptons, §7.2。
// 原页在径向幂计数分子写 k·k³，但下一步为 k dk；第一因子应为 k²。
=== 截断的意义与圈积分的幂计数

*思考题*　为发散积分设上限 $M^2$ 是否物理？

硬截断把圈动量限制在一个人为的区间，作为正则化参数。短距离探针确实能分辨更少的真空屏蔽，但这由实际动量转移 $q$ 决定。采用
$e_R=e [1-e^2/(12 pi^2) ln(M^2/m^2)]^(1/2)$ 并以实验确定 $e_R$ 后，物理预测中的截断依赖被吸收进裸参数，两个尺度间的跑动只依赖尺度比值。
#figure(image("pic/ch5/qed3-cutoff-question.png", width: 69%), caption: [用探针分辨距离和光子自能重求和理解重整化])

以 $e^-+mu^- arrow e^-+mu^-$ 为例，NLO 虚图包含真空极化、费米子自能和顶点等修正。真空极化对光子传播子的修正为
$
  Delta D_(mu nu)(q) & = D_(mu a)(q) I^(a b)(q) D_(b nu)(q) \
          I^(a b)(q) & = -integral (d^4 k)/(2 pi)^4 upright("tr")
                       ((i e gamma^a)S_F (k)(i e gamma^b)S_F (k-q))
$
从单个未化简的积分做紫外幂计数，两个费米子传播子的分子各约为 $k$，分母各约为 $k^2$。加上四维径向积分的测度，
$
  integral^Lambda (k^2 k^3 dif k)/k^4 tilde.op integral^Lambda k dif k tilde.op Lambda^2
$
这给出表观的二次发散。保规范的正则化和 Ward 恒等式约束真空极化为横向形式，排除会给光子加质量的纯二次发散项，留下乘着 $q^2 eta_(mu nu)-q_mu q_nu$ 的对数发散。这与第六节标量极化积分中的 $integral (d p^2)/p^2$ 一致。使用硬截止时应处理其破坏动量平移与规范恒等式所引入的伪项。
#figure(image("pic/ch5/qed3-uv-examples.png", width: 65%), caption: [电子–μ子散射的真空极化和电子线虚光子修正示例])

== 本章小结

=== 从测量到辐射修正

氢原子的Lamb位移打破了Dirac理论中$2S_(1/2)$与$2P_(1/2)$的简并。微波共振把能级差转化为频率测量，束流磁共振与储存环进动则给出轻子的$g$因子。Lamb位移主要受电子自能影响，轻子反常磁矩的最低阶修正为$a_l=(g_l-2)/2=alpha/(2pi)$。μ子的质量更大，其磁矩对强子圈、电弱过程与某些高能尺度的效应更敏感。

=== 从规范对称到散射截面

局域$"U"(1)$变换要求将普通导数换成规范协变导数。展开相应的Dirac项得到费米子流与光子场的耦合。每幅Feynman图由外腿、顶点和传播子给出振幅，同一初末态的振幅先相加，再作自旋求和、平均与相空间积分。$t$道交换体现类空动量转移，$s$道湮灭经类时虚光子连接初态和末态。

=== 从环图到耦合常数的跑动

环图引入独立的积分动量。先正则化，再以可测的质量、电荷等量确定重整化参数，可逐阶得到有限的物理预言。真空极化屏蔽低能下测得的电荷，探测的距离越短，所见的有效电磁耦合越强。类时正负电子湮灭与类空Bhabha散射分别提供不同运动学区域的检验。
