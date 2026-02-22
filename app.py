from flask import Flask, jsonify
from flask_cors import CORS

# 创建Flask应用
app = Flask(__name__)
CORS(app)  # 允许前端访问

# 首页路由，测试用
@app.route('/')
def home():
    return "我的后端服务运行中！"

# 你的API接口
@app.route('/api/hello')
def hello():
    return jsonify({
        "message": "Hello from Python backend!",
        "status": "success"
    })

# 可以再添加一个接口试试
@app.route('/api/time')
def get_time():
    from datetime import datetime
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    return jsonify({
        "time": now,
        "message": "这是来自后端的当前时间"
    })

# 启动服务
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080, debug=True)