import { ApiPropertyOptional } from "@nestjs/swagger";
import { IsIn, IsInt, IsOptional, IsString, Max, Min } from "class-validator";

export class UpdateDto {
  @ApiPropertyOptional({ example: 'sera', description: '描述' })
  @IsOptional()
  @IsString({ message: '昵称必须是字符串' })
  nickname?: string;

  @ApiPropertyOptional({ example: 10, description: '年龄' })
  @IsOptional()
  @IsInt({ message: '年龄必须是整数' })
  @Min(0, { message: '请输入正确的年龄' })
  @Max(150, { message: '请输入正确的年龄' })
  age?: number;

  @ApiPropertyOptional({ example: 1, description: '0 未知，1 男，2 女' })
  @IsOptional()
  @IsInt({ message: '性别必须是整数' })
  @IsIn([0, 1, 2], { message: '性别只能是 0、1、2' })
  gender?: number;
}