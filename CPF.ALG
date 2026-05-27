Algoritmo "semnome"

Var
   c, p, i, resp, N, ND1, ND2, PDC, SDC : inteiro
   S1, S2 : real

Inicio

   escreva("Voce deseja fazer a verificação de CPF, digite 1 = Nao ou 2=  Sim:")
   leia(Resp)

   enquanto (resp = 2) faca
      c <- 1
      S1 <- 0
      S2 <- 0

      para i de 11 ate 1 passo -1 faca
         escreva("Digite o", c, "° numero:")
         leia(N)
         c <- c + 1

         se (i = 2) entao
            ND1 <- N
         fimse

         se (i = 1) entao
            ND2 <- N
         fimse

         se (i >= 3) entao
            S1 <- S1 + (N * (i - 1))
            S2 <- S2 + (N * i)
         fimse

      fimpara

      se (S1 % 11 < 2) entao
         PDC <- 0
      senao
         PDC <- 11 - (S1 % 11)
      fimse

      S2 <- S2 + (PDC * 2)

      se (S2 % 11 < 2) entao
         SDC <- 0
      senao
         SDC <- 11 - (S2 % 11)
      fimse

      se ((PDC = ND1) e (SDC = ND2)) entao
         escreval("CPF valido")
      senao
         escreval("CPF invalido")
      fimse

      escreva("Voce deseja realizar de novo(1 ou 2):")
      leia(Resp)

   fimenquanto

Fimalgoritmo