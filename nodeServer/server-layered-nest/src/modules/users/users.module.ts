import { Module } from '@nestjs/common';
import { JwtModule } from '@nestjs/jwt'
import { ConfigService } from '@nestjs/config';
import { UsersService } from './users.service.js';
import { UsersController } from './users.controller.js';

@Module({
  imports: [
    JwtModule.registerAsync({
      inject: [ConfigService],
      useFactory: (config: ConfigService) => ({
        secret: config.get<string>('JWT_SECRET'),
        signOptions: {
          expiresIn: config.get<string>('JWT_EXPIRES_IN') as `${number}d`,
        },
      })
    })
  ],
  controllers: [UsersController],
  providers: [UsersService],
})
export class UsersModule {}
