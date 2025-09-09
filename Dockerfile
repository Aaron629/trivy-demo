FROM python:3.10-slim

# 設定工作目錄
WORKDIR /app

# 複製需求與程式
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 如果 main.py 在專案根目錄，直接複製整個專案
COPY . .

# 啟動應用
CMD ["python", "main.py"]
