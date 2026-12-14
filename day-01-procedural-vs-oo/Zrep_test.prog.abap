REPORT zrep_teste_order_processor.

START-OF-SELECTION.
  " 1. Instancia o objeto da classe
  DATA(lo_order) = NEW zcl_order_processor( ).

  " 2. Define o valor de entrada para o teste
  DATA(lv_net_amount) = CONV p DECIMALS 2( '1000.00' ).

  " 3. Chama o primeiro método passando o valor e recebendo o retorno
  DATA(lv_discount) = lo_order->calculate_discount(
    mv_net_amount = lv_net_amount
  ).

  " 4. Chama o segundo método usando o valor líquido e o desconto calculado
  DATA(lv_final) = lo_order->apply_final_amount(
    mv_net_amount = lv_net_amount
    mv_discount   = lv_discount
  ).

  " 5. Exibe o resultado sem usar WRITE dentro da classe
  cl_demo_output=>display(
    |Valor líquido: { lv_net_amount } \| Desconto: { lv_discount } \| Valor final: { lv_final }|
  ).