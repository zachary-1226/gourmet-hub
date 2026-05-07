# 1. 基础镜像：选择官方轻量级 Python 3.10 Slim 镜像
FROM python:3.10-slim

# 设置环境变量，确保 Python 输出能够实时打印且不生成字节码
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

# 2. 工作目录：全局设定为 /app
WORKDIR /app

# 5. 系统依赖：安装编译所需的基础系统工具，并在完成后立即清理缓存以缩减镜像体积
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*

# 先复制依赖配置文件，以便利用 Docker 的缓存层机制
COPY requirements.txt /app/

# 4. 依赖安装：安装 Python 依赖库，并使用 --no-cache-dir 清理安装缓存
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# 3. 代码拷贝：将当前目录下的所有文件（包括隐藏的 .git 等，如果存在）拷贝到容器的 /app 目录下
COPY . /app/

# 6. 网络与端口：暴露 Django 默认服务端口 8000
EXPOSE 8000

# 7. 启动命令：启动 Django 本地开发服务器，确保服务绑定到 0.0.0.0:8000
CMD ["python", "run_gourmet.py", "runserver", "0.0.0.0:8000"]
