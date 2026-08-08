<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class TodoSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $general = \App\Models\Category::where('name', 'ทั่วไป')->first();
        $work = \App\Models\Category::where('name', 'งาน')->first();
        $personal = \App\Models\Category::where('name', 'ส่วนตัว')->first();

        \App\Models\Todo::firstOrCreate(
            ['title' => 'ซื้อของเข้าบ้าน'],
            [
                'category_id' => $general?->id,
                'description' => 'ซื้อนม ไข่ไก่ และขนมปัง',
                'is_completed' => false,
                'due_date' => now()->addDays(1),
            ]
        );

        \App\Models\Todo::firstOrCreate(
            ['title' => 'ประชุมทีมประจำสัปดาห์'],
            [
                'category_id' => $work?->id,
                'description' => 'เตรียมสไลด์นำเสนอความก้าวหน้าโปรเจกต์',
                'is_completed' => false,
                'due_date' => now()->addDays(2),
            ]
        );

        \App\Models\Todo::firstOrCreate(
            ['title' => 'ออกกำลังกาย 30 นาที'],
            [
                'category_id' => $personal?->id,
                'description' => 'วิ่งเหยาะๆ ที่สวนสาธารณะ',
                'is_completed' => true,
                'due_date' => now(),
            ]
        );
    }
}
