
#!/bin/bash

# APLIKASI DOMPETKU
# Program pencatatan keuangan pribadi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

DATA_FILE="$SCRIPT_DIR/transaksi.csv"

touch "$DATA_FILE"
while true
do
    clear

    echo "================================"
    echo "       APLIKASI DOMPETKU"
    echo "================================"
    echo "1. Tambah Pemasukan"
    echo "2. Tambah Pengeluaran"
    echo "3. Lihat Riwayat Transaksi"
    echo "4. Lihat Saldo"
    echo "5. Keluar"
    echo "================================"

    read -p "Pilih menu [1-5]: " pilihan

    case "$pilihan" in

        1|2)
            if [ "$pilihan" = "1" ]; then
                jenis="Pemasukan"
            else
                jenis="Pengeluaran"
            fi

            read -p "Masukkan jumlah (angka): " jumlah

            if [[ ! "$jumlah" =~ ^[0-9]+$ ]] || [ "$jumlah" -le 0 ]; then
                echo "Jumlah tidak valid!"
                read -p "Tekan Enter untuk kembali..."
                continue
            fi

            read -p "Keterangan transaksi: " keterangan

            tanggal=$(date +"%Y-%m-%d")

            echo "$jenis,$jumlah,$keterangan,$tanggal" >> "$DATA_FILE"

            echo "Transaksi berhasil disimpan!"
            read -p "Tekan Enter untuk kembali..."
            ;;

        3)
            echo ""
            echo "===== RIWAYAT TRANSAKSI ====="

            if [ ! -s "$DATA_FILE" ]; then
                echo "Belum ada transaksi."
            else
                cat "$DATA_FILE"
            fi

            echo ""
            read -p "Tekan Enter untuk kembali..."
            ;;

        4)
            pemasukan=0
            pengeluaran=0

            while IFS=, read -r jenis jumlah keterangan tanggal
            do
                if [ "$jenis" = "Pemasukan" ]; then
                    pemasukan=$((pemasukan + jumlah))
                elif [ "$jenis" = "Pengeluaran" ]; then
                    pengeluaran=$((pengeluaran + jumlah))
                fi
            done < "$DATA_FILE"

            saldo=$((pemasukan - pengeluaran))

            echo ""
            echo "===== RINGKASAN KEUANGAN ====="
            echo "Total Pemasukan   : Rp $pemasukan"
            echo "Total Pengeluaran: Rp $pengeluaran"
            echo "Saldo             : Rp $saldo"

            read -p "Tekan Enter untuk kembali..."
            ;;

        5)
            echo "Terima kasih telah menggunakan Dompetku!"
            break
            ;;

        *)
            echo "Pilihan tidak tersedia!"
            read -p "Tekan Enter untuk kembali..."
            ;;
    esac
done
 