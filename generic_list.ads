-- Generic List Package in Ada
generic
    type Item_Type is private;
package Generic_List is
    
    type List is limited private;
    
    -- Procedure to add an item to the list
    procedure Add_Item(L : in out List; Item : in Item_Type);
    
    -- Function to get the length of the list
    function Length(L : in List) return Natural;
    
    -- Procedure to initialize a list
    procedure Initialize(L : in out List);
    
    -- Function to check if the list is empty
    function Is_Empty(L : in List) return Boolean;
    
    -- Procedure to remove an item from the list
    procedure Remove_Item(L : in out List; Position : in Natural);
    
    -- Function to get an item at a specific position
    function Get_Item(L : in List; Position : in Natural) return Item_Type;
    
private
    Max_Size : constant := 100;  -- Maximum size of the list
    type Item_Array is array (1..Max_Size) of Item_Type;
    type List is record
        Items : Item_Array;
        Count : Natural := 0;
    end record;

end Generic_List;