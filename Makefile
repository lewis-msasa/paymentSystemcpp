# -----------------------------
# Compiler & flags
# -----------------------------
CXX = g++
CXXFLAGS = -std=c++20 -fmodules-ts -Wall -O2

# -----------------------------
# Paths
# -----------------------------
SRC_DIR = modules
APP_DIR = app
BUILD_DIR = build
MODULE_DIR = $(BUILD_DIR)/mod
OBJ_DIR = $(BUILD_DIR)/obj

# Cross-platform mkdir
#ifeq ($(OS),Windows_NT)
#    MKDIR = if not exist $(subst /,\,$1) mkdir $(subst /,\,$1)
#else
#    MKDIR = mkdir -p $1
#endif

# -----------------------------
# Sources
# -----------------------------
COMMON_MXX = common/money.ixx
ACCOUNTS_MXX = $(SRC_DIR)/accounts/accounts.ixx
ACCOUNTS_CPP = $(SRC_DIR)/accounts/accounts.cpp
TRANS_MXX = $(SRC_DIR)/transactions/transactions.ixx
TRANS_CPP = $(SRC_DIR)/transactions/transactions.cpp
MAIN_CPP = $(APP_DIR)/main.cpp

# -----------------------------
# Targets
# -----------------------------
all: $(BUILD_DIR)/App

# Compile module interface units to BMI (binary module interface)
$(MODULE_DIR)/common.money.o: $(COMMON_MXX)
	@$(shell mkdir -p $(MODULE_DIR))
	$(CXX) $(CXXFLAGS)  -o $@ -c $<
    #$(CXX) $(CXXFLAGS) -c math_utils.ixx -o math_utils.o

$(MODULE_DIR)/accounts.o: $(ACCOUNTS_MXX) $(MODULE_DIR)/common.money.o
	@$(shell mkdir -p $(MODULE_DIR))
	$(CXX) $(CXXFLAGS) -fmodule-file=$(MODULE_DIR)/common.money.o -o $@ -c $<

$(MODULE_DIR)/transactions.o: $(TRANS_MXX) $(MODULE_DIR)/accounts.o $(MODULE_DIR)/common.money.o
	@$(shell mkdir -p $(MODULE_DIR))
	$(CXX) $(CXXFLAGS)  \
		-fmodule-file=$(MODULE_DIR)/common.money.o \
		-fmodule-file=$(MODULE_DIR)/accounts.o \
		-o $@ -c $<

# Compile module implementation units
$(OBJ_DIR)/accounts.o: $(ACCOUNTS_CPP) $(MODULE_DIR)/accounts.o
	@$(shell mkdir -p $(OBJ_DIR))
	$(CXX) $(CXXFLAGS) -fmodule-file=$(MODULE_DIR)/accounts.o -c $< -o $@

$(OBJ_DIR)/transactions.o: $(TRANS_CPP) $(MODULE_DIR)/transactions.o
	@$(shell mkdir -p $(OBJ_DIR))
	$(CXX) $(CXXFLAGS) -fmodule-file=$(MODULE_DIR)/transactions.o -c $< -o $@

# Compile main.cpp
$(OBJ_DIR)/main.o: $(MAIN_CPP) $(MODULE_DIR)/common.money.o $(MODULE_DIR)/accounts.o $(MODULE_DIR)/transactions.o
	@$(shell mkdir -p $(OBJ_DIR))
	$(CXX) $(CXXFLAGS) \
		-fmodule-file=$(MODULE_DIR)/common.money.o \
		-fmodule-file=$(MODULE_DIR)/accounts.o \
		-fmodule-file=$(MODULE_DIR)/transactions.o \
		-c $< -o $@

# Link everything
$(BUILD_DIR)/App: $(OBJ_DIR)/main.o $(OBJ_DIR)/accounts.o $(OBJ_DIR)/transactions.o
	@$(shell mkdir -p $(BUILD_DIR))
	$(CXX) $(CXXFLAGS) $^ -o $@

RM := rm -rf
ifeq ($(OS),Windows_NT)
    RM := rmdir /S /Q
endif
# Clean
clean:
	$(RM) $(BUILD_DIR)



#TESTS

# -----------------------------
# GoogleTest
# -----------------------------
GTEST_DIR = extern/googletest
GTEST_LIB = $(GTEST_DIR)/build/lib/libgtest.a

# Build GoogleTest
$(GTEST_LIB):
	@$(shell mkdir -p $(GTEST_DIR)/build)
	cd $(GTEST_DIR)/build && cmake -G "MinGW Makefiles" .. && make

# -----------------------------
# Test object files
# -----------------------------
TEST_OBJS = $(OBJ_DIR)/test_accounts.o $(OBJ_DIR)/test_transactions.o

$(OBJ_DIR)/test_accounts.o: tests/test_accounts.cpp $(MODULE_DIR)/accounts.o $(MODULE_DIR)/common.money.o
	@$(shell mkdir -p $(OBJ_DIR))
	$(CXX) $(CXXFLAGS) \
		-fmodule-file=$(MODULE_DIR)/common.money.o \
		-fmodule-file=$(MODULE_DIR)/accounts.o \
		-I$(GTEST_DIR)/googletest/include \
		-c $< -o $@

$(OBJ_DIR)/test_transactions.o: tests/test_transactions.cpp $(MODULE_DIR)/transactions.o $(MODULE_DIR)/accounts.o $(MODULE_DIR)/common.money.o
	@$(shell mkdir -p $(OBJ_DIR))
	$(CXX) $(CXXFLAGS) \
		-fmodule-file=$(MODULE_DIR)/common.money.o \
		-fmodule-file=$(MODULE_DIR)/accounts.o \
		-fmodule-file=$(MODULE_DIR)/transactions.o \
		-I$(GTEST_DIR)/googletest/include \
		-c $< -o $@

# -----------------------------
# Build test executable
# -----------------------------
tests: $(GTEST_LIB) $(TEST_OBJS)
	@$(shell mkdir -p $(BUILD_DIR))
	$(CXX) $(CXXFLAGS) $^ $(OBJ_DIR)/accounts.o $(OBJ_DIR)/transactions.o -Lextern/googletest/build/lib -lgtest_main -lgtest -mconsole -lpthread -o $(BUILD_DIR)/runTests

.PHONY: test
test: tests
	./$(BUILD_DIR)/runTests

