
## Overview

This smart contract provides a decentralized system for tracking ownership rights of digital creative works and automatically distributing revenue among multiple stakeholders. Whether you're a musician collaborating with producers and songwriters, or an artist working with designers and collaborators, this contract ensures transparent and immediate royalty splits.

## Core Features

### Copyright Registration
- Register new creative works with unique identifiers
- Define multiple owners with specific percentage shares
- Immutable ownership records on the blockchain
- Comprehensive metadata tracking (title, creator, creation date)

### Royalty Management
- Automatic payment distribution based on predefined ownership percentages
- Real-time revenue tracking per work
- Individual withdrawal system for each rights holder
- Transparent payment history

### Ownership Transfer
- Transfer ownership shares between parties
- Maintain complete audit trail of all transfers
- Secure multi-signature approval system for sensitive operations

### Analytics & Reporting
- Query total earnings per work
- View individual stakeholder balances
- Track payment distribution history
- Monitor work performance metrics

## Smart Contract Functions

### Registration Functions
- `register-work`: Create a new copyrighted work with initial owners and split percentages
- `add-owner`: Add additional stakeholders to existing works
- `update-share`: Modify ownership percentages with consensus

### Payment Functions
- `distribute-royalty`: Receive and automatically split incoming payments
- `withdraw-balance`: Allow owners to claim their accumulated earnings
- `batch-distribute`: Process multiple payments efficiently

### Query Functions
- `get-work-info`: Retrieve complete work details
- `get-owner-balance`: Check pending withdrawals for any stakeholder
- `get-total-revenue`: Calculate total earnings for a work
- `get-ownership-percentage`: View specific stakeholder shares

## Technical Specifications

- **Language**: Clarity
- **Blockchain**: Stacks
- **Testing Framework**: Clarinet
- **Contract Size**: 200+ lines
- **No External Dependencies**: Self-contained implementation

## Setup Instructions

1. Install Clarinet CLI (if not already installed)
2. Clone this repository
3. Navigate to project directory: `cd digital-royalty-splitter`
4. Run syntax check: `clarinet check`
5. Execute tests: `clarinet test`
6. Deploy to devnet: `clarinet integrate`

## Use Cases

### Music Industry
- Split streaming revenue between artists, producers, and songwriters
- Manage rights for sampled works and remixes
- Distribute sync licensing fees automatically

### Visual Arts
- Share NFT sale proceeds with collaborators
- Manage secondary market royalties
- Track digital art licensing revenue

### Publishing
- Distribute book royalties between authors and illustrators
- Manage translation rights and payments
- Track audiobook revenue splits

## Security Features

- Owner-only modification rights
- Balance verification before withdrawals
- Overflow protection on payment calculations
- Immutable registration records
- Atomic payment distribution

## Future Enhancements

While this version focuses on core functionality, potential extensions include:
- Time-locked payment releases
- Dispute resolution mechanisms
- Integration with payment gateways
- Multi-currency support
- Governance voting for major decisions

## License

This smart contract is provided as-is for educational and commercial use.

## Contributing

Contributions welcome. Please ensure all tests pass before submitting pull requests.
