*&---------------------------------------------------------------------*
*& Report Z_CALLING_GLOBAL_CLASS
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_calling_global_class.

*Write: 'THe static attribute value is :' , Z_ABAP_GLOBAL_CLASS=>gv_number LEFT-JUSTIFIED.

CLASS first_class DEFINITION.
*DEFINING ATTRITUBES AND METHODS
  PUBLIC SECTION.
    "STATIC ATTRIBUTE:
    CLASS-DATA: gv_var1 TYPE i VALUE 20. "Using class name and object
    "Instance Attribute
    DATA: gv_var2 TYPE i VALUE 10. "Only by object
    "Constant Attribute
    CONSTANTS: gv_num3 TYPE i VALUE 30. "BOth class and object
ENDCLASS.

CLASS first_class IMPLEMENTATION.
ENDCLASS.

START-OF-SELECTION.

  WRITE: 'The Static Attribute using class is', first_class=>gv_var1. "Static using Class name
***  WRITE: 'The Instance Attribute using class is', first_class=>gv_var2. "Throws error
  WRITE:/ 'The Constant Attribute using class is', first_class=>gv_num3.

  "Object creation
  DATA(lo_obj) = NEW first_class( ). "Static using object of the class.
  WRITE:/ 'Local Object: '.
  WRITE:/ lo_obj->gv_var1."Static
  WRITE:/ lo_obj->gv_var2."Instance
  WRITE:/ lo_obj->gv_var2."Instance


END-OF-SELECTION.