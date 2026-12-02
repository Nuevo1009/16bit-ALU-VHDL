
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_arithmetic_unit is
end entity tb_arithmetic_unit;

architecture test of tb_arithmetic_unit is

    signal A              : STD_LOGIC_VECTOR(15 downto 0);
    signal B              : STD_LOGIC_VECTOR(15 downto 0);
    signal sel            : STD_LOGIC_VECTOR(3 downto 0);

    signal arith_result   : STD_LOGIC_VECTOR(15 downto 0);
    signal arith_carry    : STD_LOGIC;
    signal arith_overflow : STD_LOGIC;

begin

    -- Instantiate Arithmetic Unit
    uut: entity work.arithmetic_unit
        port map (
            A              => A,
            B              => B,
            sel            => sel,
            arith_result   => arith_result,
            arith_carry    => arith_carry,
            arith_overflow => arith_overflow
        );


    -- Test process
    stim_proc: process
    begin

        -- Test 1: ADD 10 + 5 = 15
        A <= x"000A";
        B <= x"0005";
        sel <= "0000";
        wait for 10 ns;

        assert arith_result = x"000F"
            report "ADD test failed"
            severity error;

        assert arith_carry = '0' and arith_overflow = '0'
            report "ADD flags test failed"
            severity error;


        -- Test 2: ADD with carry
        A <= x"FFFF";
        B <= x"0001";
        sel <= "0000";
        wait for 10 ns;

        assert arith_result = x"0000"
            report "ADD carry result failed"
            severity error;

        assert arith_carry = '1'
            report "ADD carry flag failed"
            severity error;


        -- Test 3: ADD with signed overflow
        A <= x"7FFF";
        B <= x"0001";
        sel <= "0000";
        wait for 10 ns;

        assert arith_result = x"8000"
            report "ADD overflow result failed"
            severity error;

        assert arith_overflow = '1'
            report "ADD overflow flag failed"
            severity error;


        -- Test 4: SUB 10 - 5 = 5
        A <= x"000A";
        B <= x"0005";
        sel <= "0001";
        wait for 10 ns;

        assert arith_result = x"0005"
            report "SUB test failed"
            severity error;

        assert arith_carry = '1'
            report "SUB no-borrow flag failed"
            severity error;


        -- Test 5: SUB with borrow
        A <= x"0000";
        B <= x"0001";
        sel <= "0001";
        wait for 10 ns;

        assert arith_result = x"FFFF"
            report "SUB borrow result failed"
            severity error;

        assert arith_carry = '0'
            report "SUB borrow flag failed"
            severity error;


        -- Test 6: SUB with signed overflow
        A <= x"8000";
        B <= x"0001";
        sel <= "0001";
        wait for 10 ns;

        assert arith_result = x"7FFF"
            report "SUB overflow result failed"
            severity error;

        assert arith_overflow = '1'
            report "SUB overflow flag failed"
            severity error;


        -- Test 7: INCREMENT
        A <= x"000A";
        B <= x"0000";
        sel <= "1011";
        wait for 10 ns;

        assert arith_result = x"000B"
            report "INCREMENT test failed"
            severity error;


        -- Test 8: INCREMENT with carry
        A <= x"FFFF";
        B <= x"0000";
        sel <= "1011";
        wait for 10 ns;

        assert arith_result = x"0000"
            report "INCREMENT carry result failed"
            severity error;

        assert arith_carry = '1'
            report "INCREMENT carry flag failed"
            severity error;


        -- Test 9: INCREMENT with signed overflow
        A <= x"7FFF";
        B <= x"0000";
        sel <= "1011";
        wait for 10 ns;

        assert arith_result = x"8000"
            report "INCREMENT overflow result failed"
            severity error;

        assert arith_overflow = '1'
            report "INCREMENT overflow flag failed"
            severity error;


        -- Test 10: DECREMENT
        A <= x"000A";
        B <= x"0000";
        sel <= "1100";
        wait for 10 ns;

        assert arith_result = x"0009"
            report "DECREMENT test failed"
            severity error;

        assert arith_carry = '1'
            report "DECREMENT no-borrow flag failed"
            severity error;


        -- Test 11: DECREMENT with borrow
        A <= x"0000";
        B <= x"0000";
        sel <= "1100";
        wait for 10 ns;

        assert arith_result = x"FFFF"
            report "DECREMENT borrow result failed"
            severity error;

        assert arith_carry = '0'
            report "DECREMENT borrow flag failed"
            severity error;


        -- Test 12: DECREMENT with signed overflow
        A <= x"8000";
        B <= x"0000";
        sel <= "1100";
        wait for 10 ns;

        assert arith_result = x"7FFF"
            report "DECREMENT overflow result failed"
            severity error;

        assert arith_overflow = '1'
            report "DECREMENT overflow flag failed"
            severity error;


        report "ALL ARITHMETIC UNIT TESTS PASSED!"
            severity note;

        wait;

    end process;

end architecture test;
