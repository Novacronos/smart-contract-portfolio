# Smart Contract Portfolio — novacronos

Kontrak Solidity live di **Ethereum Sepolia testnet**, ditulis dari nol (self-contained,
tanpa dependensi eksternal) dan terverifikasi on-chain. Dibuat untuk portofolio freelance.

## Kontrak live

| Kontrak | Alamat Sepolia | Deploy tx | Bukti fungsi |
|---|---|---|---|
| Counter | `0x4c3fa75dc7716c3cb6f0d9d99b83d10e8c58af83` | `0x37a5c13225fba0fe0b65336c2e8b0583e2804421a6378a2a235804d68b257060` | `increment()` → count 1 |
| NovaToken (ERC-20) | `0x333904834b1287e863692db4e56b46a68d231775` | `0xd965c00d905667fd7d73a7d044bad0386f4e2a11a4fbdcaf40ec7bd3887a95c8` | transfer 100 NOVA sukses |
| NovaCollectible (ERC-721) | `0xf0f419ebeda556c31d48ec9ebbe936965e4d05ce` | `0x511f62713f33cecb7c511e19cc37623789b0137a1ec12c568f7b88795b70cacb` | mint #0 sukses, ownerOf(0) = deployer |

Etherscan (ganti alamat di URL):
- https://sepolia.etherscan.io/address/0x333904834b1287e863692db4e56b46a68d231775
- https://sepolia.etherscan.io/address/0xf0f419ebeda556c31d48ec9ebbe936965e4d05ce

## Isi kontrak

- `contracts/Counter.sol` — counter sederhana (owner + increment + event).
- `contracts/NovaToken.sol` — ERC-20: 1.000.000 NOVA, transfer/approve/transferFrom.
- `contracts/NovaCollectible.sol` — ERC-721: mint (max 10.000), tokenURI, approval, ERC165.

## Cara kerja deploy

Pola offline-sign + broadcast via curl RPC (Hardhat send tidak stabil lewat proxy VM):
- Deploy: `hardhat-local/scripts/deploy-portfolio.js`
- Verifikasi fungsi: `hardhat-local/scripts/verify-portfolio.js`

Pelajaran: gasPrice RPC Sepolia publicnode ~0,001 gwei (di bawah base fee) bikin tx hilang
dari mempool — pakai floor 5 gwei. Estimasi gas publicnode inflated (~6,5 juta untuk ERC-20
5,5 KB); gas limit = estimasi +20%, gas tak terpakai tidak dibayar.

## Draf gig freelance

Lihat `DRAF-GIG-FIVERR.md` (judul, deskripsi, paket $50/$100/$150). Jangan publish tanpa
perintah bos.
