import { IsString, IsBoolean, IsOptional, IsNotEmpty } from 'class-validator';

export class CreateMasterDto {
  @IsString()
  @IsNotEmpty()
  code: string;

  @IsString()
  @IsNotEmpty()
  name: string;

  @IsString()
  @IsOptional()
  description?: string;

  @IsBoolean()
  @IsOptional()
  is_active?: boolean = true;
}
