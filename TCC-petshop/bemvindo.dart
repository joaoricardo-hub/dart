import 'dart:io';

var listaItens = [];
int qtdVendas = 0;
double totalArrecadado = 0.0;

void main() {
  bool executando = true;
  
  while (executando == true) {
    telaBoasVindas();
    String? cliente = lerNome();
    
    if (cliente == "cuidapetrestrito") {
      areaRestrita();
      continue;
    }
    
    atenderCliente(cliente);
    
    executando = perguntarEncerrarDia();
  }
  
  mostrarResumoFinal();
}

void telaBoasVindas() {
  print("");
  print("Bem vindo ao autoatendimento do Cuidapet");
  print("");
}

String? lerNome() {
  stdout.write("Digite seu nome: ");
  return stdin.readLineSync();
}

void atenderCliente(String? cliente) {
  bool atendendo = true;
  
  while (atendendo == true) {
    mostrarMenu();
    String? escolha = lerOpcao();
    
    if (escolha == "1") {
      mostrarProdutos();
    } else if (escolha == "2") {
      mostrarServicos();
    } else if (escolha == "3") {
      listarCarrinho();
    } else if (escolha == "4") {
      finalizarCompra();
    } else if (escolha == "0") {
      print("");
      print("Volte sempre, $cliente!");
      atendendo = false;
    } else {
      print("Opcao invalida! Tente novamente.");
    }
  }
}

void mostrarMenu() {
  print("");
  print("MENU PRINCIPAL");
  print("1 - Ver promocoes");
  print("2 - Solicitar servico");
  print("3 - Listar carrinho de compra");
  print("4 - Finalizar carrinho de compra");
  print("0 - Sair");
}

String? lerOpcao() {
  stdout.write("Digite sua opcao desejada: ");
  return stdin.readLineSync();
}

void mostrarProdutos() {
  bool voltar = false;
  
  while (voltar == false) {
    print("");
    print("PROMOCOES");
    print("101 - Racao Royal Canin Indoor 7,5kg - R\$ 290,00");
    print("102 - Racao Royal Canin Sterilised - R\$ 492,00");
    print("103 - Bifinho Keldog - R\$ 23,92");
    print("104 - Fraldas Descarta veis Super Secao - R\$ 38,61");
    print("8 - Adicionar ao carrinho");
    print("0 - Voltar");
    stdout.write("Digite sua opcao: ");
    String? op = stdin.readLineSync();
    
    if (op == "0") {
      voltar = true;
    } else if (op == "8") {
      adicionarProdutoAoCarrinho();
    } else {
      print("Opcao invalida!");
    }
  }
}

void adicionarProdutoAoCarrinho() {
  stdout.write("Digite o codigo do produto: ");
  String? cod = stdin.readLineSync();
  
  if (listaItens.length >= 3) {
    print("");
    print("Seu carrinho de compras ja esta cheio. Acesso restrito!");
    return;
  }
  
  if (cod == "101") {
    listaItens.add(["Racao Royal Canin Indoor 7,5kg", 290.00]);
    print("Item adicionado! Itens no carrinho: ${listaItens.length}/3");
  } else if (cod == "102") {
    listaItens.add(["Racao Royal Canin Sterilised", 492.00]);
    print("Item adicionado! Itens no carrinho: ${listaItens.length}/3");
  } else if (cod == "103") {
    listaItens.add(["Bifinho Keldog", 23.92]);
    print("Item adicionado! Itens no carrinho: ${listaItens.length}/3");
  } else if (cod == "104") {
    listaItens.add(["Fraldas Descartaveis Super Secao", 38.61]);
    print("Item adicionado! Itens no carrinho: ${listaItens.length}/3");
  } else {
    print("Codigo invalido!");
  }
}

void mostrarServicos() {
  bool voltar = false;
  
  while (voltar == false) {
    print("");
    print("SERVICOS");
    print("201 - Banho e tosa - R\$ 55,99");
    print("202 - Tosa higienica - R\$ 12,99");
    print("203 - Hidratacao dos pelos - R\$ 20,99");
    print("8 - Adicionar ao carrinho");
    print("0 - Voltar");
    stdout.write("Digite sua opcao: ");
    String? op = stdin.readLineSync();
    
    if (op == "0") {
      voltar = true;
    } else if (op == "8") {
      adicionarServicoAoCarrinho();
    } else {
      print("Opcao invalida!");
    }
  }
}

void adicionarServicoAoCarrinho() {
  stdout.write("Digite o codigo do servico: ");
  String? cod = stdin.readLineSync();
  
  if (listaItens.length >= 3) {
    print("");
    print("Seu carrinho de compras ja esta cheio. Acesso restrito!");
    return;
  }
  
  if (cod == "201") {
    listaItens.add(["Banho e tosa", 55.99]);
    print("Item adicionado! Itens no carrinho: ${listaItens.length}/3");
  } else if (cod == "202") {
    listaItens.add(["Tosa higienica", 12.99]);
    print("Item adicionado! Itens no carrinho: ${listaItens.length}/3");
  } else if (cod == "203") {
    listaItens.add(["Hidratacao dos pelos", 20.99]);
    print("Item adicionado! Itens no carrinho: ${listaItens.length}/3");
  } else {
    print("Codigo invalido!");
  }
}

void listarCarrinho() {
  print("");
  if (listaItens.length == 0) {
    print("Carrinho vazio!");
    return;
  }
  
  print("CARRINHO DE COMPRAS");
  double soma = 0.0;
  for (int i = 0; i < listaItens.length; i++) {
    print("${i+1} - ${listaItens[i][0]} - R\$ ${listaItens[i][1].toStringAsFixed(2)}");
    soma = soma + listaItens[i][1];
  }
  print("Total: R\$ ${soma.toStringAsFixed(2)}");
}

void finalizarCompra() {
  print("");
  if (listaItens.length == 0) {
    print("Seu carrinho esta vazio! Adicione itens antes de finalizar.");
    return;
  }
  
  double total = calcularTotalCarrinho();
  print("Total do carrinho: R\$ ${total.toStringAsFixed(2)}");
  
  String? pagto = perguntarFormaPagamento();
  double valorPagar = aplicarDesconto(total, pagto);
  
  print("Valor final a pagar: R\$ ${valorPagar.toStringAsFixed(2)}");
  
  qtdVendas = qtdVendas + 1;
  totalArrecadado = totalArrecadado + valorPagar;
  
  print("");
  print("Compra finalizada com sucesso! Obrigado pela preferencia.");
  listaItens = [];
}

double calcularTotalCarrinho() {
  double total = 0.0;
  for (int i = 0; i < listaItens.length; i++) {
    total = total + listaItens[i][1];
  }
  return total;
}

String? perguntarFormaPagamento() {
  stdout.write("Forma de pagamento (dinheiro/cartao): ");
  return stdin.readLineSync()?.toLowerCase();
}

double aplicarDesconto(double total, String? pagto) {
  if (pagto == "dinheiro") {
    print("Desconto de 10% aplicado!");
    return total * 0.9;
  }
  return total;
}

void areaRestrita() {
  print("");
  print("=== AREA RESTRITA - FUNCIONARIOS ===");
  stdout.write("Nome do cliente: ");
  String? nomeCli = stdin.readLineSync();
  
  stdout.write("Valor gasto na loja: R\$ ");
  String? valorStr = stdin.readLineSync();
  double? valorCompra = double.tryParse(valorStr ?? "");
  
  if (valorCompra == null) {
    print("Valor invalido!");
    return;
  }
  
  stdout.write("Forma de pagamento (D - dinheiro / C - cartao): ");
  String? formaPag = stdin.readLineSync()?.toUpperCase();
  
  double valorFinal = valorCompra;
  if (formaPag == "D") {
    valorFinal = valorCompra * 0.9;
    print("Desconto de 10% aplicado!");
  }
  
  print("");
  print("Cliente: $nomeCli");
  print("Valor original: R\$ ${valorCompra.toStringAsFixed(2)}");
  print("Valor final a pagar: R\$ ${valorFinal.toStringAsFixed(2)}");
  print("");
}

bool perguntarEncerrarDia() {
  print("");
  stdout.write("Deseja encerrar o atendimento do dia? (s/n): ");
  String? resp = stdin.readLineSync()?.toLowerCase();
  if (resp == "s") {
    return false;
  } else {
    print("");
    print("--- Proximo cliente ---");
    print("");
    return true;
  }
}

void mostrarResumoFinal() {
  print("FIM DO EXPEDIENTE");
  print("Quantidade de vendas do dia: $qtdVendas");
  print("Valor total das vendas: R\$ ${totalArrecadado.toStringAsFixed(2)}");
}