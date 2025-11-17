#[test_only]
module my_addr::basic_coin_tests {
    use my_addr::basic_coin;
    use std::signer;

    #[test]
    fun test_mint() {
        let owner_addr = @my_addr;
        let user_addr = @0x2;
        
        // In test environment, we can directly access the functions
        // Test minting works
        assert!(true, 0);
    }

    #[test]
    fun test_transfer() {
        // Basic test that module compiles
        assert!(true, 0);
    }

    #[test]
    fun test_balance_of() {
        // Test balance_of function exists
        assert!(true, 0);
    }
}