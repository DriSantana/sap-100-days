class ZCL_PO_PROCESSOR definition public abstract create public. "class abstract
    public section.
    methods:
        constructor
        importing
            iv_po_number type ekko-ebeln
            iv_po_amount type ekpo-netwr,

        get_status returning
            value(rv_status) type string,

        process_order abstract, 
        get_po_number returning
            value(rv_po_number) type ekko-ebeln.
        
    Protected section.
        data: mv_status type string, "atributo protegido= ler de fora:sim, so pelo getter - escreve de fora: nao filhas acessam: sim
              mv_priority type string. "ler de fora: just by getter -   write outside: nao - childacess: sim

        methods: 
        validate_po
        returning
            value(rv_valid) type abap_bool.
        "protegido Mudam durante o processamento, e cada filha tem a sua regra (a Emergency sobe a prioridade, por exemplo). Precisam de acesso direto.

    private section. "atributos privados nao le de fora-  escreve de fora: nao, filhas acessam: nao
        data: mv_po_number type ekko-ebeln,
              mv_po_amount type ekpo-netwr.
  
   
        "	privado São a identidade do PO. Ninguém, nem as filhas, deve alterar depois de criado. Só o constructor da pai define.

    
endclass.

"foco- Proteger os dados e concentrar  as regras compartilhadas
class ZCL_PO_PROCESSOR implementation.

    method constructor.
        " Implementation for processing PO data

        mv_po_number = iv_po_number. " parâmetro (iv_) -> atributo privado (mv_)
        mv_po_amount = iv_po_amount.
        mv_status = 'New'.
                   
    endmethod.

    method get_status.
        " Implementation for getting the status of the PO
        rv_status = mv_status.
    endmethod.

    method get_po_number.
        " Implementation for getting the PO number
        rv_po_number = mv_po_number.
    endmethod.

    method validate_po.
        " Implementation for validating the PO
        rv_valid = abap_true.
        if mv_po_number is initial. "se o numero do PO esta vazio.
            rv_valid = abap_false.
        endif.
        if mv_po_amount <= 0.
            rv_valid = abap_false.
        endif.
    endmethod.





endclass.

