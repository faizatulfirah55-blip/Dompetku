 
<?php
header('Content-Type: application/json');

$dataFile = __DIR__ . '/transaksi.csv';

$transaksi = [];

if (file_exists($dataFile)) {
    $file = fopen($dataFile, 'r');

    while (($data = fgetcsv($file)) !== false) {
        if (count($data) >= 4) {
            $transaksi[] = [
                'jenis' => $data[0],
                'jumlah' => (int) $data[1],
                'keterangan' => $data[2],
                'tanggal' => $data[3]
            ];
        }
    }

    fclose($file);
}

echo json_encode([
    'status' => 'success',
    'transaksi' => $transaksi
]);
