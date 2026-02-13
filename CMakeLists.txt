cmake_minimum_required(VERSION 3.31)

message(STATUS "C++ compiler: ${CMAKE_CXX_COMPILER}")
message(STATUS "C++ compiler ID: ${CMAKE_CXX_COMPILER_ID}")


project(PaymentSystem LANGUAGES CXX)

cmake_policy(SET CMP0155 NEW)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)



# ---------------------------
# Common module
# ---------------------------
add_library(Common)

set_target_properties(Common PROPERTIES CXX_SCAN_FOR_MODULES OFF)

target_sources(Common
   PRIVATE
        common/money.cpp
   PUBLIC
      FILE_SET cxx_modules TYPE CXX_MODULES FILES common/money.ixx
)
# ---------------------------
# Accounts module
# ---------------------------
add_library(Accounts)

set_target_properties(Accounts PROPERTIES CXX_SCAN_FOR_MODULES OFF)

target_sources(Accounts
        PRIVATE
           modules/accounts/accounts.cpp
        PUBLIC
           FILE_SET cxx_modules TYPE CXX_MODULES FILES modules/accounts/accounts.ixx
)

target_link_libraries(Accounts PUBLIC Common)
add_dependencies(Accounts Common)

# ---------------------------
# Transactions module
# ---------------------------
add_library(Transactions)

set_target_properties(Transactions PROPERTIES CXX_SCAN_FOR_MODULES OFF)

target_sources(Transactions
        PRIVATE
            modules/transactions/transactions.cpp
        PUBLIC
           FILE_SET cxx_modules TYPE CXX_MODULES FILES modules/transactions/transactions.ixx
)

target_link_libraries(Transactions PUBLIC Accounts Common)
add_dependencies(Transactions Accounts Common)

# Disable scanning for all module targets
set_target_properties(Common Accounts Transactions
        PROPERTIES CXX_SCAN_FOR_MODULES OFF
)


# ---------------------------
# App
# ---------------------------
add_executable(App app/main.cpp)

#target_link_libraries(App PRIVATE Transactions Accounts Common)
#
##add_dependencies(Accounts Common)
##add_dependencies(Transactions Accounts Common)
add_dependencies(App Transactions Accounts Common)
