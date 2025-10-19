import BasicNFT from "./BasicNFT.cdc"

access(all) fun main(address: Address): [UInt64] {
    let account = getAccount(address)
    let collection = account.capabilities.get<&BasicNFT.Collection>(/public/BasicNFTCollection)
        .borrow()
        ?? panic("No collection found")

    return collection.getIDs()
}
