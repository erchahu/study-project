import { ConflictException, Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { RegisterDto } from './dto/register.dto.js';
import { LoginDto } from './dto/login.dto.js';
import db from 'src/db/index.js';
import bcrypt from 'bcryptjs';
import { UpdateDto } from './dto/update.dto.js';

@Injectable()
export class UsersService {
    constructor(private readonly jwtService: JwtService) {}
    register(dto: RegisterDto) {
        const existing = db
                            .prepare("SELECT id FROM users WHERE email = ?")
                            .get(dto.email)
 
        if (existing) {
            throw new ConflictException('邮箱已被注册');
        }

        const password = bcrypt.hashSync(dto.password, 10);

        const result = db
                        .prepare("INSERT INTO users (email, password) VALUES (?, ?)")
                        .run(dto.email, password)


        return {
            message: '注册成功',
            user: { id: result.lastInsertRowid, email: dto.email },
        };
    }

    login(dto: LoginDto) {
        const user = db
                        .prepare("SELECT id, email, password, active, deleted_at FROM users WHERE email = ?")
                        .get(dto.email) as {
                            id: number;
                            email: string;
                            password: string;
                            active: number;
                            deleted_at: string | null;
                        } | undefined

        if (!user || user.deleted_at || user.active === 0) {
            throw new UnauthorizedException({ code: 401, error: '邮箱或密码错误' })
        }

        const passwordOk = bcrypt.compareSync(dto.password, user.password);

        if (!passwordOk) {
            throw new UnauthorizedException({ code: 401, error: '邮箱或密码错误' })
        }

        // token
        const token = this.jwtService.sign({ sub: user.id, email: user.email })

        return {
            message: '登录成功',
            accessToken: token,
            user: { id: user.id, email: user.email }
        }
    }

    getMe(userId: number) {
        const user = db
                        .prepare(
                            `
                                SELECT id, email, nickname, age, gender, created_at, updated_at
                                FROM users 
                                WHERE id = ? AND deleted_at IS NULL AND active = 1
                            `)
                        .get(userId)
        if (!user) {
            throw new UnauthorizedException({ code: 401, error: '用户不存在或已注销' });
        }

        return user;
    }

    update(userId: number, dto: UpdateDto) {
        this.getMe(userId);

        const fields: string[] = [];
        const values: (string | number)[] = [];

        if (dto.nickname !== undefined) {
            fields.push('nickname = ?');
            values.push(dto.nickname);
        }
        if (dto.age !== undefined) {
            fields.push('age = ?');
            values.push(dto.age);
        }
        if (dto.gender !== undefined) {
            fields.push('gender = ?');
            values.push(dto.gender);
        }

        if (fields.length > 0) {
            fields.push("updated_at = datetime('now')");
            values.push(userId);
            db
                .prepare(`UPDATE users SET ${fields.join(', ')} WHERE id = ?`)
                .run(...values);
        }

        return this.getMe(userId);
    }
}
