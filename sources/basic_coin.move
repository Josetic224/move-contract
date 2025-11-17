module my_addr::basic_coin {
    use std::signer;

    const ENOT_MODULE_OWNER: u64 = 0;
    const EINSUFFICIENT_BALANCE: u64 = 1;
    const EALREADY_HAS_BALANCE: u64 = 2;

    struct Coin has store, drop {
        value: u64
    }

    struct Balance has key {
        coin: Coin
    }

    public fun publish_balance(account: &signer) {
        let empty_coin = Coin { value: 0 };
        assert!(!exists<Balance>(signer::address_of(account)), EALREADY_HAS_BALANCE);
        move_to(account, Balance { coin: empty_coin });
    }

    public fun mint(module_owner: &signer, mint_addr: address, amount: u64) acquires Balance {
        assert!(signer::address_of(module_owner) == @my_addr, ENOT_MODULE_OWNER);
        let balance = borrow_global_mut<Balance>(mint_addr);
        balance.coin.value = balance.coin.value + amount;
    }

    public fun transfer(from: &signer, to: address, amount: u64) acquires Balance {
        let coin = withdraw(signer::address_of(from), amount);
        deposit(to, coin);
    }

    fun withdraw(addr: address, amount: u64): Coin acquires Balance {
        let balance = borrow_global_mut<Balance>(addr);
        assert!(balance.coin.value >= amount, EINSUFFICIENT_BALANCE);
        balance.coin.value = balance.coin.value - amount;
        Coin { value: amount }
    }

    fun deposit(addr: address, coin: Coin) acquires Balance {
        let balance = borrow_global_mut<Balance>(addr);
        let Coin { value } = coin;
        balance.coin.value = balance.coin.value + value;
    }

    public fun balance_of(owner: address): u64 acquires Balance {
        borrow_global<Balance>(owner).coin.value
    }
}