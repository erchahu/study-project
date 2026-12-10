const db = require('./db');
const express = require('express');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const multer = require('multer');
const path = require('path');

const app = express();
const JWT_SECRET = 'JKLO0966DJ92!~097jdoo';

app.use(express.json());

const requireAuth = (req, res, next) => {
  const authHeader = req.headers.authorization; // 格式：Bearer xxxxx
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(401).json({ error: '请先登录' });
  }

  const token = authHeader.slice(7); // 去掉前面的 "Bearer "

  try {
    const payload = jwt.verify(token, JWT_SECRET); // 验证签名和是否过期

    const userId = payload.userId; 

    const user = db.prepare('SELECT deleted_at FROM users WHERE id = ?').get(userId);
    if (!user || user.deleted_at) {
      return res.status(401).json({ error: '账号已注销' });
    }

    req.userId = userId;  // 把用户 id 交给后面的接口用
    next();  // 检查通过，继续执行接口
  } catch (err) {
    return res.status(401).json({ error: '登录已失效，请重新登录' });
  }

}

const upload = multer({
  storage: multer.diskStorage({
    destination: path.join(__dirname, 'uploads'),
    filename: (req, file, cb) => {
      // 随机名字 + 原来的后缀
      const ext = path.extname(file.originalname);
      cb(null, crypto.randomUUID() + ext);
    },
  }),
  limits: { fileSize: 5 * 1024 * 1024 }, // 最大 5MB
});

app.get('/', (req, res) => {
  res.json({ message: '服务器运行成功' })
});

app.post('/api/auth/register', (req, res) => {
  const { username, password } = req.body;

  if (!username) {
    return res.status(400).json({ error: "请输入用户名" })
  }

  if (!password) {
    return res.status(400).json({ error: "请输入密码" })
  }

  const existing = db.prepare('SELECT id FROM users WHERE username = ?').get(username);

  if (existing) {
    return res.status(409).json({ error: "用户名已被注册" })
  }

  const passwordHash = bcrypt.hashSync(password, 10);

  const result = db
                  .prepare('INSERT INTO users (username, password_hash) VALUES (?, ?)')
                  .run(username, passwordHash)
  
  res.status(201).json({
    message: '注册成功',
    user: { id: result.lastInsertRowid, username }
  })
});

app.post('/api/auth/login', (req, res) => {
  const { username, password } = req.body;

  if (!username || !password) {
    return res.status(400).json({ message: '请输入用户名与密码' });
  }

  const user = db.prepare("SELECT * FROM users WHERE username = ?").get(username);

  if (user.deleted_at) {
    return res.status(401).json({ error: '账号已注销' });
  }

  if (!user) {
    return res.status(401).json({ error: '用户名或密码错误' })
  }

  const ok = bcrypt.compareSync(password, user.password_hash)
  if (!ok) {
    return res.status(401).json({ error: '用户名或密码错误' });
  }

  const token = jwt.sign({ userId: user.id }, JWT_SECRET, { expiresIn: '7d' });
  res.json({
    message: '登录成功',
    token,
    user: { id: user.id, username: user.username }
  })

})

app.get('/api/users/me', requireAuth, (req, res) => {
  const user = db
                .prepare('SELECT id, username, nickname, email, created_at FROM users WHERE id = ?')
                .get(req.userId)
  
  if (!user) {
    return res.status(404).json({ error: '用户不存在' });
  }
  res.json({ user });
})

app.patch('/api/users/me', requireAuth, (req, res) => {
  const { nickname, email } = req.body;

  if (nickname === undefined && email === undefined) {
    return res.status(400).json({ error: '至少要提供昵称或邮箱' });
  }
  // 简单检查邮箱格式
  if (email !== undefined && !email.includes('@')) {
    return res.status(400).json({ error: '邮箱格式不正确' });
  }

  const current = db.prepare('SELECT nickname, email FROM users WHERE id = ?').get(req.userId);
  const newNickname = nickname !== undefined ? nickname : current.nickname;
  const newEmail = email !== undefined ? email : current.email;

  db.prepare('UPDATE users SET nickname = ?, email = ? WHERE id = ?')
    .run(newNickname, newEmail, req.userId);

  const user = db
    .prepare('SELECT id, username, nickname, email, created_at FROM users WHERE id = ?')
    .get(req.userId);
  res.json({ message: '修改成功', user });
})

app.delete('/api/users/me', requireAuth, (req, res) => {
  db.prepare("UPDATE users SET deleted_at = datetime('now') WHERE id = ?").run(req.userId);
  res.json({ message: '账号已注销' });
});

app.post('/api/files', requireAuth, upload.single('file'), (req, res) => {
  if (!req.file) {
    return res.status(400).json({ error: '请选择要上传的文件' });
  }
  const result = db
    .prepare('INSERT INTO files (user_id, original_name, stored_name, mime_type, size) VALUES (?, ?, ?, ?, ?)')
    .run(req.userId, req.file.originalname, req.file.filename, req.file.mimetype, req.file.size);
  res.status(201).json({
    message: '上传成功',
    file: {
      id: result.lastInsertRowid,
      originalName: req.file.originalname,
      size: req.file.size,
    },
  });
});

app.get('/api/files/:id/download', requireAuth, (req, res) => {
  // 按编号找文件记录
  const file = db.prepare('SELECT * FROM files WHERE id = ?').get(req.params.id);

  if (!file) {
    return res.status(404).json({ error: '文件不存在' });
  }
  // 2. 只能下载自己上传的文件
  if (file.user_id !== req.userId) {
    return res.status(403).json({ error: '无权下载这个文件' });
  }

  const uploadsDir = path.join(__dirname, 'uploads');
  const filePath = path.join(uploadsDir, file.stored_name);

  console.log(filePath, 'sera')

  // 4. 防止路径穿越：确保最终路径还在 uploads 文件夹里
  if (!filePath.startsWith(uploadsDir + path.sep)) {
    return res.status(400).json({ error: '文件路径不合法' });
  }
  // 5. 发送文件，下载时用原来的文件名
  res.download(filePath, file.original_name);
})

app.listen(3000, () => {
  console.log('服务器已启动：http://localhost:3000');
}) 
