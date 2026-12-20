# 糖尿病足 Wagner 分级评估

这是一个无需服务器的静态网页。患者档案和照片只保存在使用者当前浏览器中；发布到 GitHub Pages 不会让不同使用者共享档案。

## 发布到 GitHub Pages

1. 登录 GitHub，创建一个新仓库，例如 `wagner-foot-assessment`。
2. 将本目录中的 `index.html` 上传到仓库根目录，并提交更改。
3. 打开仓库的 **Settings → Pages**。
4. 在 **Build and deployment** 中选择 **Deploy from a branch**，分支选择 `main`，目录选择 `/ (root)`，然后保存。
5. 等待 GitHub Pages 部署完成。公开网址通常为 `https://你的用户名.github.io/wagner-foot-assessment/`。

## 使用说明

- 首次部署后，稍等片刻并刷新 Pages 页面即可打开。
- 后续更新时，替换仓库根目录的 `index.html` 并提交，Pages 会自动重新部署。
- 页面会把姓名、病历号、照片和评估结果保存在本机浏览器中。请勿在公用设备上录入真实患者资料；JSON 导出文件含患者信息和照片，应妥善保管。
- 这是分级记录辅助工具，不提供诊断或治疗建议，也不包含登录、服务器存储或多设备同步。
