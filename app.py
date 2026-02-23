from flask import Flask, jsonify
from flask_cors import CORS
from datetime import datetime
import pytz
import os
import psycopg2

# 创建Flask应用
app = Flask(__name__)
CORS(app)  # 允许前端访问

print("=== Flask应用初始化完成 ===")

# 首页路由，测试用
@app.route('/')
def home():
    return "我的后端服务运行中！"

@app.route('/api/hello')
def hello():
    return jsonify({
        "message": "Hello from Python backend!",
        "status": "success"
    })

@app.route('/api/time')
def get_time():
    beijing_tz = pytz.timezone('Asia/Shanghai')
    now = datetime.now(beijing_tz)
    now_str = now.strftime("%Y-%m-%d %H:%M:%S")
    return jsonify({
        "time": now_str,
        "message": "这是来自后端的当前时间",
        "timezone": "Asia/Shanghai"
    })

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

# 数据库测试路由
@app.route('/db-test')
def db_test():
    try:
        database_url = os.environ.get('DATABASE_URL')
        if not database_url:
            return jsonify({"status": "error", "message": "DATABASE_URL not set"})
        
        conn = psycopg2.connect(database_url)
        cur = conn.cursor()
        cur.execute('SELECT version()')
        version = cur.fetchone()
        cur.close()
        conn.close()
        return jsonify({"status": "connected", "version": version[0]})
    except Exception as e:
        return jsonify({"status": "error", "message": str(e)})

# 启动服务
if __name__ == '__main__':
    print("=== 当前注册的所有路由 ===")
    for rule in app.url_map.iter_rules():
        print(f"  {rule.endpoint}: {rule.rule}")
    
    app.run(host='0.0.0.0', port=8080)