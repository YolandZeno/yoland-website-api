
PS Z:\studyfile\yoland-backend> git --version
git version 2.53.0.windows.1
PS Z:\studyfile\yoland-backend> git config --global user.name "YolandZeno"
PS Z:\studyfile\yoland-backend> git config --global user.email "你注册GitHub的邮箱yesok86@outlook.com"
PS Z:\studyfile\yoland-backend> git config --global --list
core.editor="C:\Users\ying\AppData\Local\Programs\Microsoft VS Code\bin\code" --wait
user.name=YolandZeno
user.email=你注册GitHub的邮箱yesok86@outlook.com
PS Z:\studyfile\yoland-backend> git status
fatal: not a git repository (or any of the parent directories): .git
PS Z:\studyfile\yoland-backend> git init
Initialized empty Git repository in Z:/studyfile/yoland-backend/.git/
PS Z:\studyfile\yoland-backend> Initialized empty Git repository in Z:/studyfile/yoland-backend/.git/
Initialized : 无法将“Initialized”项识别为 cmdlet、函数、脚本文件或可运行程序的名称。请检查
名称的拼写，如果包括路径，请确保路径正确，然后再试一次。
所在位置 行:1 字符: 1
+ Initialized empty Git repository in Z:/studyfile/yoland-backend/.git/
+ ~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (Initialized:String) [], CommandNotFoundExcep  
   tion
    + FullyQualifiedErrorId : CommandNotFoundException

PS Z:\studyfile\yoland-backend> git remote add origin https://github.com/YolandZeno/yoland-website-api.git
PS Z:\studyfile\yoland-backend> git remote -v
origin  https://github.com/YolandZeno/yoland-website-api.git (fetch)
origin  https://github.com/YolandZeno/yoland-website-api.git (push)
PS Z:\studyfile\yoland-backend> git add .
PS Z:\studyfile\yoland-backend> git commit -m "首次提交：Flask后端代码"
[master (root-commit) 9a47ac5] 首次提交：Flask后端代码
 3 files changed, 77 insertions(+)
 create mode 100644 Dockerfile
 create mode 100644 app.py
 create mode 100644 requirements.txt
PS Z:\studyfile\yoland-backend> git log --oneline
9a47ac5 (HEAD -> master) 首次提交：Flask后端代码
PS Z:\studyfile\yoland-backend> git status
On branch master
nothing to commit, working tree clean
PS Z:\studyfile\yoland-backend> git push -u origin master
fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Recv failure: Connection was reset
PS Z:\studyfile\yoland-backend> git push -u origin master
fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Failed to connect to github.com port 443 after 21054 ms: Could not connect to server
PS Z:\studyfile\yoland-backend> ping github.com

正在 Ping github.com [20.205.243.166] 具有 32 字节的数据:
来自 20.205.243.166 的回复: 字节=32 时间=88ms TTL=109
来自 20.205.243.166 的回复: 字节=32 时间=83ms TTL=109
来自 20.205.243.166 的回复: 字节=32 时间=85ms TTL=109
来自 20.205.243.166 的回复: 字节=32 时间=91ms TTL=109

20.205.243.166 的 Ping 统计信息:
    数据包: 已发送 = 4，已接收 = 4，丢失 = 0 (0% 丢失)，
往返行程的估计时间(以毫秒为单位):
    最短 = 83ms，最长 = 91ms，平均 = 86ms
PS Z:\studyfile\yoland-backend> git config --global --unset http.proxy
>> git config --global --unset https.proxy
PS Z:\studyfile\yoland-backend> git config --global --unset https.proxy
PS Z:\studyfile\yoland-backend> git push -u origin master
fatal: 响应状态代码不指示成功: 401 (Unauthorized)。
Username for 'https://github.com': YolandZeno
Password for 'https://YolandZeno@github.com':
fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Recv failure: Connection was reset
PS Z:\studyfile\yoland-backend> 
PS Z:\studyfile\yoland-backend> git config --global --unset http.proxy
PS Z:\studyfile\yoland-backend> git config --global --unset https.proxy
PS Z:\studyfile\yoland-backend> git push -u origin master
fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Failed to connect to github.com port 443 after 21084 ms: Could not connect to server
PS Z:\studyfile\yoland-backend> PS Z:\studyfile\yoland-backend> git push -u origin master
>> fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Failed to connect to github.com port 443 after 21084 ms: Could not connect to server
>> PS Z:\studyfile\yoland-backend> git push -u origin master
Counting objects: 100% (5/5), done.
Delta compression using up to 8 threads
Compressing objects: 100% (4/4), done.
Writing objects: 100% (5/5), 1.50 KiB | 512.00 KiB/s, done.
Total 5 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
remote:
remote: Create a pull request for 'master' on GitHub by visiting:
remote:      https://github.com/YolandZeno/yoland-website-api/pull/new/master
remote:
To https://github.com/YolandZeno/yoland-website-api.git
 * [new branch]      master -> master
branch 'master' set up to track 'origin/master'.

PS Z:\studyfile\yoland-backend> & C:/Users/ying/Anna/python.exe z:/studyfile/yoland-backend/app.py
Traceback (most recent call last):
  File "z:\studyfile\yoland-backend\app.py", line 2, in <module>
    from flask_cors import CORS
ModuleNotFoundError: No module named 'flask_cors'
PS Z:\studyfile\yoland-backend> & C:/Users/ying/Anna/python.exe z:/studyfile/yoland-backend/app.py
Traceback (most recent call last):
  File "z:\studyfile\yoland-backend\app.py", line 2, in <module>
    from flask_cors import CORS
ModuleNotFoundError: No module named 'flask_cors'
PS Z:\studyfile\yoland-backend> pip install flask flask-cors
Requirement already satisfied: flask in c:\users\ying\anna\lib\site-packages (2.2.2)
Collecting flask-cors
  Downloading flask_cors-6.0.2-py3-none-any.whl (13 kB)
Requirement already satisfied: Werkzeug>=2.2.2 in c:\users\ying\anna\lib\site-packages (from flask) (2.2.3)
Requirement already satisfied: Jinja2>=3.0 in c:\users\ying\appdata\roaming\python\python311\site-packages (from flask) (3.1.6)
Requirement already satisfied: itsdangerous>=2.0 in c:\users\ying\anna\lib\site-packages (from flask) (2.0.1)
Requirement already satisfied: click>=8.0 in c:\users\ying\anna\lib\site-packages (from flask) (8.0.4)
Requirement already satisfied: colorama in c:\users\ying\anna\lib\site-packages (from click>=8.0->flask) (0.4.6)
Requirement already satisfied: MarkupSafe>=2.0 in c:\users\ying\appdata\roaming\python\python311\site-packages (from Jinja2>=3.0->flask) (3.0.3)
Installing collected packages: flask-cors
Successfully installed flask-cors-6.0.2
PS Z:\studyfile\yoland-backend> python app.py
 * Serving Flask app 'app'
 * Debug mode: on
WARNING: This is a development server. Do not use it in a production deployment. r ir instearr instead.
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:8080
 * Running on http://192.168.0.110:8080
Press CTRL+C to quit
 * Restarting with watchdog (windowsapi)
 * Debugger is active!
 * Debugger PIN: 129-663-520
127.0.0.1 - - [22/Feb/2026 21:48:30] "GET /api/time HTTP/1.1" 200 -
127.0.0.1 - - [22/Feb/2026 21:48:32] "GET /favicon.ico HTTP/1.1" 404 -
127.0.0.1 - - [22/Feb/2026 21:49:49] "GET /api/worldtime HTTP/1.1" 200 -
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\werkzeug\\wrappers\\response.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\werkzeug\\sansio\\response.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\sessions.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\json\\tag.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\config.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\werkzeug\\wrappers\\response.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\werkzeug\\sansio\\response.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\sessions.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\json\\tag.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\config.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\blueprints.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\werkzeug\\wrappers\\response.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\werkzeug\\sansio\\response.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\sessions.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\json\\tag.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\config.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\blueprints.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\werkzeug\\wrappers\\response.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\werkzeug\\sansio\\response.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\sessions.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\json\\tag.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\config.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\sessions.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\json\\tag.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\config.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\config.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\blueprints.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\blueprints.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\typing.py', reloading
 * Detected change in 'C:\\Users\\ying\\Anna\\Lib\\site-packages\\flask\\typing.py', reloading
 * Restarting with watchdog (windowsapi)
 * Debugger is active!
 * Debugger is active!
 * Debugger PIN: 129-663-520
 * Detected change in 'Z:\\studyfile\\yoland-backend\\app.py', reloading
 * Detected change in 'Z:\\studyfile\\yoland-backend\\app.py', reloading
 * Detected change in 'Z:\\studyfile\\yoland-backend\\app.py', reloading
 * Detected change in 'Z:\\studyfile\\yoland-backend\\app.py', reloading
 * Restarting with watchdog (windowsapi)
 * Debugger is active!
 * Debugger PIN: 129-663-520
 * Detected change in 'C:\\Users\\ying\\Anna\\Scripts\\conda-script.py', reloading
 * Restarting with watchdog (windowsapi)
 * Debugger is active!
 * Debugger PIN: 129-663-520
