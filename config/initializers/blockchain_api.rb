Peatio::Blockchain.registry[:bitcoin] = Bitcoin::Blockchain
Peatio::Blockchain.registry[:bitcoinv2] = Bitcoinv2::Blockchain
Peatio::Blockchain.registry[:dogecoin] = Dogecoin::Blockchain
Peatio::Blockchain.registry[:litecoin] = Litecoin::Blockchain
Peatio::Blockchain.registry[:dashcoin] = Dashcoin::Blockchain
Peatio::Blockchain.registry[:master] = Master::Blockchain

Peatio::Blockchain.registry[:new_geth] = Newgeth::Eth::Blockchain
Peatio::Blockchain.registry[:new_geth_bsc] = Newgeth::Bsc::Blockchain