//
// Created by lmsas on 13/02/2026.
//
import accounts;
import common.money;

#include <gtest/gtest.h>

TEST(AccountTests, CreateAccountInitialBalanceZero) {
    Account acc = create_account(1);
    EXPECT_EQ(acc.balance.amount, 0.0);
}

TEST(AccountTests, DepositIncreasesBalance) {
    Account acc = create_account(2);
    deposit(acc, {500});
    EXPECT_EQ(acc.balance.amount, 500);
}

