class zcl_order_processor definition public final create public. "definition = definicao da classe, public = visibilidade da classe, final = nao pode ser herdada, create public = pode ser instanciada por qualquer programa


    public section. 
        methods: calculate_discount
        importing "indica dados de entrada para o metodo, ou seja, dados que o metodo recebera para processar, ou seja, o metodo precisa de dados de entrada para funcionar
            !mv_net_amount type p decimals 2 
         returning value(!mv_disco_return) type p decimals 2  "indica que o metodo ira retornar um valor, ou seja, o metodo ira retornar um valor apos processar os dados de entrada
                    

        methods: apply_final_amount
        importing "indica dados de entrada para o methodo, o que ele recebera para processar.
            !mv_net_amount type p decimals 2 "O ! na frente do nome do parâmetro é o escape character do ABAP. Ele evita conflito caso o nome do parâmetro coincida com uma palavra reservada do ABAP
            !mv_discount type p decimals 2
   
        returning value(!mv_final_return) type p decimals 2 "indica que o metodo ira retornar um valor, ou seja, o metodo ira retornar um valor apos processar os dados de entrada
                  

    endclass.

    class zcl_order_processor implementation.

        method calculate_discount.
            if mv_net_amount > 500. " se o valor de mv_net_amount for maior que 500
                mv_disco_return = mv_net_amount * '0.10'. " aplicar o desconto de 10%
            endif.
        endmethod.

        method apply_final_amount.
            mv_final_return = mv_net_amount - mv_discount. "aplicar o valor final do pedido, ou seja, o valor liquido menos o desconto
            endmethod.
       
        endclass.


        