FROM docker.code.firfe.work/lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY 代码/docs/ /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5184" ]

# 暴露端口
EXPOSE 5184

LABEL 原项目地址="https://github.com/setube/idle-negentropy-war"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/"
LABEL Gitee主页="https://gitee.com/firfe/"

# docker buildx build --platform linux/amd64 --tag firfe/negentropy:1.1.3 --load .
# docker buildx build --platform linux/arm64 --tag firfe/negentropy:1.1.3-arm64 --load .

