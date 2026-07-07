<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ServiceType extends Model
{
    protected $guarded = [];

    protected $casts = [
        'base_price' => 'float',
    ];
}
