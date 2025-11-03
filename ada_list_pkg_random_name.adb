-- Package body for Generic List
package body Generic_List is
    
    procedure Add_Item(L : in out List; Item : in Item_Type) is
    begin
        if L.Count < Max_Size then
            L.Count := L.Count + 1;
            L.Items(L.Count) := Item;
        else
            raise Constraint_Error with "List is full";
        end if;
    end Add_Item;
    
    function Length(L : in List) return Natural is
    begin
        return L.Count;
    end Length;
    
    procedure Initialize(L : in out List) is
    begin
        L.Count := 0;
    end Initialize;
    
    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Count = 0;
    end Is_Empty;
    
    procedure Remove_Item(L : in out List; Position : in Natural) is
    begin
        if Position < 1 or else Position > L.Count then
            raise Constraint_Error with "Invalid position";
        elsif Position = L.Count then
            L.Count := L.Count - 1;
        else
            for I in Position..L.Count-1 loop
                L.Items(I) := L.Items(I+1);
            end loop;
            L.Count := L.Count - 1;
        end if;
    end Remove_Item;
    
    function Get_Item(L : in List; Position : in Natural) return Item_Type is
    begin
        if Position < 1 or else Position > L.Count then
            raise Constraint_Error with "Invalid position";
        end if;
        return L.Items(Position);
    end Get_Item;

end Generic_List;