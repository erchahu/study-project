import { NestFactory } from '@nestjs/core';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import { AppModule, ObserveInstrument } from './app.module.js';
import { BadRequestException, ValidationPipe } from '@nestjs/common';

async function bootstrap() {
  const app = await NestFactory.create(AppModule, {
    instrument: ObserveInstrument,
  });

  app.useGlobalPipes(new ValidationPipe({
    stopAtFirstError: true,
    exceptionFactory: errors => {
      const firstError = errors[0];
      const firstMessage = Object.values(firstError.constraints ?? {})[0];

      return new BadRequestException({
        code: 401,
        error: firstMessage ?? '参数校验失败',
      });
    }
  }));

  const config = new DocumentBuilder()
    .setTitle('练手后端接口')
    .setDescription('注册、登录、用户信息、文件上传下载')
    .setVersion('1.0')
    .addBearerAuth() // 支持在页面上填 token
    .build();

  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api-docs', app, document); // 访问地址是 /api-docs

  await app.listen(process.env.PORT ?? 3000);
}
await bootstrap();
