---
tags:
  - CS320
---
# 分类
![[CS320Lec1#Computer networks types]]

# Networks Security
## aspects of networks security
Confidentiality: Only the sender and intended receiver should be able to understand the contents of the transmitted message.
保密性：只有发送方和预期接收方应该能够理解所传输的消息的内容。
 Message integrity: Sender and receiver want to ensure that the content of the communication is not altered by accident, in transit.
 消息完整性：发送方和接收方希望确保通信内容在传输过程中不会因意外而改变。
End-point authentication: Both the sender and receiver should be able to confirm the identity of the other party involved in the communication.
终点认证：发送方和接收方都应该能够确认参与通信的另一方的身份。

## Cryptography
加密(Encryption)：是将普通消息（明文plaintext）转换为无意义的消息（密文Ciphertext）的过程。
解密(Decryption)：是将毫无意义的消息（密文Ciphertext）转换为其原始形式（明文plaintext）的过程。

### Symmetric Key Cryptographic
#### Caesar cipher
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113194831.png)
往后变化k位
### Public Key Cryptographic
公钥密码学是一种加密技术，它使用一对密钥：一个公钥和一个私钥。以爱丽丝（Alice）和鲍勃（Bob）通信为例，来解释公钥密码学的概念。
1. **密钥对**：鲍勃拥有一对密钥，其中一个是公钥，另一个是私钥。公钥对所有人开放（包括潜在的入侵者如Trudy），而私钥则是只有鲍勃自己知道的。
2. **加密过程**：当爱丽丝想要安全地向鲍勃发送消息时，她会使用鲍勃的公钥对消息进行加密。由于公钥是公开的，任何人，包括爱丽丝，都可以访问并使用它来加密消息。
3. **解密过程**：鲍勃收到经过加密的消息后，会使用自己的私钥对其进行解密。由于私钥是只有鲍勃才知道的，因此只有鲍勃能够解密并阅读由其公钥加密的消息。

## Firewall
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113195541.png)

## Robust Network Security Will Protect Against
  
病毒（Vital Information Resources Under Siege，virus）：
- 病毒是一种恶意的、可下载的软件。
- 它通过用自己的代码改变其他计算机程序来复制自身。
- 一旦传播，文件就会被感染，它可以从一台计算机传播到另一台计算机。
- 它会损坏或破坏网络数据。
蠕虫(Worms)：
- 它是一种恶意软件（有害软件）。
- 通过占用带宽可以减慢计算机网络的速度。
- 可以降低计算机处理数据的效率。
特洛伊木马(Trojan)：
- 特洛伊木马是一种后门程序，为恶意用户访问计算机系统创造了入口。
- 特洛伊木马是任何误导用户其真实意图的恶意软件。
- 特洛伊病毒可以删除文件。

# WIFI
  
Wi-Fi的优点：
- 它是一种灵活的网络连接，没有布线的复杂性。
- 在Wi-Fi范围内任何地方都可以访问。
- 安装简单快捷。只需配置ID和密码。
- 成本也较低。
- 也支持漫游。
# mobile IP
移动IP是一种通信协议，允许用户在保持相同IP地址的情况下从一个网络移动到另一个网络。它确保通信能够在不中断用户的会话或连接的情况下持续进行。移动IP的概念和作用在移动计算技术领域非常重要。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113200300.png)
