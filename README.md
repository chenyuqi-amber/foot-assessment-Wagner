# 糖尿病足 Wagner 分级评估

## 部署到 GitHub Pages

把 `index.html` 上传到 GitHub 仓库根目录，在 **Settings → Pages** 中选 `main` 分支和 `/ (root)`。GitHub Pages 只托管静态网页，不接收患者照片；真实云端上传由 Supabase 提供。

## 配置真实照片上传和云端档案

1. 在 Supabase 创建项目，并等待数据库就绪。
2. 打开 **Project Settings → API**，复制 **Project URL** 和 **anon / publishable key**。不要复制或公开 `service_role` key。
3. 打开 **SQL Editor**，粘贴并运行 [`supabase-setup.sql`](./supabase-setup.sql)。它会创建患者档案表、私有照片桶和行级访问策略。每个登录账号只能读写自己的记录和照片。
4. 打开已发布的 Pages 网页，在“患者档案管理”中填写 Project URL 和 anon / publishable key，点“保存连接”。
5. 使用邮箱和密码注册/登录。若 Supabase 要求邮箱验证，先点确认邮件，再回到页面登录。
6. 录入患者并点“保存本例并继续下一名患者”。页面会压缩图片并上传到私有桶，档案保存到数据库。列表缩略图使用短期签名链接。

若网站打开后只显示“本地模式”，说明尚未配置并登录 Supabase；本地模式不会上传照片。所有访问此静态页面的人都可看到前端 anon key，因此必须保留 SQL 中的 RLS 策略。切勿在前端放置 service_role key。

## 数据与隐私

此项目目前按 Supabase 登录账号隔离数据。若多个医护人员需要共同访问同一患者档案，需要再增加机构/团队权限模型，不能通过共享 anon key 实现。

这是分级记录辅助工具，不替代临床诊断或治疗决策。请在获得合适授权、满足机构信息安全要求后再上传真实患者资料；GitHub Pages 是公开网页托管服务，仓库中不要放置真实患者数据。
