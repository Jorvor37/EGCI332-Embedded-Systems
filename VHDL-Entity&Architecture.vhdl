-- Half Adder Entity and Architecture.
Entity Half_Adder IS
  PORT(a, b: in std_logic,
       s, c: out std_logic);
End Entity;

Architecture behavior OF Half_Adder IS
  begin
    s <= a XOR b;
    c <= a AND b;
  end;
End Architecture;

-- Full Adder Entity and Architecture.
Entity Full_Adder IS
  PORT(a, b, c_in: in std_logic,
       s, c_out: out std_logic);
End Entity;

Architecture behavior OF Full_Adder IS
  component Half_Adder IS
    PORT(a, b: in std_logic,
         s, c: out std_logic);
  End component;
  signal c1, c2, s1, s2 : std_logic;
  begin
    ha1:Half_Adder(a, b, s1, c1);
    ha2:Half_Adder(c_in, s1, s2, c2);
    c_out <= c1 OR c2;
    s <= s2;
  end;
End Architecture;

-- Full Subtractor Entity and Architecture.
Entity Full_Subtractor IS
  PORT(a, b, c_in: in std_logic,
       s, c_out: out std_logic);
End Entity;
  
Architecture behavior OF Full_Subtractor IS
  component Half_Adder IS
    PORT(a, b:in std_logic,
         s, c:out std_logic);
  End component;
  signal b1, s1, s2, c1, c2, c3: std_logic;
  begin
    b1 <= NOT b;
    c3 <= c_in OR NOT C_in;
    ha1: HalfAdder(a, b, s1, c1);
    ha2: HalfAdder(c3, s1, s2, c2);
    c_out <= c1 OR c2;
    s <= s2;
  end;
End Architecture;
    
