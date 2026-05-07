# 1. 基础镜像：选择官方轻量级 Python 3.10 Slim 镜像
FROM python:3.10-slim

# 设置环境变量，确保 Python 输出实时打印且不生成字节码
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

# 2. 工作目录：全局设定为 /app
WORKDIR /app

# 5. 系统依赖：安装编译所需的基础系统工具和 SQLite3 开发库，并在完成后立即清理缓存
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*

# 从子目录 Lanchonete 中先复制依赖配置文件以利用缓存
COPY Lanchonete/requirements.txt /app/

# 4. 依赖安装：升级 pip 并安装应用依赖，使用 --no-cache-dir 清理 pip 缓存
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# 3. 代码拷贝：将 Lanchonete 文件夹下的所有项目核心代码拷贝到容器的 /app 目录下
COPY Lanchonete/ /app/

# 拷贝可能存在的 Git 历史记录以满足测试环境对 Git 历史的依赖
# 如果根目录下有 .git 文件夹，则将其一并拷入 /app/.git 
COPY .git* /app/.git/

# 6. 网络与端口：暴露 Django Web 服务所需的 8000 端口
EXPOSE 8000

# 7. 启动命令：启动 Django 开发服务器，绑定到 0.0.0.0:8000
CMD ["python", "run_gourmet.py", "runserver", "0.0.0.0:8000"]
