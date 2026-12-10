# Jasa Deploy Smart Contract — ERC-20, NFT & Kontrak Kustom (Testnet Sepolia)

## Judul gig
**I will deploy your ERC-20 token, NFT collection, or custom smart contract on Ethereum testnet**

## Deskripsi
Punya ide token atau koleksi NFT tapi belum bisa deploy sendiri? Gue bantu dari nol sampai kontrak lu live di blockchain dan terverifikasi.

**Yang lu dapat:**
- Kontrak ERC-20 (token sendiri, nama + simbol + supply sesuai request)
- Kontrak ERC-721 / NFT collection (mint, metadata, max supply)
- Atau kontrak kustom sederhana (counter, voting, escrow, dsb.)
- Deploy ke **Sepolia testnet** (gratis, tanpa gas fee mainnet)
- Alamat kontrak + link Etherscan + tx hash deploy
- Kode sumber lengkap (Solidity, MIT license) + instruksi cara pakainya

**Bukti kerja nyata (live di Sepolia, bisa dicek di Etherscan):**
- Counter — alamat: `0x4c3fa75dc7716c3cb6f0d9d99b83d10e8c58af83`
  - Deploy tx: `0x37a5c13225fba0fe0b65336c2e8b0583e2804421a6378a2a235804d68b257060`
- NovaToken (ERC-20, 1.000.000 NOVA) — alamat: `0x333904834b1287e863692db4e56b46a68d231775`
  - Deploy tx: `0xd965c00d905667fd7d73a7d044bad0386f4e2a11a4fbdcaf40ec7bd3887a95c8` (blok 12309658)
  - Bukti: transfer 100 NOVA sukses on-chain
- NovaCollectible (ERC-721, max 10.000) — alamat: `0xf0f419ebeda556c31d48ec9ebbe936965e4d05ce`
  - Deploy tx: `0x511f62713f33cecb7c511e19cc37623789b0137a1ec12c568f7b88795b70cacb` (blok 12309659)
  - Bukti: mint NFT #0 sukses on-chain, owner = burn wallet

Semua kontrak ditulis dari nol, self-contained, dan sudah dites deploy + panggil fungsi on-chain.

## Paket & harga pemula
| Paket | Harga | Isi |
|---|---|---|
| Basic | $50 | 1 kontrak sederhana (Counter / ERC-20 standar), deploy Sepolia, kode sumber |
| Standard | $100 | ERC-20 custom ATAU NFT collection (mint + metadata), deploy + verifikasi Etherscan |
| Premium | $150 | ERC-20 + NFT + 1 kontrak kustom, deploy + verifikasi + dokumentasi cara pakai |

**Catatan:** harga testnet. Deploy mainnet bisa dibahas terpisah (gas fee mainnet ditanggung buyer).

## Yang gue butuh dari buyer
1. Nama token / koleksi + simbol + total supply (atau mint rules buat NFT)
2. Jaringan tujuan (default: Sepolia testnet)
3. Alamat wallet penerima (opsional — buat jadi owner kontrak)

## FAQ singkat
- **Apakah ini mainnet?** Bukan — default Sepolia testnet, aman buat belajar/demo. Mainnet bisa on request.
- **Berapa lama?** 1–2 hari per kontrak.
- **Apakah kodenya aman diaudit?** Kontrak sederhana, open-source, bisa dicek siapa pun. Untuk dana besar, selalu audit profesional dulu.
