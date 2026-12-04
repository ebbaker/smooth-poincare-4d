# helper: bounded size test for an fp group given free group, relators
BoundedSize := function(FG, rels, maxc)
  local tab;
  tab := CosetTableFromGensAndRels(GeneratorsOfGroup(FG), rels, [] : max := maxc, silent);
  if tab = fail then return fail; fi;
  return Length(tab[1]);
end;;
Describe := function(FG, rels, maxc)
  local n, G;
  n := BoundedSize(FG, rels, maxc);
  if n = fail then return "infinite-or-large"; fi;
  G := FG / rels;
  if n <= 2000 then return Concatenation("FINITE order ", String(n), " ", StructureDescription(Image(IsomorphismPermGroup(G)))); fi;
  return Concatenation("FINITE order ", String(n));
end;;
