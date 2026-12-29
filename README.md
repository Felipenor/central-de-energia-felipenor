# ⚡ Central de Energia Felipenor

Uma pequena interface para o Windows, pensada para evitar desligamentos ou reinicializações acidentais. Interface em português, compacta e escura, sem dependências externas.

## Funcionalidades

- Desligar, reiniciar, suspender e bloquear o computador.
- Cada ação exige uma confirmação adicional; a resposta padrão é **Não**.
- Cancelar, fechar a janela ou pressionar Esc não executa nenhuma ação de energia.
- Menu flutuante (⋯) para conhecer o criador, renomear o próprio atalho da área de trabalho e abrir o GitHub no navegador padrão.
- Modo de teste que não executa ações de energia, não abre os links e não renomeia arquivos.

## Como usar

1. Em **Code → Download ZIP**, baixe o projeto e extraia os arquivos em uma pasta permanente, no seu próprio computador.
2. Abra o Windows PowerShell na pasta extraída.
3. Para criar um atalho na área de trabalho, execute:

   ```powershell
   .\Criar-Atalho.ps1
   ```

4. Abra **Central de Energia Felipenor** na área de trabalho. A opção ⋯ fica no canto superior direito.

O atalho utiliza o Windows PowerShell com janela oculta e não substitui o sistema de energia nativo do Windows. Não mova a pasta depois de criar o atalho.

Se preferir executar sem criar um atalho:

```powershell
.\Menu-Energia-Felipenor.ps1
```

Se a política de execução do Windows bloquear o script, revise o código antes de confiar nele. Não desative as proteções do sistema. Em computadores corporativos, consulte o administrador.

## Teste seguro

```powershell
.\Menu-Energia-Felipenor.ps1 -Verificar
.\Menu-Energia-Felipenor.ps1 -Teste
```

O primeiro comando valida a criação dos controles sem abrir a janela; o segundo abre a interface em modo de teste, sem executar operações reais de energia.

**Requisitos:** Windows com Windows PowerShell 5.1 e .NET Framework (Windows Forms). Sem necessidade de administrador para criar o atalho.

## Criador

Felipenor • [Conheça o criador](https://linkbio.co/felipenor) • [GitHub](https://github.com/Felipenor)
