<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;

    protected $table = 'products';
    
  
    protected $fillable = [
        "title",
        "description",
        "banner_image", 
        "cost", 
        "user_id"
    ];

    protected function casts(): array
    {
        return [
            'cost' => 'decimal:2', 
        ];
    }
}