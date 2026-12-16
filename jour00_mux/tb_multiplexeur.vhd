library ieee;
use ieee.std_logic_1164.all;

entity tb_multiplexeur is
end entity;

architecture test of tb_multiplexeur is
  signal d0, d1, d2, d3 : std_logic_vector(7 downto 0);
  signal sel            : std_logic_vector(1 downto 0);
  signal y              : std_logic_vector(7 downto 0);
begin

  uut : entity work.multiplexeur
    port map (
      d0  => d0,
      d1  => d1,
      d2  => d2,
      d3  => d3,
      sel => sel,
      y   => y
    );

  process
  begin
    d0 <= x"AA";
    d1 <= x"BB";
    d2 <= x"CC";
    d3 <= x"DD";

    sel <= "00";
    wait for 10 ns;
    assert y = x"AA" report "Erreur : sel=00, y devrait valoir AA" severity error;

    sel <= "01";
    wait for 10 ns;
    assert y = x"BB" report "Erreur : sel=01, y devrait valoir BB" severity error;

    sel <= "10";
    wait for 10 ns;
    assert y = x"CC" report "Erreur : sel=10, y devrait valoir CC" severity error;

    sel <= "11";
    wait for 10 ns;
    assert y = x"DD" report "Erreur : sel=11, y devrait valoir DD" severity error;

    report "Fin du test" severity note;
    wait;
  end process;

end architecture;