
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_alu_top is
end entity tb_alu_top;

architecture test of tb_alu_top is

    signal A        : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal B        : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal sel      : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');

    signal clk      : STD_LOGIC := '0';
    signal rst      : STD_LOGIC := '0';

    signal result   : STD_LOGIC_VECTOR(15 downto 0);
    signal zero     : STD_LOGIC;
    signal carry    : STD_LOGIC;
    signal overflow : STD_LOGIC;

begin

    DUT: entity work.alu_top
        port map (
            A        => A,
            B        => B,
            sel      => sel,
            clk      => clk,
            rst      => rst,
            result   => result,
            zero     => zero,
            carry    => carry,
            overflow => overflow
        );

    -- 10 ns clock period
    clk <= not clk after 5 ns;

    stimulus: process
    begin
        -- Initial synchronous reset
        rst <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0000" and
            zero = '0' and
            carry = '0' and
            overflow = '0'
        report "Initial reset FAILED"
        severity error;

        rst <= '0';
        wait until rising_edge(clk);
        wait for 1 ns;

        ------------------------------------------------
        -- Test 1: ADD
        ------------------------------------------------
        A <= x"0005";
        B <= x"0003";
        sel <= "0000";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0008" and
               zero = '0' and carry = '0' and overflow = '0'
            report "Test 1 FAILED: ADD"
            severity error;


        ------------------------------------------------
        -- Test 2: SUB
        ------------------------------------------------
        A <= x"0005";
        B <= x"0003";
        sel <= "0001";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0002" and carry = '1'
            report "Test 2 FAILED: SUB"
            severity error;


        ------------------------------------------------
        -- Test 3: AND
        ------------------------------------------------
        A <= x"00FF";
        B <= x"0F0F";
        sel <= "0010";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"000F"
            report "Test 3 FAILED: AND"
            severity error;


        ------------------------------------------------
        -- Test 4: OR
        ------------------------------------------------
        A <= x"00F0";
        B <= x"000F";
        sel <= "0011";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"00FF"
            report "Test 4 FAILED: OR"
            severity error;


        ------------------------------------------------
        -- Test 5: XOR
        ------------------------------------------------
        A <= x"AAAA";
        B <= x"5555";
        sel <= "0100";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"FFFF"
            report "Test 5 FAILED: XOR"
            severity error;


        ------------------------------------------------
        -- Test 6: NOT A
        ------------------------------------------------
        A <= x"AAAA";
        B <= x"0000";
        sel <= "0101";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"5555"
            report "Test 6 FAILED: NOT"
            severity error;


        ------------------------------------------------
        -- Test 7: Logical left shift
        ------------------------------------------------
        A <= x"0003";
        sel <= "0110";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0006"
            report "Test 7 FAILED: LEFT SHIFT"
            severity error;


        ------------------------------------------------
        -- Test 8: Logical right shift
        ------------------------------------------------
        A <= x"0008";
        sel <= "0111";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0004"
            report "Test 8 FAILED: RIGHT SHIFT"
            severity error;


        ------------------------------------------------
        -- Test 9: Equal comparison
        ------------------------------------------------
        A <= x"1234";
        B <= x"1234";
        sel <= "1000";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0001"
            report "Test 9 FAILED: EQUAL"
            severity error;


        ------------------------------------------------
        -- Test 10: Greater comparison
        ------------------------------------------------
        A <= x"5678";
        B <= x"1234";
        sel <= "1001";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0001"
            report "Test 10 FAILED: GREATER"
            severity error;


        ------------------------------------------------
        -- Test 11: Less comparison
        ------------------------------------------------
        A <= x"1234";
        B <= x"5678";
        sel <= "1010";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0001"
            report "Test 11 FAILED: LESS"
            severity error;


        ------------------------------------------------
        -- Test 12: Increment
        ------------------------------------------------
        A <= x"0005";
        sel <= "1011";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0006"
            report "Test 12 FAILED: INCREMENT"
            severity error;


        ------------------------------------------------
        -- Test 13: Decrement
        ------------------------------------------------
        A <= x"0005";
        sel <= "1100";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0004"
            report "Test 13 FAILED: DECREMENT"
            severity error;


        ------------------------------------------------
        -- Test 14: Zero flag
        ------------------------------------------------
        A <= x"0005";
        B <= x"0005";
        sel <= "0001";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0000" and zero = '1'
            report "Test 14 FAILED: ZERO FLAG"
            severity error;


        ------------------------------------------------
        -- Test 15: Carry flag
        ------------------------------------------------
        A <= x"FFFF";
        B <= x"0001";
        sel <= "0000";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0000" and
               carry = '1' and zero = '1'
            report "Test 15 FAILED: CARRY FLAG"
            severity error;


        ------------------------------------------------
        -- Test 16: Signed overflow
        ------------------------------------------------
        A <= x"7FFF";
        B <= x"0001";
        sel <= "0000";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"8000" and overflow = '1'
            report "Test 16 FAILED: OVERFLOW FLAG"
            severity error;


        ------------------------------------------------
        -- Test 17: Synchronous reset
        ------------------------------------------------
        rst <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0000" and
               zero = '0' and carry = '0' and overflow = '0'
            report "Test 17 FAILED: RESET"
            severity error;

        rst <= '0';


        ------------------------------------------------
        -- Test 18: Invalid opcode
        ------------------------------------------------
        A <= x"1234";
        B <= x"5678";
        sel <= "1111";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"0000" and
               zero = '1' and carry = '0' and overflow = '0'
            report "Test 18 FAILED: INVALID OPCODE"
            severity error;

        ------------------------------------------------
        -- Test 19: SUB borrow (0000 - 0001)
        ------------------------------------------------
        A <= x"0000";
        B <= x"0001";
        sel <= "0001";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"FFFF" and
               zero = '0' and
               carry = '0' and
               overflow = '0'
            report "Test 19 FAILED: SUB BORROW"
            severity error;


        ------------------------------------------------
        -- Test 20: Increment signed overflow
        -- 7FFF + 1 = 8000
        ------------------------------------------------
        A <= x"7FFF";
        sel <= "1011";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"8000" and
               zero = '0' and
               carry = '0' and
               overflow = '1'
            report "Test 20 FAILED: INCREMENT OVERFLOW"
            severity error;


        ------------------------------------------------
        -- Test 21: Decrement signed overflow
        -- 8000 - 1 = 7FFF
        ------------------------------------------------
        A <= x"8000";
        sel <= "1100";
        wait until rising_edge(clk);
        wait for 1 ns;

        assert result = x"7FFF" and
               zero = '0' and
               carry = '1' and
               overflow = '1'
            report "Test 21 FAILED: DECREMENT OVERFLOW"
            severity error;
        
            report "ALL ALU TOP-LEVEL TESTS PASSED!"
            severity note;

        wait;

    end process;

end architecture test;
