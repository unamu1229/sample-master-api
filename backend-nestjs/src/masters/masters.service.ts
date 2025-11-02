import {
  Injectable,
  NotFoundException,
  ConflictException,
} from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Master } from './entities/master.entity';
import { CreateMasterDto } from './dto/create-master.dto';
import { UpdateMasterDto } from './dto/update-master.dto';

@Injectable()
export class MastersService {
  constructor(
    @InjectRepository(Master)
    private mastersRepository: Repository<Master>,
  ) {}

  async findAll(): Promise<Master[]> {
    return await this.mastersRepository.find({
      order: { id: 'DESC' },
    });
  }

  async findOne(id: number): Promise<Master> {
    const master = await this.mastersRepository.findOne({ where: { id } });
    if (!master) {
      throw new NotFoundException('マスタが見つかりません');
    }
    return master;
  }

  async create(createMasterDto: CreateMasterDto): Promise<Master> {
    // コードの重複チェック
    const existing = await this.mastersRepository.findOne({
      where: { code: createMasterDto.code },
    });
    if (existing) {
      throw new ConflictException('このコードは既に使用されています');
    }

    const master = this.mastersRepository.create(createMasterDto);
    return await this.mastersRepository.save(master);
  }

  async update(id: number, updateMasterDto: UpdateMasterDto): Promise<Master> {
    const master = await this.findOne(id);
    
    Object.assign(master, updateMasterDto);
    return await this.mastersRepository.save(master);
  }

  async remove(id: number): Promise<{ message: string }> {
    const master = await this.findOne(id);
    await this.mastersRepository.remove(master);
    return { message: '削除しました' };
  }
}
