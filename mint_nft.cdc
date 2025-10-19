import BasicNFT from "./BasicNFT.cdc"

transaction(name: String) {
    prepare(signer: auth(Storage, Capabilities) &Account) {
        let minter <- BasicNFT.createMinter()
        let newNFT <- minter.mintNFT(name: name)

        // Store a collection if not exists
        if signer.storage.borrow<&BasicNFT.Collection>(from: BasicNFT.CollectionStoragePath) == nil {
            signer.storage.save(<- BasicNFT.createEmptyCollection(), to: BasicNFT.CollectionStoragePath)
            
            // Link the public capability
            let cap = signer.capabilities.storage.issue<&BasicNFT.Collection>(BasicNFT.CollectionStoragePath)
            signer.capabilities.publish(cap, at: /public/BasicNFTCollection)
        }

        let collectionRef = signer.storage.borrow<&BasicNFT.Collection>(from: BasicNFT.CollectionStoragePath)!
        collectionRef.deposit(token: <- newNFT)

        destroy minter
    }

    execute {
        log("NFT minted successfully!")
    }
}
