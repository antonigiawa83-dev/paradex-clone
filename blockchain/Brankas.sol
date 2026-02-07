// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title BrankasTradex
 * @dev Kontrak ini berfungsi untuk menyimpan aset user secara aman di blockchain.
 */
contract BrankasTradex {
    // SECURITY: Mapping ini mencatat saldo setiap user secara permanen & transparan
    mapping(address => uint256) public saldo;

    // Kejadian (Event) untuk mencatat aktivitas di riwayat blockchain
    event Setoran(address indexed user, uint256 jumlah);
    event Tarikan(address indexed user, uint256 jumlah);

    // Fungsi untuk simpan uang (Deposit)
    function deposit() public payable {
        require(msg.value > 0, "Jumlah deposit harus lebih dari 0");
        saldo[msg.sender] += msg.value;
        emit Setoran(msg.sender, msg.value);
    }

    // SECURITY: Fungsi tarik uang dengan pengecekan saldo yang ketat
    function withdraw(uint256 jumlah) public {
        // Cek apakah saldo mencukupi (Mencegah pencurian/bug saldo minus)
        require(saldo[msg.sender] >= jumlah, "Maaf, saldo kamu tidak mencukupi!");
        
        // Kurangi saldo sebelum mengirim uang (Mencegah Reentrancy Attack)
        saldo[msg.sender] -= jumlah;
        
        // Kirim uang ke dompet user
        payable(msg.sender).transfer(jumlah);
        emit Tarikan(msg.sender, jumlah);
    }

    // Fungsi untuk melihat total saldo di dalam brankas
    function cekTotalDanaBrankas() public view returns (uint256) {
        return address(this).balance;
    }
}