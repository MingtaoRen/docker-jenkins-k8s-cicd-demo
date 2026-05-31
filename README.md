# docker-jenkins-k8s-cicd-demo

一个从 Docker 镜像构建、Jenkins Pipeline、镜像推送到 Kubernetes 部署的 CI/CD 示例项目。

## 项目亮点

- 使用 Dockerfile 构建 Nginx 静态页面镜像
- 使用 Jenkinsfile 定义标准流水线
- 提供 Kubernetes Deployment / Service / Ingress YAML
- 支持通过镜像 tag 更新部署版本
- 适合展示 CI/CD、容器化部署和 K8s 基础能力

## 本地构建

```bash
docker build -t demo-web:latest .
docker run -d --name demo-web -p 8080:80 demo-web:latest
curl http://localhost:8080
```

## Kubernetes 部署

```bash
kubectl create namespace ops-demo
kubectl apply -f k8s/
kubectl get pod,svc,ingress -n ops-demo
```

## 面试时可以这样介绍

> 这个项目模拟了一个常见的 CI/CD 发布流程：开发提交代码后由 Jenkins 拉取仓库，执行镜像构建、推送镜像仓库，然后通过 kubectl 或 Helm 将服务部署到 Kubernetes 集群。
