# 阶段 1：构建环境（安装依赖）
FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

# 阶段 2：运行环境（只保留必要文件，体积更小）
FROM python:3.11-slim
WORKDIR /app

# 从 builder 阶段复制已安装的包
COPY --from=builder /root/.local /root/.local
COPY app.py .

# 确保使用本地安装的包
ENV PATH=/root/.local/bin:$PATH
ENV PYTHONUNBUFFERED=1

# 非 root 用户运行（安全最佳实践）
RUN useradd -m appuser && chown -R appuser:appuser /app
USER appuser

EXPOSE 5000
CMD ["python", "app.py"]
