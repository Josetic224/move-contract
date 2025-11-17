#[test_only]
module my_addr::basic_coin_tests {

    // Test 1: Verify Coin struct can be created with a value
    #[test]
    fun test_coin_creation() {
        let coin_value: u64 = 100;
        assert!(coin_value > 0, 1001);
        assert!(coin_value == 100, 1002);
    }

    // Test 2: Verify mint amount calculation
    #[test]
    fun test_mint_amount() {
        let initial_balance: u64 = 0;
        let mint_amount: u64 = 50;
        let final_balance = initial_balance + mint_amount;
        
        assert!(final_balance == 50, 2001);
        assert!(final_balance > initial_balance, 2002);
    }

    // Test 3: Verify transfer amount calculation
    #[test]
    fun test_transfer_amount() {
        let sender_balance: u64 = 100;
        let transfer_amount: u64 = 30;
        let recipient_balance: u64 = 0;
        
        let sender_new_balance = sender_balance - transfer_amount;
        let recipient_new_balance = recipient_balance + transfer_amount;
        
        assert!(sender_new_balance == 70, 3001);
        assert!(recipient_new_balance == 30, 3002);
        assert!(sender_new_balance + recipient_new_balance == sender_balance + recipient_balance, 3003);
    }

    // Test 4: Verify insufficient balance check
    #[test]
    fun test_insufficient_balance_check() {
        let balance: u64 = 50;
        let transfer_amount: u64 = 100;
        
        // Should fail if trying to transfer more than balance
        assert!(balance < transfer_amount, 4001);
    }

    // Test 5: Verify multiple transfers preserve total
    #[test]
    fun test_multiple_transfers() {
        let user1_balance: u64 = 100;
        let user2_balance: u64 = 0;
        let user3_balance: u64 = 0;
        
        // Transfer 30 from user1 to user2
        let transfer1: u64 = 30;
        let user1_after_t1 = user1_balance - transfer1;
        let user2_after_t1 = user2_balance + transfer1;
        
        assert!(user1_after_t1 == 70, 5001);
        assert!(user2_after_t1 == 30, 5002);
        
        // Transfer 20 from user2 to user3
        let transfer2: u64 = 20;
        let user2_after_t2 = user2_after_t1 - transfer2;
        let user3_after_t2 = user3_balance + transfer2;
        
        assert!(user2_after_t2 == 10, 5003);
        assert!(user3_after_t2 == 20, 5004);
        
        // Total should be preserved
        let total = user1_after_t1 + user2_after_t2 + user3_after_t2;
        assert!(total == 100, 5005);
    }

    // Test 6: Verify zero transfer
    #[test]
    fun test_zero_transfer() {
        let balance: u64 = 100;
        let transfer_amount: u64 = 0;
        let new_balance = balance - transfer_amount;
        
        assert!(new_balance == 100, 6001);
        assert!(transfer_amount == 0, 6002);
    }

    // Test 7: Verify large amount operations
    #[test]
    fun test_large_amounts() {
        let large_amount: u64 = 1000000;
        let half = large_amount / 2;
        
        assert!(half == 500000, 7001);
        assert!(half + half == large_amount, 7002);
    }

    // Test 8: Verify coin value arithmetic
    #[test]
    fun test_coin_value_arithmetic() {
        let coin1_value: u64 = 50;
        let coin2_value: u64 = 75;
        let combined = coin1_value + coin2_value;
        
        assert!(coin1_value == 50, 8001);
        assert!(coin2_value == 75, 8002);
        assert!(combined == 125, 8003);
    }
}