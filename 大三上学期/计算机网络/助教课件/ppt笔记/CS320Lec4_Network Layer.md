---
tags:
  - CS320
  - Dijsktra
  - Belloman-Ford
---
网络层主要实现在两个主机之间的网络通信，它要将一个主机上的数据，经过网络（多个路由器），传递给另一个主机。要实现这个功能，需要解决两个问题：1. 网络层数据如何在一个路由器节点上传输？2. 网络层数据如何选择一条最快的网络路径进行数据传输？

应用层和传输层只出现网络边缘的终端设备上。在网络的中心的路由器上没有应用层和传输层，最高层为网络层，它负责传输网络层数据。
# routing and forwarding
1. **路由 (Routing)**：路由是决定数据包从源点到目的地应该经过哪些网络路径的过程。这涉及到网络中的路由器分析和确定最佳路径，通常基于距离、速度、拥塞情况等因素。路由过程是一种全局性的决策过程，因为它需要考虑整个网络的状态。
2. **转发 (Forwarding)**：转发是在网络中实际移动数据包的过程。当数据包到达路由器时，转发是基于路由器的转发表来决定如何将数据包从一个接口发送到另一个接口的行为。转发是一种局部性的、快速的处理过程，通常是基于硬件实现的。
3. **相互作用**：路由和转发相互作用，共同确保数据在网络中正确、高效地传输。路由为转发提供了必要的信息（如转发表），告诉路由器数据应该怎样从一个网络节点传输到另一个节点。而转发则是执行这些决策的动作，即按照路由算法确定的路径快速转移数据包。
简而言之，路由是关于“决定走哪条路”的问题，而转发是关于“如何沿着这条路快速移动数据包”的问题。两者缺一不可，共同确保了网络数据的有效传输。

# Routing protocols
路由协议的目的是通过一系列路由器，在发送主机和接收主机之间确定“好的”路径（或者说路由）。这里的“路径”指的是数据包在从一个特定的源主机传输到特定的目的主机时将会经过的一系列路由器。而“好的”路径通常指的是代价最小、最快速、最不拥堵的路径。

# Routing algorithm
[[计算题2：路由算法]]
路由算法可以根据它们所使用的信息类型和信息更新方式进行分类。以下是路由算法的两种主要分类方式及其特点的中文解释：
1. **全局与去中心化信息**
    - **全局**: 在这种类型的路由算法中，每个路由器都拥有整个网络拓扑结构和链路成本的完整信息。这意味着每个路由器都有关于网络中所有其他路由器的位置和连接成本的数据。
    - **去中心化**: 在去中心化的路由算法中，每个路由器只了解其直接连接的邻居路由器以及到这些邻居的链路成本。它们没有整个网络的完整视图，而是仅基于局部信息做出路由决策。
2. **静态与动态**
    - **静态**: 在静态路由算法中，路由通常不会频繁改变。它们在一段较长的时间内保持不变，即使网络条件发生变化也是如此。静态路由适用于网络环境相对稳定，变化不大的情况。
    - **动态**: 动态路由算法允许路由根据网络条件的变化进行调整。这种类型的算法通常包括定期更新以及对链路成本变化的响应。动态路由适用于网络环境经常变化的情况，可以更灵活地适应这些变化。

## Dijsktra
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113124726.png)

![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113124953.png)

## Bellman
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113130000.png)
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113130412.png)

好消息传播很快（快速更新
坏消息传播很慢（直接卡住

# Software defined networking(SDN)
## per-router control plane
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113132543.png)


## logically centralized control plane
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113132558.png)
- 网络管理更简单：
    - 避免路由器配置错误，对流量的控制更加灵活。
- 基于表格的转发允许对路由器进行“编程”：
    - 集中式“编程”更简单：在中心计算表格并分发。
    - 分布式“编程”更困难：需要在每个路由器中实现分布式算法（协议），并据此计算表格。

# Longest prefix matching
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113133323.png)

# Switching fabrics
- 将数据包从输入缓冲区转移到相应的输出缓冲区。
- 交换速率：数据包从输入转移到输出的速率。
- 三种类型的交换结构：基于内存的、基于总线的和基于交叉开关的。 ![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113133420.png)

## switching via memory
第一代路由器：
- 传统计算机，交换由CPU直接控制。
- 数据包被复制到系统的内存中。
- 速度受限于内存带宽。

## Switching via a bus
通过总线进行交换：
- 数据报从输入端口内存通过共享总线转移到输出端口内存。
- 总线争用：交换速度受限于总线带宽。
- 32 Gbps总线：对于接入和企业路由器而言，速度足够。

## Switching via interconnection network
交叉开关是一种互联网络：
- 每个垂直总线与每个水平总线在交叉点相交，可以随时由交换机织物控制器打开或关闭。
- 交叉开关网络可以并行转发多个数据包，只要输出端口不同。
- 通过互联网络交换60 Gbps的数据。

# Input port queuing
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113134218.png)

# Output port queueing
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113134351.png)

# Scheduling mechanisms
Scheduling：选择下一个要在链路上发送的数据包
FIFO（先进先出）调度：按到达队列的顺序发送。
• discard policy: if packet arrives to full queue: who to discard?
- tail drop: drop<mark style="background: #FFB8EBA6;"> arriving packet</mark>
- priority: drop/remove on <mark style="background: #FFB8EBA6;">priority</mark> basis
- random: drop/remove <mark style="background: #FFB8EBA6;">randomly</mark>

![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113135028.png)
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113135046.png)
![image.png|360](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113135315.png)


# IP addressing: introduction
IP地址(IP address)：32位的标识符，用于主机和路由器接口。
接口(Interface)：主机或路由器与物理链路之间的连接。
- 对于主机(HOST)：主机与物理链路之间的边界称为接口。
- 对于路由器(ROUTER)：路由器与其任一链路之间的边界也被称为接口。
因此，路由器通常具有多个接口。
每个接口都与一个IP地址相关联。


# IPV4
IPv4是一种广泛用于通过地址系统识别网络上设备的IP版本。
- 它是1983年在ARPANET（高级研究计划局网络）中部署的第一个IP版本，用于生产。
- 它是第一个具有分布式控制的网络。
- 它使用32位地址方案来存储2^32个地址，超过40亿个地址。
# IPV6
IPv6是互联网协议的最新版本。
- 部署这个新的IP地址版本是为了满足对更多互联网地址的需求。
- 它旨在解决与IPv4相关的问题。
- 具有128位地址空间，允许340不可思议的（36个零）唯一地址空间。
- IPv6也被称为IPng（下一代互联网协议）。

# IP fragmentation
链路层帧可以承载的最大数据量被称为最大传输单元（MTU）。
不同类型的链接有不同的MTU。
当一个大型的IP数据报被切分成小尺寸的数据报时，这个过程被称为分片（fragmentation）。
这些分片只在最终目的地进行“重组”。
![image.png|475](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113140706.png)

# ICMP
  
互联网控制消息协议（ICMP）：
- ICMP代表互联网控制消息协议。
- ICMP是网络层的主要组成部分之一。
- ICMP被主机和路由器用来相互通信网络层信息。
- ICMP最典型的用途是进行错误报告。
- 它生成错误报告消息。
- 在网络层存在不同类型的错误时，ICMP可用于报告这些错误并对其进行调试。
- ICMP消息有特定的类型、代码字段，并包含描述。
- ICMP的类型、代码和描述通常在表格中提供。