# 熵减战争

一款以“熵减”为核心主题的科幻放置类策略游戏。你将领导文明，从微观的原子排序、分子冷却，到宏观的恒星熄灭、黑洞解压，最终实现能量物质化和宇宙单一化，对抗宇宙的熵增法则，追求最低熵的终极秩序。游戏融合了资源管理、科技树、建筑系统、阶段推进、成就系统、宇宙探索等多种玩法，兼具科幻世界观与策略深度。

这个游戏还有自己的主题曲《熵减协议》（星缘之境）值得听一下。

- 原项目地址
  - 官网 https://idle-negentropy-war.wenzi.games/
  - GitHub仓库 https://github.com/setube/idle-negentropy-war
- 我的仓库
  - GitHub仓库 https://github.com/Firfr/negentropy
  - Gitee仓库 https://gitee.com/firfe/negentropy
  - DockerHub https://hub.docker.com/r/firfe/negentropy

## 修改&镜像制作

如果镜像拉取失败，请B站发私信，或提issues，  
华为云上的镜像仓库默认推送的镜像不是公开的，有可能是我忘记设置公开了。

当前制作镜像版本(或截止更新日期)：1.1.3

首先感谢原作者的开源。  
原项目没有docker镜像，我制作了docker镜像。且把绝对路径改为相对路径。支持子路径访问。


欢迎关注我B站账号 [秦曱凧](https://space.bilibili.com/17547201) (读作 qín yuē zhēng)  

有需要帮忙部署这个项目的朋友,一杯奶茶,即可程远程帮你部署，需要可联系。  
微信号 `E-0_0-`  
闲鱼搜索用户 `明月人间`  
或者邮箱 `firfe163@163.com`  
如果这个项目有帮到你。欢迎start。也厚颜期待您的打赏。

如有其他问题，请提`issues`，或发送B站私信。

## 镜像

从阿里云或华为云镜像仓库拉取镜像，注意填写镜像标签，镜像仓库中没有`latest`标签

容器内部端口`5184`。

- 国内仓库
  - AMD64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/negentropy:1.1.3
    ```
  - ARM64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/negentropy:1.1.3-arm64
    ```
- DockerHub仓库
  - AMD64镜像
    ```bash
    firfe/negentropy:1.1.3
    ```
  - ARM64镜像
    ```bash
    firfe/negentropy:1.1.3-arm64
    ```

## 部署

### docker run 命令部署

```bash
docker run -d \
--name negentropy \
--network bridge \
--restart always \
--log-opt max-size=1m \
--log-opt max-file=1 \
-p 5184:5184 \
swr.cn-north-4.myhuaweicloud.com/firfe/negentropy:1.1.3
```

### compose 文件部署 👍推荐

```yaml
#version: '3'
name: negentropy
services:
  negentropy:
    container_name: negentropy
    image: swr.cn-north-4.myhuaweicloud.com/firfe/negentropy:1.1.3
    network_mode: bridge
    restart: always
    logging:
      options:
        max-size: 1m
        max-file: '1'
    ports:
      - 5184:5184
```

### 更多配置

- 指定端口
  - docker run 命令
    - 在命令末尾追加 `-p 端口`
  - compose
    - 添加与 `image` 同级配置 `command: ["-p", "自定义端口"]`

## 效果截图

![游戏首页](图片/游戏首页.jpg)

