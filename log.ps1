# ===== 我的 Git 常用命令笔记 =====
# 作者：Yoland
# 创建日期：2026-02-22


# 功能1：自动提交所有修改
Write-Host "正在添加文件..." -ForegroundColor Yellow
git add .

# 功能2：提交并写说明
$msg = Read-Host "请输入提交说明"
git commit -m "$msg"

# 功能3：推送到 GitHub
git push

Write-Host "✅ 完成！" -ForegroundColor Green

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
PS Z:\studyfile\yoland-backend> git log --oneline
9a47ac5 (HEAD -> master, origin/master) 首次提交：Flask后端代码
nect to github.com port 443 after 21128 ms: Could not connect to server
PS Z:\studyfile\yoland-backend> ipconfig /flushdns

Windows IP 配置

已成功刷新 DNS 解析缓存。
PS Z:\studyfile\yoland-backend> git pull origin master
>> git push
fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Failed to connect to github.com port 443 after 21126 ms: Could not connect to server
fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Failed to connect to github.com port 443 after 15546 ms: Could not connect to server
PS Z:\studyfile\yoland-backend>
PS Z:\studyfile\yoland-backend>
PS Z:\studyfile\yoland-backend> git pull origin master
fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Failed to connect to github.com port 443 after 21099 ms: Could not connect to server
PS Z:\studyfile\yoland-backend> git pull origin master
From https://github.com/YolandZeno/yoland-website-api
 * branch            master     -> FETCH_HEAD
Already up to date.
PS Z:\studyfile\yoland-backend> git push
Enumerating objects: 6, done.
Counting objects: 100% (6/6), done.
Delta compression using up to 8 threads
Compressing objects: 100% (4/4), done.
Writing objects: 100% (4/4), 2.98 KiB | 1018.00 KiB/s, done.
Total 4 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
To https://github.com/YolandZeno/yoland-website-api.git
   9a47ac5..3399506  master -> master
PS Z:\studyfile\yoland-backend> git rm --cached log.ps1
rm 'log.ps1'
PS Z:\studyfile\yoland-backend> git commit -m "chore: 移除 log.ps1，这是本地脚本"
[master 6e2c438] chore: 移除 log.ps1，这是本地脚本
 1 file changed, 165 deletions(-)
 delete mode 100644 log.ps1
PS Z:\studyfile\yoland-backend> git push origin master
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Delta compression using up to 8 threads
Compressing objects: 100% (2/2), done.
Writing objects: 100% (2/2), 301 bytes | 150.00 KiB/s, done.
Total 2 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
To https://github.com/YolandZeno/yoland-website-api.git
   3399506..6e2c438  master -> master
PS Z:\studyfile\yoland-backend> git add .gitignore
fatal: pathspec '.gitignore' did not match any files
PS Z:\studyfile\yoland-backend> git add note.gitignore 
PS Z:\studyfile\yoland-backend> git commit -m "chore: 添加 .gitignore，忽略本地脚本"
[master 5d120af] chore: 添加 .gitignore，忽略本地脚本
 1 file changed, 0 insertions(+), 0 deletions(-)
 create mode 100644 note.gitignore
PS Z:\studyfile\yoland-backend> git push origin master
fatal: unable to access 'https://github.com/YolandZeno/yoland-website-api.git/': Recv failure: Connection was reset
PS Z:\studyfile\yoland-backend> git status --ignored
On branch master
Your branch is ahead of 'origin/master' by 1 commit.
  (use "git push" to publish your local commits)

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   note.gitignore

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        log.ps1
        web.pyc

no changes added to commit (use "git add" and/or "git commit -a")
PS Z:\studyfile\yoland-backend> git add note.gitignore
PS Z:\studyfile\yoland-backend> git commit -m "chore: 更新 .gitignore 注释"
[master 60aea5f] chore: 更新 .gitignore 注释
 1 file changed, 82 insertions(+)
PS Z:\studyfile\yoland-backend> git status --ignored
On branch master
Your branch is ahead of 'origin/master' by 2 commits.
  (use "git push" to publish your local commits)

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        log.ps1
        web.pyc

nothing added to commit but untracked files present (use "git add" to track)
PS Z:\studyfile\yoland-backend> git push
Enumerating objects: 7, done.
Counting objects: 100% (7/7), done.
Delta compression using up to 8 threads
Compressing objects: 100% (5/5), done.
Writing objects: 100% (6/6), 1.80 KiB | 920.00 KiB/s, done.
Total 6 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), done.
To https://github.com/YolandZeno/yoland-website-api.git
   6e2c438..60aea5f  master -> master
PS Z:\studyfile\yoland-backend> 


