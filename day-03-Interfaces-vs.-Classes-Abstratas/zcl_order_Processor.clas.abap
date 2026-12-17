
class zcl_order_processor definition abstract.
    public section.
        interfaces zif_order_processor.
    protected section.
        data: mv_order_id type string,
              mv_amount   type p decimals 2,
              mv_status   type string.

        methods:
            constructor "method constructor especial para gerenciado pelo runtime, para criar e inicializar objeto.
                importing
                    iv_order_id type string
                    iv_amount   type p decimals 2,

            get_status
                returning value(rv_status) type string,

            validate_order
                returning value(rv_is_valid) type abap_bool.
endclass.

"Função: guardar o estado base e os comportamentos comuns que não precisam ser repetidos nas classes filhas.
"Ela também declara: INTERFACES zif_order_processor (ou marca execute_order como ABSTRACT para obrigar a classe filha a implementar).
"O que entra aqui:
"Atributos (PROTECTED ou PRIVATE): mv_order_id, mv_amount, mv_status.
"Métodos concretos já prontos:
"constructor (para inicializar mv_order_id, mv_amount e o status inicial).
"get_status (para consultar mv_status).
"validate_order (para checar se o pedido não está vazio/inválido).

Class zcl_order_processor implementation.
    method constructor.
        mv_order_id = iv_order_id.
        mv_amount   = iv_amount.
        mv_status   = 'NEW'.
    endmethod.

    method get_status.
        rv_status = mv_status.
    endmethod.

    method validate_order.
        if mv_order_id is not initial and mv_amount > 0. " se o pedido tem id e valor maior que zero, é válido.
            rv_is_valid = abap_true.
        else.
            rv_is_valid = abap_false.
        endif.
    endmethod.

    endclass.