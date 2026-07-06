<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class DesignRequest extends Model
{
    protected $guarded = [];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function serviceType()
    {
        return $this->belongsTo(ServiceType::class);
    }
}