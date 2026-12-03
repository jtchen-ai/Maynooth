---
tags:
  - CS320
---
# What is computer networks
A computer network is a set of nodes that are connected together by communication links

Set of nodes:
- Computers, switches, routers, hubs, printers, and servers,
Communication links:
- Fiber optics, Coaxial pair cable, copper, radio wave, micro wave
## components
### Server
A server is a <mark style="background: #FFB8EBA6;">computer or system</mark> that provides resources, data, services, or programs to other computers, known as clients, over a network.
### Client
A client is a computer that <mark style="background: #FFB8EBA6;">accesses</mark> a service made available by a server
### Hub
Hub is a device that <mark style="background: #FFB8EBA6;">splits</mark> a network connection into multiple computers.
### Router
A Router is a networking device that <mark style="background: #FFB8EBA6;">receives and forwards data packets</mark> between computer networks.
### Data cable
Data cables are used to transmit the information from a source to a destination
### Peers
A peer is also a node that accesses a service made available by a server


# Why Computer networks
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240114205808.png)



# Components of data communication system in computer networks
## Sender
It is the device which sends the data messages. It can be a computer, workstation, telephone handset
## Receiver
It is the device which receives the data messages. It can be a computer, workstation, telephone handset. 
## Message
It is information to be communicated. Popular forms. Popular forms of information include text, numbers, images, audio, video etc. 
## Transmission Medium 
It is the physical path by which a message travels from sender to receiver. Some examples include twisted-pair wire, coaxial cable, radio waves etc.
## Protocol
It is a set of rules that governs the data communications. It represents an agreement between the communicating devices. Without a protocol, two devices may be connected but not communicating.

# Transmission Modes in Computer Networks
## Simplex Mode
Communication is <mark style="background: #FFB8EBA6;">unidrectional</mark>
Only one of the two devices on a link can transmit, the other can only receive.
Can use the entire capacity of th echannel to send data in one direction
Example: keyboard and monitors
## Half-Duplex Mode
Each station can <mark style="background: #FFB8EBA6;">both transmit and receive</mark>, but <mark style="background: #FFB8EBA6;">not at the same time.</mark>
Is used in cases where there is no need for communication in both directions at the same time.
The entire capacity of the channel <mark style="background: #FFB8EBA6;">can be utilized for each direction.</mark>
Example: Walkie-talkie
## Full-Duplex Mode
Is used when communication in both directions is required.
<mark style="background: #FFB8EBA6;">Both stations can transmit and receive simultaneously.</mark>
这种方式主要通过以下两种方式实现：
- the link must contain <mark style="background: #FFB8EBA6;">two physically separate transmission paths</mark>, one for sending and other for receiving
- The capacity <mark style="background: #FFB8EBA6;">is divided </mark>between signals travelling in both directions.
Example: Telephone Network

# Data communication ways in computer networks
## Unicast
Unicast transmission, in which a packet is sent from a <mark style="background: #FFB8EBA6;">single source</mark> to a <mark style="background: #FFB8EBA6;">specified destination</mark>. 
Example: A phone call between two people
![image.png|206](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112141036.png)
## Broadcast
Broadcast is the term used to describe communication where a piece of information is sent<mark style="background: #FFB8EBA6;"> from one point to all other points.</mark>
Example : television, radio, advertising, websites, online streaming and digital journalism
![image.png|224](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112141145.png)
## Multicast
Multicast is the term used to describe communication where a piece of information is sent <mark style="background: #FFB8EBA6;">from one point to a set of other points.</mark>
Example of an application which may use multicast is a video server sending out in it’s specific networked TV channels.
![image.png|250](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112141224.png)


[[传输模式和数据通信方式]]

# Network edge
[[网络边缘network edge]]
## End systems
The computers and other devices <mark style="background: #FFB8EBA6;">connected to the internet</mark> are often referred to as end systems.
They are referred to as end systems because they sit at the edge of the internet.
hosts: clients (receive services) and servers(provide services)
## access networks
is a network that <mark style="background: #FFB8EBA6;">connects subscribers to a particular service provider</mark>(DSL, cable networks)
### digital subscriber line (DSL)
DSL是一种利用现有电话线为家庭和企业提供高速互联网接入的技术。它允许电话线同时传输语音（电话通话）和数据（互联网访问），而不会互相干扰。
- **工作原理**：DSL通过将数据信号分配在电话线上未被常规电话服务使用的高频段来实现。这意味着你可以同时上网和打电话。
### cable networks
有线电视网络是另一种常见的家庭和企业互联网接入方式，它使用电视有线电缆来传输数据。
- **工作原理**：与DSL不同，有线网络通常提供更高的下载速度，因为它使用电视有线电缆，这些电缆为数据传输提供了更宽的带宽。
## links
<mark style="background: #FFB8EBA6;">physical media</mark>: wired, wireless communication links

# Physical media
 It is the means through which the data and information is sent between transmitter and receiver
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112143939.png)

## Guided media
With guided media, the waves are guided along a <mark style="background: #FFB8EBA6;">solid medium</mark>, such as a fiber-optic cable, a twisted-pair copper wire, or a coaxial cable
### Twisted pair cable
The <mark style="background: #FFB8EBA6;">least expensive</mark> and <mark style="background: #FFB8EBA6;">most commonly</mark> used guided transmission medium is twisted-pair
The data rate depends on the thickness of the wire and the distance
#### Shielded Twisted Pair, STP
It has the individual pairs of wires wrapped in foil
#### Unshielded Twisted Pair, UTP
Those wires are then wrapped in tubing without any other protection.

### Coaxial Cable
Co-axial cables have an <mark style="background: #FFB8EBA6;">inner copper conductor and an outer copper shield</mark>, separated by a insulating material
It has much <mark style="background: #FFB8EBA6;">better</mark> immunity to noise and hence signal strength is better for longer distances than in copper twisted pair media.

### Fiber optic cables
A fiber optic is a <mark style="background: #FFB8EBA6;">thin, flexible medium</mark> that conducts pulses of light, with each pulse representing a bit.
A single optical fiber can <mark style="background: #FFB8EBA6;">support high bit rates</mark>, up to tens or even hundreds of gigabits per second.

## Unguided media
The signal travel through the <mark style="background: #FFB8EBA6;">Free space/ air</mark>
information is transmitted by sending electromagnetic waves without any solid material.
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112145400.png)
### Radio waves
Radio waves are <mark style="background: #FFB8EBA6;">omnidirectional</mark>
Electromagnetic waves ranging in frequencies between <mark style="background: #FFB8EBA6;">3 kilohertz (KHz) and 1 gigahertz (GHz)</mark> are normally called radio waves. 
Radio waves are used in FM radio and television broadcasting.
### Microwave
Micro waves are <mark style="background: #FFB8EBA6;">unidirectional</mark>.
Electromagnetic waves having frequencies<mark style="background: #FFB8EBA6;"> more than 1 to 300 GHz</mark> are called micro waves.
Radio waves are used in FM radio and television
### Infrared
Infrared waves, with frequencies from more than<mark style="background: #FFB8EBA6;"> 300 Gigahertz to 400 terahertz</mark> can be used for short-range communication
Used in remote controller with TV
# Network core
Deals with more detail and more deep information related to inside part of the network
两个重要功能：
- routing：determines source to destination route taken by packets
- forwarding：packets from router ’s input to appropriate router output
##  Circuit switching technique
Used in telephone networks
- Circuit establishment
  通信开始之前，必须首先在发送方和接收方之间建立一条物理连接。这一过程涉及寻找一条从源头到目的地的物理路径，并且在整个通信过程中，这条路径将被独占使用。
- Data transfer
  一旦建立了连接，数据就可以沿着这条固定的路径传输。在整个通信会话中，这条路径会被持续占用，无论是否有数据在传输。
- Circuit disconnect
  通信结束后，建立的物理连接会被释放，相应的资源（如传输线路）也随之被释放，供其他通信使用。
### FDM & TDM
 ![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112154952.png)
![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112154957.png)

## Packet switching technique
分组交换：分组交换是一种交换技术，在这种技术中，数据包从源端系统传输到目的端系统。
为了从源端系统发送消息到目的端系统，源头会将长消息分割成称为数据包的较小数据块。
Packet-switching: packet switching is a switching technique in which the packets are transferred from a source end system to a destination end system
To send a message from a source end system to a destination end system, the source breaks long messages into smaller chunks of data known as packets.
Store-and-Forward Transmission: Most packet switches use store-and-forward transmission at the inputs to the links.
Store-and-forward transmission means that the packet switch must receive the entire packet before it can begin to transmit the first bit of the packet onto the out link.
### 计算
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112160028.png)
## Packet switching versus circuit switching
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112162401.png)
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112162407.png)

# Delay
## kinds of delay
![image.png|453](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112161859.png)
The most important of these delays are the
- **processing delay**
  The time required to examine the packet’s header and determine where to direct the packet is part of the processing delay. (time for computational task)
  check bit errors
  determine output link
- **queuing delay**
  time waiting at output link for transmission
  depends on congestion level of router
- **transmission delay**
  The transmission delay is L/R.
  L: packet length (bits)
  R: link bandwidth (bps)
- **propagation delay**
  d: length of physical link
  s: propagation speed in medium (~2x108 m/sec)
  $d_{prop}$ = d/s
## queueing delay, loss
If arrival rate (in bits) to link exceeds transmission rate of link for a period of time:
- packets will queue, wait to be transmitted on link
- packets can be dropped (lost) if memory (buffer) fills up
如果链路的到达速率（位）超过链路的传输速率, 那么首先会等待（queue），若缓存满了，则会loss

# Packet loss
Since the amount of buffer space is<mark style="background: #FFB8EBA6;"> finite</mark>, an arriving packet may find that the buffer is <mark style="background: #FFB8EBA6;">completely full </mark>with other packets waiting for transmission
In this case,<mark style="background: #FFB8EBA6;"> packet loss will occur</mark>—either the arriving packet or one of the already-queued packets will be dropped

# Throughput
 Throughput is the rate <mark style="background: #FFB8EBA6;">(bits/time unit</mark>) at which bits are transferred between sender and the receiver
- instantaneous: rate at given point in time
- average: rate over longer period of time

[[计算题1：Throught]]

# Computer networks types
A computer network is mainly of four types:
- LAN(Local Area Network)
- PAN(Personal Area Network)
- MAN(Metropolitan Area Network)
- WAN(Wide Area Network)

## LAN(Local Area Network, 局域网)
局域网是在建筑物、办公室、学院、大学等小区域内相互连接的一组计算机。
## MAN(Metropolitan Area Network)
城域网是一种通过相互连接不同的局域网以形成更大的网络而覆盖更大的地理区域的网络。
在MAN中，不同的LAN通过电话交换线(telephone exchange line)相互连接。
它的作用域要高于局域网（LAN）
## WAN(Wide Area Network, 广域网)
广域网是指延伸到州或国家的网络。
广域网比局域网(LAN)大的网络
互联网是世界上最大的WAN之一
## PAN(Personal Area Network)
个人区域网是一种安排在个人内部的网络，通常在10米的范围内。
![image.png|244](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112164226.png)
类似蓝牙、热点等

# Networks topology

## Bus topology
- 总线拓扑(Bus topology)结构是一种简单的网络拓扑形式，在这种拓扑中，网络中的通信通过一个共享的总线或通道进行。
- 这个总线(bus)连接到多个接头（taps）和下降线（drop lines）。接头是连接器(connectors)，而下降线是将计算机与总线连接起来的电缆。
- 换句话说，在这种拓扑中，所有节点仅使用单一的传输线路(transmission line)进行数据传输。
优点：
- 如果在这种拓扑中需要连接N个设备，所需的电缆数量只有1条。
- 与其他拓扑相比，电缆的成本较低，即成本效益高。
缺点：
- 如果共享的总线出现故障，整个系统将会崩溃。
![image.png|291](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112164739.png)

## Star Topology
- 星形拓扑是一种计算机网络拓扑结构，在这种拓扑中，所有的节点都连接到一个中心集线器（hub）。
- 集线器充当节点之间的中心节点。
- 任何请求服务或提供服务的节点，在进行通信之前都必须首先与集线器联系。
![image.png|252](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112164748.png)
## Ring topology
- 环形拓扑是一种网络拓扑结构，在这种拓扑中，每台计算机都恰好与其他两台计算机相连，形成一个环状结构。
- 当一个主机尝试与非邻近的另一个主机进行通信或发送消息时，数据会经过所有中间的主机传输。
![image.png|230](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112164800.png)

## Tree Topology
- 这种拓扑结构结合了总线拓扑和星形拓扑的特性。
- 它也被称为混合拓扑；网络以星形排列配置，而这些网络又通过总线或线性排列连接到一根主电缆上。
- 这种拓扑通常用于大型组织中拥有众多网络的场合，因为网络被划分为较小的子网络，使得管理变得更加容易。
![image.png|245](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112164809.png)
