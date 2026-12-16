class zcl_po_service definition public inheriting from zcl_po_processor create public.
    public section.
        methods:
            process_order redefinition.
endclass.



class zcl_po_service implementation.
    method process_order.
        if validate_po( ) = abap_false.
            mv_status = 'rejected'.
            return.
        endif.

        mv_status = 'approved'.
        mv_priority = 'Low'.
        endmethod.

    endclass.