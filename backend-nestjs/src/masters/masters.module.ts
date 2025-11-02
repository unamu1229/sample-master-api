import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { MastersController } from './masters.controller';
import { MastersService } from './masters.service';
import { Master } from './entities/master.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Master])],
  controllers: [MastersController],
  providers: [MastersService],
})
export class MastersModule {}
