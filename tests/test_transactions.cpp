//
// Created by lmsas on 13/02/2026.
//
import accounts;
import transactions;
import common.money;

#include <gtest/gtest.h>

TEST(TransactionTests, TransferMovesMoney) {
    Account a = create_account(1);
    Account b = create_account(2);

    deposit(a, {1000});
    transfer(a, b, {300});

    EXPECT_EQ(a.balance.amount, 700);
    EXPECT_EQ(b.balance.amount, 300);
}


