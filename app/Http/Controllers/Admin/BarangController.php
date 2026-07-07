<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Barang;
use App\Models\Rak;       
use App\Models\Supplier;  

class BarangController extends Controller
{
    public function index()
    {
        $data_barang = Barang::all();
        $data_rak = Rak::all();         
        $data_supplier = Supplier::all(); 

        return view('admin.barang.index', compact('data_barang', 'data_rak', 'data_supplier'));
    } // Hanya satu kurung kurawal di sini untuk menutup method index()

   public function store(Request $request)
    {
        $request->validate([
            'nama_brg'   => 'required|string|max:255',
            'stok'        => 'required|integer|min:0',
            'keterangan'  => 'nullable|string',
            'rak'         => 'required',
            'supplier'    => 'required',
        ]);

        // PERBAIKAN LOGIKA ANTI-BENTROK: Urutkan berdasarkan panjang karakter dan teks secara rill
        $lastBarang = Barang::orderByRaw('LENGTH(kode_brg) DESC')
                            ->orderBy('kode_brg', 'DESC')
                            ->first();
        
        if (!$lastBarang) {
            $kode_brg = 'BRG-001';
        } else {
            // Mengambil nomor dari kode terakhir dan menambahkannya dengan 1
            $subKode = substr($lastBarang->kode_brg, 4); 
            $noUrut  = (int)$subKode + 1;
            $kode_brg = 'BRG-' . sprintf("%03s", $noUrut); 
        }

        // Menyimpan data beserta kode_brg baru
        Barang::create([
            'kode_brg'   => $kode_brg, 
            'nama_brg'   => $request->nama_brg,
            'stok'        => $request->stok,
            'keterangan'  => $request->keterangan,
            'rak'         => $request->rak,
            'supplier'    => $request->supplier,
        ]);

        return redirect()->route('admin.barang.index')->with('success', 'Barang berhasil ditambahkan dengan kode ' . $kode_brg);
    }
    // Parameter menggunakan $kode_brg
    public function update(Request $request, $kode_brg)
    {
        $request->validate([
            'nama_brg'   => 'required|string|max:255',
            'stok'        => 'required|integer|min:0',
            'keterangan'  => 'nullable|string',
        ]);

        // Cari berdasarkan kolom kode_brg
        $barang = Barang::where('kode_brg', $kode_brg)->firstOrFail();
        $barang->update([
            'nama_brg'   => $request->nama_brg,
            'stok'        => $request->stok,
            'keterangan'  => $request->keterangan,
        ]);

        return redirect()->route('admin.barang.index')->with('success', 'Data barang berhasil diperbarui!');
    }

    // Parameter menggunakan $kode_brg
    public function destroy($kode_brg)
    {
        // Cari berdasarkan kolom kode_brg
        $barang = Barang::where('kode_brg', $kode_brg)->firstOrFail();
        $barang->delete();

        return redirect()->route('admin.barang.index')->with('success', 'Data barang berhasil dihapus!');
    }
} // Kurung kurawal terakhir ini yang bertugas menutup class BarangController