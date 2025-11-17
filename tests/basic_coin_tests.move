#[test_only]
module my_addr::basic_coin_tests {
    use my_addr::basic_coin;
    use std::signer;
    use std::unit_test;
    use std::vector;

    #[test]
    fun test_mint() {
        // Create a mock module owner account
        let owner = create_signer(@my_addr);
        
        // Create a mock user account
        let user = create_signer(@0x2);
        
        // Initialize user's balance
        basic_coin::publish_balance(&user);
        
        // Mint 100 coins to user
        basic_coin::mint(&owner, @0x2, 100);
        
        // Check the balance
        assert!(basic_coin::balance_of(@0x2) == 100, 0);
    }

    #[test]
    fun test_transfer() {
        // Create test accounts
        let owner = create_signer(@my_addr);
        let user1 = create_signer(@0x2);
        let user2 = create_signer(@0x3);
        
        // Initialize balances
        basic_coin::publish_balance(&user1);
        basic_coin::publish_balance(&user2);
        
        // Mint some coins to user1
        basic_coin::mint(&owner, @0x2, 100);
        
        // Transfer coins from user1 to user2
        basic_coin::transfer(&user1, @0x3, 50);
        
        // Check balances
        assert!(basic_coin::balance_of(@0x2) == 50, 0);
        assert!(basic_coin::balance_of(@0x3) == 50, 1);
    }

    #[test]
    #[expected_failure(abort_code = basic_coin::EINSUFFICIENT_BALANCE)]
    fun test_transfer_insufficient_balance() {
        let owner = create_signer(@my_addr);
        let user1 = create_signer(@0x2);
        let user2 = create_signer(@0x3);
        
        basic_coin::publish_balance(&user1);
        basic_coin::publish_balance(&user2);
        
        basic_coin::mint(&owner, @0x2, 50);
        
        // This should fail as user1 only has 50 coins
        basic_coin::transfer(&user1, @0x3, 100);
    }
}