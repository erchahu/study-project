import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, IsString, MinLength } from 'class-validator';

export class RegisterDto {
    @ApiProperty({ example: 'sera@within.app', description: '用户邮箱' })
    @IsNotEmpty({ message: '请输入邮箱' })
    @IsString({ message: '邮箱必须是字符串' })
    @IsEmail({  }, { message: '邮箱格式不正确' })
    email: string;

    @ApiProperty({ example: '123456', description: '密码' })
    @IsNotEmpty({ message: '请输入密码' })
    @IsString({ message: '密码必须是字符串' })
    @MinLength(6, { message: '密码至少 6 位' })
    password: string;
}