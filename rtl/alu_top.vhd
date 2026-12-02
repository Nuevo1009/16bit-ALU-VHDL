
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu_top is
    Port (
        A        : in  STD_LOGIC_VECTOR(15 downto 0);
        B        : in  STD_LOGIC_VECTOR(15 downto 0);
        sel      : in  STD_LOGIC_VECTOR(3 downto 0);

        clk      : in  STD_LOGIC;
        rst      : in  STD_LOGIC;

        result   : out STD_LOGIC_VECTOR(15 downto 0);
        zero     : out STD_LOGIC;
        carry    : out STD_LOGIC;
        overflow : out STD_LOGIC
    );
end entity alu_top;


architecture Structural of alu_top is

    -- Individual functional unit outputs
    signal arith_result   : STD_LOGIC_VECTOR(15 downto 0);
    signal arith_carry    : STD_LOGIC;
    signal arith_overflow : STD_LOGIC;

    signal logic_result   : STD_LOGIC_VECTOR(15 downto 0);
    signal shift_result   : STD_LOGIC_VECTOR(15 downto 0);
    signal comp_result    : STD_LOGIC_VECTOR(15 downto 0);

    -- Selected result and flags before registration
    signal selected_result   : STD_LOGIC_VECTOR(15 downto 0);
    signal selected_carry    : STD_LOGIC;
    signal selected_overflow : STD_LOGIC;
    signal selected_zero     : STD_LOGIC;

    -- Registered outputs
    signal result_reg   : STD_LOGIC_VECTOR(15 downto 0);
    signal zero_reg     : STD_LOGIC;
    signal carry_reg    : STD_LOGIC;
    signal overflow_reg : STD_LOGIC;

begin

    ------------------------------------------------
    -- 1. Arithmetic Unit
    ------------------------------------------------
    ARITH_UNIT: entity work.arithmetic_unit
        port map (
            A              => A,
            B              => B,
            sel            => sel,
            arith_result   => arith_result,
            arith_carry    => arith_carry,
            arith_overflow => arith_overflow
        );


    ------------------------------------------------
    -- 2. Logic Unit
    ------------------------------------------------
    LOGIC_UNIT: entity work.logic_unit
        port map (
            A            => A,
            B            => B,
            sel          => sel,
            logic_result => logic_result
        );


    ------------------------------------------------
    -- 3. Shifter Unit
    ------------------------------------------------
    SHIFTER_UNIT: entity work.shifter_unit
        port map (
            A            => A,
            sel          => sel,
            shift_result => shift_result
        );


    ------------------------------------------------
    -- 4. Comparator Unit
    ------------------------------------------------
    COMPARATOR_UNIT: entity work.comparator_unit
        port map (
            A           => A,
            B           => B,
            sel         => sel,
            comp_result => comp_result
        );


    ------------------------------------------------
    -- 5. Result Multiplexer / Operation Decoder
    ------------------------------------------------
    process(all)
    begin

        -- Default values
        selected_result   <= (others => '0');
        selected_carry    <= '0';
        selected_overflow <= '0';

        case sel is

            -- Arithmetic operations
            when "0000" | "0001" |
                 "1011" | "1100" =>

                selected_result   <= arith_result;
                selected_carry    <= arith_carry;
                selected_overflow <= arith_overflow;

            -- Logic operations
            when "0010" | "0011" |
                 "0100" | "0101" =>

                selected_result <= logic_result;

            -- Shift operations
            when "0110" | "0111" =>

                selected_result <= shift_result;

            -- Comparison operations
            when "1000" | "1001" | "1010" =>

                selected_result <= comp_result;

            -- Invalid operation
            when others =>

                selected_result   <= (others => '0');
                selected_carry    <= '0';
                selected_overflow <= '0';

        end case;

    end process;


    ------------------------------------------------
    -- 6. Zero Flag Generation
    ------------------------------------------------
    selected_zero <= '1' when selected_result = x"0000"
                     else '0';


    ------------------------------------------------
    -- 7. Synchronous Output Registers
    ------------------------------------------------
    process(clk)
    begin

        if rising_edge(clk) then

            if rst = '1' then

                result_reg   <= (others => '0');
                zero_reg     <= '0';
                carry_reg    <= '0';
                overflow_reg <= '0';

            else

                result_reg   <= selected_result;
                zero_reg     <= selected_zero;
                carry_reg    <= selected_carry;
                overflow_reg <= selected_overflow;

            end if;

        end if;

    end process;


    ------------------------------------------------
    -- 8. Connect Registered Outputs
    ------------------------------------------------
    result   <= result_reg;
    zero     <= zero_reg;
    carry    <= carry_reg;
    overflow <= overflow_reg;

end architecture Structural;
