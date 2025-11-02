import { IsString, IsBoolean, IsOptional, IsNotEmpty } from 'class-validator';

export class UpdateMasterDto {
  @IsString()
  @IsNotEmpty()
  name: string;

  @IsString()
  @IsOptional()
  description?: string;

  @IsBoolean()
  @IsOptional()
  is_active?: boolean;
}
