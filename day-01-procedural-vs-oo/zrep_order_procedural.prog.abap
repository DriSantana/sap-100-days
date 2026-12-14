REPORT zrep_order_procedural. "cria  um programa procedural para processar pedidos

DATA: gv_order_id   TYPE string VALUE 'ORD-1001', "gv = global variable, string = tipo de dado composto de caracteres, value = valor inicial
      gv_net_amount TYPE p DECIMALS 2 VALUE '1000.00', "p = tipo de dado numerico com ponto decimal, decimals = quantidade de casas decimais
      gv_discount   TYPE p DECIMALS 2,
      gv_final      TYPE p DECIMALS 2.

PERFORM calculate_discount. "manda chamar a sub-rotina(tudo que esta dentro do form) calculate_discount.
PERFORM apply_final_amount. "manda chamar a sub-rotina(tudo que esta dentro do form) apply_final_amount.
WRITE: / gv_order_id, gv_final. " escreve na tela o que existe dentro das variaveis gv_order_id e gv_final.

FORM calculate_discount. "form = sub-rotina, tudo que esta dentro do form é uma sub-rotina como se fosse um metodo de uma classe, mas aqui é procedural, ou seja, não é OO.
  IF gv_net_amount > 500. " se o valor de gv_net_amount for maior que 500   
  gv_discount = gv_net_amount * '0.10'. "gv_discount recebe o valor de gv_net_amount multiplicado por 0.10 que quer dizer 10% de desconto
  ENDIF.
ENDFORM.

FORM apply_final_amount. "form ou chamado de sub-rotina que ira aplicar o valor final ao pedido, ou seja, o valor liquido menos o desconto
  gv_final = gv_net_amount - gv_discount. "gv_final recebe o valor de gv_net_amount menos o desconto que foi calculado na variavel gv_discount
ENDFORM.