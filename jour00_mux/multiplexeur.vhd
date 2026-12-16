library ieee;
use ieee.std_logic_1164.all;

entity multiplexeur is
  port (
    d0  : in  std_logic_vector(7 downto 0);
    d1  : in  std_logic_vector(7 downto 0);
    d2  : in  std_logic_vector(7 downto 0);
    d3  : in  std_logic_vector(7 downto 0);
    sel : in  std_logic_vector(1 downto 0);
    y   : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of multiplexeur is
begin
  process (d0, d1, d2, d3, sel)
  begin
    if sel = "00" then
      y <= d0;
    elsif sel = "01" then
      y <= d1;
    elsif sel = "10" then
      y <= d2;
    elsif sel = "11" then
      y <= d3;
    else
      y <= (others => 'X');   -- valeur parasite sur sel : pas de latch
    end if;
  end process;
end architecture;