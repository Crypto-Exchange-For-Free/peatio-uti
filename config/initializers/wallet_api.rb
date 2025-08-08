Peatio::Wallet.registry[:bitcoind] = Bitcoin::Wallet
Peatio::Wallet.registry[:bitcoindv2] = Bitcoinv2::Wallet
Peatio::Wallet.registry[:litecoin] = Litecoin::Wallet
Peatio::Wallet.registry[:dashcoin] = Dashcoin::Wallet
Peatio::Wallet.registry[:master] = Master::Wallet

Peatio::Wallet.registry[:new_geth] = Newgeth::Eth::Wallet
Peatio::Wallet.registry[:new_geth_bsc] = Newgeth::Bsc::Wallet
