import 'reflect-metadata';
import { Logger, ValidationPipe } from '@nestjs/common';
import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  app.setGlobalPrefix('api/v1');
  app.enableCors();
  app.useGlobalPipes(new ValidationPipe({ whitelist: true, forbidNonWhitelisted: true, transform: true }));
  const port = Number(process.env.PORT ?? 3000);
  // 0.0.0.0 so the Android emulator (10.0.2.2) and phones on the LAN can reach it
  await app.listen(port, '0.0.0.0');
  Logger.log(`ApnaCare API listening on http://localhost:${port}/api/v1`, 'Bootstrap');
}
bootstrap();
