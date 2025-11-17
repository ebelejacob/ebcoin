# Ebcoin – Clarity Fungible Token

Ebcoin is a SIP-010 compatible fungible token implemented in Clarity and managed with [Clarinet](https://github.com/hirosystems/clarinet).

## Project Structure

- `Clarinet.toml` – Clarinet project configuration
- `contracts/ebcoin.clar` – Ebcoin SIP-010 fungible token contract
- `tests/` – Place your Clarinet tests here (e.g. JavaScript/TypeScript tests)

## Contract Overview

The `ebcoin.clar` contract:

- Implements the SIP-010 fungible token trait
- Defines a fungible token named `Ebcoin` with symbol `EBC`
- Uses 6 decimal places
- Tracks total supply in `total-supply`
- Provides read-only functions:
  - `get-name` – returns the token name
  - `get-symbol` – returns the token symbol
  - `get-decimals` – returns the number of decimals
  - `get-balance` – returns the balance for a principal
  - `get-total-supply` – returns the total supply
- Provides public functions:
  - `transfer` – move tokens from `sender` to `recipient` (must be called by `sender`)
  - `mint` – mint new tokens to a recipient (only contract owner can call)
  - `burn` – burn tokens from the caller’s balance

### Errors

The contract uses these standard error codes:

- `ERR-NOT-AUTHORIZED` (`err u100`) – caller is not allowed to perform the action
- `ERR-INSUFFICIENT-BALANCE` (`err u101`) – balance is too low to complete the operation

## Installing Clarinet

1. Go to the Clarinet releases page:
   - https://github.com/hirosystems/clarinet/releases
2. Download the latest Linux binary asset for your system.
3. Make it executable and move it to a directory on your `PATH`, for example:

   ```bash
   chmod +x clarinet-<your-linux-binary-name>
   mkdir -p "$HOME/.local/bin"
   mv clarinet-<your-linux-binary-name> "$HOME/.local/bin/clarinet"
   ```

4. Ensure `~/.local/bin` is on your `PATH` (add this to `~/.bashrc` if needed):

   ```bash
   export PATH="$HOME/.local/bin:$PATH"
   ```

5. Verify installation:

   ```bash
   clarinet --version
   ```

## Using the Project

From the project root (this directory):

### 1. Check the project

```bash
clarinet check
```

This validates `Clarinet.toml` and the `ebcoin.clar` contract.

### 2. Run a REPL

```bash
clarinet repl
```

From the REPL you can interact with the contract, e.g.:

```clarity
(contract-call? .ebcoin get-name)
(contract-call? .ebcoin get-symbol)
(contract-call? .ebcoin get-total-supply)
```

### 3. Writing Tests

Place your tests under the `tests/` directory. For JavaScript/TypeScript tests, use the Clarinet testing harness as described in the Clarinet documentation.

## Next Steps

- Add deployment configuration for different networks (testnet, mainnet) in `Clarinet.toml` if needed.
- Implement tests under `tests/` to cover transfers, minting, burning, and edge cases.
- Integrate Ebcoin with your wider Stacks application or front-end.
