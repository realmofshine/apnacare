import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { User } from './user.entity';

@Injectable()
export class UsersService {
  constructor(@InjectRepository(User) private readonly repo: Repository<User>) {}

  findById(id: string) {
    return this.repo.findOne({ where: { id } });
  }

  findByEmailWithPassword(email: string) {
    return this.repo
      .createQueryBuilder('u')
      .addSelect('u.passwordHash')
      .where('u.email = :email', { email: email.toLowerCase() })
      .getOne();
  }

  async create(data: { email: string; passwordHash: string; fullName: string; phone?: string }) {
    const user = this.repo.create({ ...data, email: data.email.toLowerCase(), phone: data.phone ?? null });
    const saved = await this.repo.save(user);
    return this.toPublic(saved);
  }

  toPublic(user: User) {
    const { passwordHash: _omit, ...rest } = user;
    return rest;
  }
}
