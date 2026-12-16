class ZCL_PO_EMERGENCY definition public inheriting from ZCL_PO_PROCESSOR create public.
    public section.
        methods:
            process_order redefinition.


  
            endclass.

class ZCL_PO_EMERGENCY implementation.

    method process_order.
        if  validate_po( ) = abap_false.
            mv_status = 'rejected'.
            return.
        endif.

        mv_status = 'approved'.
        mv_priority = 'High'. "emergency tem prioridade maior
    endmethod. 
    
    

endclass.              