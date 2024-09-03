	component CLOCK_PLL is
		port (
			inclk1x   : in  std_logic := 'X'; -- inclk1x
			inclk0x   : in  std_logic := 'X'; -- inclk0x
			clkselect : in  std_logic := 'X'; -- clkselect
			ena       : in  std_logic := 'X'; -- ena
			outclk    : out std_logic         -- outclk
		);
	end component CLOCK_PLL;

	u0 : component CLOCK_PLL
		port map (
			inclk1x   => CONNECTED_TO_inclk1x,   --  altclkctrl_input.inclk1x
			inclk0x   => CONNECTED_TO_inclk0x,   --                  .inclk0x
			clkselect => CONNECTED_TO_clkselect, --                  .clkselect
			ena       => CONNECTED_TO_ena,       --                  .ena
			outclk    => CONNECTED_TO_outclk     -- altclkctrl_output.outclk
		);

