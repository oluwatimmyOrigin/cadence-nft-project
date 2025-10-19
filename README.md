## 🎨 BasicNFT - Flow Blockchain NFT Project

This project demonstrates a complete NFT (Non-Fungible Token) implementation on the Flow Blockchain using Cadence. It includes a custom NFT contract, minting transactions, and scripts to interact with the NFTs.

## 🔨 Getting Started

Here are some essential resources to help you hit the ground running:

- **[Flow Documentation](https://developers.flow.com/)** - The official Flow Documentation is a great starting point to start learning about [building](https://developers.flow.com/build/flow) on Flow.
- **[Cadence Documentation](https://cadence-lang.org/docs/language)** - Cadence is the native language for the Flow Blockchain. It is a resource-oriented programming language that is designed for developing smart contracts.  The documentation is a great place to start learning about the language.
- **[Visual Studio Code](https://code.visualstudio.com/)** and the **[Cadence Extension](https://marketplace.visualstudio.com/items?itemName=onflow.cadence)** - It is recommended to use the Visual Studio Code IDE with the Cadence extension installed.  This will provide syntax highlighting, code completion, and other features to support Cadence development.
- **[Flow Clients](https://developers.flow.com/tools/clients)** - There are clients available in multiple languages to interact with the Flow Blockchain.  You can use these clients to interact with your smart contracts, run transactions, and query data from the network.
- **[Block Explorers](https://developers.flow.com/ecosystem/block-explorers)** - Block explorers are tools that allow you to explore on-chain data.  You can use them to view transactions, accounts, events, and other information.  [Flowser](https://flowser.dev/) is a powerful block explorer for local development on the Flow Emulator.

## 📦 Project Structure

This NFT project contains the following files:

### Core Files
- `BasicNFT.cdc` - The main NFT contract containing the NFT resource, Collection resource, and Minter resource
- `mint_nft.cdc` - Transaction to mint new NFTs and store them in a collection
- `get_ids.cdc` - Script to retrieve all NFT IDs from a user's collection
- `flow.json` - Project configuration file with contract deployment settings

### Additional Files
- `HelloWorld.cdc` - Simple hello world contract (template)
- `say_hello.cdc` - Script to call the hello world contract
- `/cadence` - Standard Cadence project structure with example contracts
  - `/contracts/Counter.cdc` - Example counter contract
  - `/scripts/GetCounter.cdc` - Script to read counter value
  - `/transactions/IncrementCounter.cdc` - Transaction to increment counter
  - `/tests/Counter_test.cdc` - Tests for counter functionality

## 🚀 Running the NFT Project

### Prerequisites

1. **Start the Flow Emulator:**
   ```shell
   flow emulator start
   ```

2. **Deploy the Contracts:**
   ```shell
   flow project deploy
   ```

### Minting NFTs

To mint a new NFT, use the following command:

```shell
flow transactions send ./mint_nft.cdc "Your NFT Name" --signer emulator-account
```

**Example:**
```shell
flow transactions send ./mint_nft.cdc "FlowNFT #1" --signer emulator-account
```

### Retrieving NFT IDs

To get all NFT IDs from a collection, use the following command:

```shell
flow scripts execute ./get_ids.cdc 0xf8d6e0586b0a20c7
```

Replace `0xf8d6e0586b0a20c7` with the address of the account you want to query.

### Example Workflow

1. **Mint your first NFT:**
   ```shell
   flow transactions send ./mint_nft.cdc "My First NFT" --signer emulator-account
   ```

2. **Check the NFT was minted:**
   ```shell
   flow scripts execute ./get_ids.cdc 0xf8d6e0586b0a20c7
   ```

3. **Mint more NFTs:**
   ```shell
   flow transactions send ./mint_nft.cdc "My Second NFT" --signer emulator-account
   flow transactions send ./mint_nft.cdc "My Third NFT" --signer emulator-account
   ```

4. **Verify all NFTs:**
   ```shell
   flow scripts execute ./get_ids.cdc 0xf8d6e0586b0a20c7
   ```

### Running the Example Counter Project

You can also run the included counter example:

```shell
# Execute the GetCounter script
flow scripts execute cadence/scripts/GetCounter.cdc

# Send the IncrementCounter transaction
flow transactions send cadence/transactions/IncrementCounter.cdc
```

To learn more about using the CLI, check out the [Flow CLI Documentation](https://developers.flow.com/tools/flow-cli).

## 🎨 NFT Contract Features

The `BasicNFT.cdc` contract includes:

### NFT Resource
- **Unique ID**: Each NFT has a unique identifier
- **Name**: Customizable name for each NFT
- **Immutable**: Once created, NFT properties cannot be changed

### Collection Resource
- **Storage**: Store multiple NFTs in a single collection
- **Deposit**: Add new NFTs to the collection
- **Withdraw**: Remove NFTs from the collection
- **Borrow**: Get a reference to a specific NFT without removing it
- **Get IDs**: Retrieve all NFT IDs in the collection
- **Get Length**: Get the total number of NFTs in the collection

### Minter Resource
- **Mint NFTs**: Create new NFTs with custom names
- **Auto-incrementing IDs**: Each new NFT gets a unique sequential ID
- **Controlled Access**: Only accounts with the minter resource can create NFTs

### Modern Cadence 1.0 Features
- **Capability-based Access**: Uses the new Capability Controller API
- **Resource-oriented Design**: Follows Cadence best practices
- **Type Safety**: Strong typing throughout the contract

## ✅ Project Status

This project has been successfully implemented and tested:

- ✅ **BasicNFT Contract**: Fully functional NFT contract with modern Cadence 1.0 syntax
- ✅ **Minting Transaction**: Successfully mints NFTs and stores them in collections
- ✅ **Collection Management**: Proper capability linking for public access
- ✅ **Script Integration**: Working script to retrieve NFT IDs from collections
- ✅ **Testing**: All components tested and verified working

### Recent Updates
- Updated to use Cadence 1.0 syntax with `auth(Storage, Capabilities) &Account`
- Implemented proper capability publishing using the Capability Controller API
- Fixed import statements to use local file references
- Added comprehensive error handling and resource management

## 👨‍💻 Start Developing

### Creating a New Contract

To add a new contract to your project, run the following command:

```shell
flow generate contract
```

This command will create a new contract file and add it to the `flow.json` configuration file.

### Creating a New Script

To add a new script to your project, run the following command:

```shell
flow generate script
```

This command will create a new script file.  Scripts are used to read data from the blockchain and do not modify state (i.e. get the current balance of an account, get a user's NFTs, etc).

You can import any of your own contracts or installed dependencies in your script file using the `import` keyword.  For example:

```cadence
import "Counter"
```

### Creating a New Transaction

To add a new transaction to your project you can use the following command:

```shell
flow generate transaction
```

This command will create a new transaction file.  Transactions are used to modify the state of the blockchain (i.e purchase an NFT, transfer tokens, etc).

You can import any dependencies as you would in a script file.

### Creating a New Test

To add a new test to your project you can use the following command:

```shell
flow generate test
```

This command will create a new test file.  Tests are used to verify that your contracts, scripts, and transactions are working as expected.

### Installing External Dependencies

If you want to use external contract dependencies (such as NonFungibleToken, FlowToken, FungibleToken, etc.) you can install them using [Flow CLI Dependency Manager](https://developers.flow.com/tools/flow-cli/dependency-manager).

For example, to install the NonFungibleToken contract you can use the following command:

```shell
flow deps add mainnet://1d7e57aa55817448.NonFungibleToken
```

Contracts can be found using [ContractBrowser](https://contractbrowser.com/), but be sure to verify the authenticity before using third-party contracts in your project.

## 🧪 Testing

To verify that your project is working as expected you can run the tests using the following command:

```shell
flow test
```

This command will run all tests with the `_test.cdc` suffix (these can be found in the `cadence/tests` folder). You can add more tests here using the `flow generate test` command (or by creating them manually).

To learn more about testing in Cadence, check out the [Cadence Test Framework Documentation](https://cadence-lang.org/docs/testing-framework).

## 🚀 Deploying Your Project

To deploy your project to the Flow network, you must first have a Flow account and have configured your deployment targets in the `flow.json` configuration file.

You can create a new Flow account using the following command:

```shell
flow accounts create
```

Learn more about setting up deployment targets in the [Flow CLI documentation](https://developers.flow.com/tools/flow-cli/deployment/project-contracts).

### Deploying to the Flow Emulator

To deploy your project to the Flow Emulator, start the emulator using the following command:

```shell
flow emulator --start
```

To deploy your project, run the following command:

```shell
flow project deploy --network=emulator
```

This command will start the Flow Emulator and deploy your project to it. You can now interact with your project using the Flow CLI or alternate [client](https://developers.flow.com/tools/clients).

### Deploying to Flow Testnet

To deploy your project to Flow Testnet you can use the following command:

```shell
flow project deploy --network=testnet
```

This command will deploy your project to Flow Testnet. You can now interact with your project on this network using the Flow CLI or any other Flow client.

### Deploying to Flow Mainnet

To deploy your project to Flow Mainnet you can use the following command:

```shell
flow project deploy --network=mainnet
```

This command will deploy your project to Flow Mainnet. You can now interact with your project using the Flow CLI or alternate [client](https://developers.flow.com/tools/clients).

## 📚 Other Resources

- [Cadence Design Patterns](https://cadence-lang.org/docs/design-patterns)
- [Cadence Anti-Patterns](https://cadence-lang.org/docs/anti-patterns)
- [Flow Core Contracts](https://developers.flow.com/build/core-contracts)

## 🤝 Community
- [Flow Community Forum](https://forum.flow.com/)
- [Flow Discord](https://discord.gg/flow)
- [Flow Twitter](https://x.com/flow_blockchain)
