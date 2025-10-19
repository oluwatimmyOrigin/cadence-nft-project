// BasicNFT contract - no external imports needed

access(all) contract BasicNFT {

    access(all) var totalSupply: UInt64

    access(all) let CollectionStoragePath: StoragePath
    access(all) let MinterStoragePath: StoragePath

    // NFT resource
    access(all) resource NFT {
        access(all) let id: UInt64
        access(all) let name: String

        init(initID: UInt64, initName: String) {
            self.id = initID
            self.name = initName
        }
    }

    // Collection resource
    access(all) resource Collection {
        access(contract) var ownedNFTs: @{UInt64: NFT}

        init() {
            self.ownedNFTs <- {}
        }

        access(all) fun deposit(token: @NFT) {
            self.ownedNFTs[token.id] <-! token
        }

        access(all) fun getIDs(): [UInt64] {
            return self.ownedNFTs.keys
        }

        access(all) fun borrowNFT(id: UInt64): &NFT? {
            return &self.ownedNFTs[id]
        }

        access(all) fun withdraw(withdrawID: UInt64): @NFT {
            let token <- self.ownedNFTs.remove(key: withdrawID) ?? panic("NFT not found")
            return <- token
        }

        access(all) fun getLength(): UInt64 {
            return UInt64(self.ownedNFTs.keys.length)
        }
    }

    // Minter resource
    access(all) resource Minter {
        access(all) fun mintNFT(name: String): @NFT {
            BasicNFT.totalSupply = BasicNFT.totalSupply + 1
            return <- create NFT(initID: BasicNFT.totalSupply, initName: name)
        }
    }

    access(all) fun createEmptyCollection(): @Collection {
        return <- create Collection()
    }

    access(all) fun createMinter(): @Minter {
        return <- create Minter()
    }

    init() {
        self.totalSupply = 0
        self.CollectionStoragePath = /storage/BasicNFTCollection
        self.MinterStoragePath = /storage/BasicNFTMinter
    }
}