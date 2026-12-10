import { NestFactory } from '@nestjs/core';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import { AppModule, ObserveInstrument } from './app.module.js';

async function bootstrap() {
  const app = await NestFactory.create(AppModule, {
    instrument: ObserveInstrument,
  });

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
