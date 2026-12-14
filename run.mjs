function calcularDesconto(valorLiquido) {
  if (valorLiquido > 500) {
    return Number((valorLiquido * 0.10).toFixed(2));
  }
  return 0;
}

function aplicarValorFinal(valorLiquido, desconto) {
  return Number((valorLiquido - desconto).toFixed(2));
}

for (const valorLiquido of [1000.00, 300.00]) {
  const desconto = calcularDesconto(valorLiquido);
  const valorFinal = aplicarValorFinal(valorLiquido, desconto);
  console.log(
    `Valor liquido: ${valorLiquido.toFixed(2)} | Desconto: ${desconto.toFixed(2)} | Valor final: ${valorFinal.toFixed(2)}`
  );
}