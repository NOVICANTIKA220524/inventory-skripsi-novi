<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Barang extends Model
{
    use HasFactory;

    // 1. Nama tabel riyel di database
    protected $table = 'tb_barang'; 

    // 2. Pengaturan Primary Key khusus menggunakan kode_brg (bukan id angka)
    protected $primaryKey = 'kode_brg'; 
    protected $keyType = 'string';
    public $timestamps = false; 

    // 3. Properti fillable yang sudah mencakup kolom rak, keterangan, dan supplier
    protected $fillable = [
        'kode_brg',
        'nama_brg',
        'stok',
        'keterangan',
        'rak', // Kolom lokasi rak sudah aman terdaftar di sini
        'supplier',
    ];
}