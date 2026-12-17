
class ZCL_ORDER_CONCRETA definition public inheriting from zcl_order_processor.
  public section.
    methods:
      constructor,
      zif_order_processor~execute_order redefinition.
  private section.
    "atributos privados da classe concreta
    data: mv_entrada type string,
          mv_status type string.
endclass.          

"Função: herdar da classe abstrata (INHERITING FROM zcl_order_processor) e implementar de fato a lógica específica do execute_order.
"O que entra aqui:

A implementação real do zif_order_processor~execute_order (ou REDEFINITION, dependendo de como você declarou na abstrata).

(Você não precisa criar uma segunda classe zcl_implem_interface — ela e a ZCL_ORDER_CONCRETA são a mesma classe.)

class zcl_order_concreta implementation.
    method constructor.
        super->constructor( iv_order_id = iv_order_id
                            iv_amount   = iv_amount ).
    endmethod.