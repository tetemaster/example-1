<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        \App\Models\Category::firstOrCreate(
            ['name' => 'ทั่วไป'],
            ['description' => 'หมวดหมู่ทั่วไปสำหรับงานประจำวัน', 'color' => '#6B7280']
        );

        \App\Models\Category::firstOrCreate(
            ['name' => 'งาน'],
            ['description' => 'งานที่เกี่ยวข้องกับบริษัทหรือโปรเจกต์', 'color' => '#EF4444']
        );

        \App\Models\Category::firstOrCreate(
            ['name' => 'ส่วนตัว'],
            ['description' => 'เรื่องส่วนตัวและการเรียนรู้', 'color' => '#10B981']
        );
    }
}
