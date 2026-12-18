# nodejs-sample

云计算实验四：云原生应用开发示例（Node.js Hello World / Fibonacci 应用）

## 运行
```
docker build -t nodejs-sample .
docker run -d --name nodejs-sample -p 8000:3000 nodejs-sample
curl http://127.0.0.1:8000/fib?n=10
```
本实验由卢阳（网络241）完成，实验环境：Ubuntu 26.04 + Docker 20.10.24 + GitHub + DaoCloud 等价 CI 流程。