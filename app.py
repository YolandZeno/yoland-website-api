from flask import Flask, jsonify
from flask_cors import CORS
from datetime import datetime, timedelta  # 需要 timedelta
import pytz  # ✨ 新增1：导入pytz库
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
        # ✨ 新增2：设置时区为北京时间
    beijing_tz = pytz.timezone('Asia/Shanghai')
    # ✨ 新增3：直接用时区获取当前时间
    now = datetime.now(beijing_tz)
    now_str = now.strftime("%Y-%m-%d %H:%M:%S")
    
    return jsonify({
        "time": now_str,
        "message": "这是来自后端的当前时间",
        "timezone": "Asia/Shanghai"  # ✨ 新增4：返回时区信息，更清晰
    })

# ✨ 新增5：一个展示pytz强大功能的示例接口（可选）
@app.route('/api/worldtime')
def world_time():
    cities = [
        ('上海/北京', 'Asia/Shanghai'),
        ('东京', 'Asia/Tokyo'),
        ('纽约', 'America/New_York'),
        ('伦敦', 'Europe/London'),
    ]
    
    result = {}
    for city_name, tz_name in cities:
        tz = pytz.timezone(tz_name)
        result[city_name] = datetime.now(tz).strftime("%Y-%m-%d %H:%M:%S")
    
    return jsonify(result)

# 启动服务
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080, debug=True)
# # 修改完代码后
# git add .
# git commit -m "修改说明"
# git push