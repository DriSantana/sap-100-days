    class zcl_po_standard definition public inheriting from  zcl_po_processor create public.
        public section.
            methods:
                process_order redefinition.
                 

    endclass.

    "onde vive a regra 'valor positivo'

    class zcl_po_standard implementation.

        method process_order.
          if  validate_po( ) = abap_false.
                mv_status = 'rejected'.
                return.
            endif.

                mv_status = 'approved'.
                mv_priority = 'Medium'.
           

            endmethod.
  
        endclass.

