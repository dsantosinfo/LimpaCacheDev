# Limpador de Cache para Desenvolvedores

Script em batch para Windows que limpa automaticamente os caches de ferramentas de desenvolvimento mais comuns com interface de menu interativo.

## 🚀 Funcionalidades

- **Node.js**: Limpa cache do npm com feedback em tempo real
- **Python**: Remove cache pip e arquivos `__pycache__`, `.pyc`, `.pyo`
- **NuGet (.NET)**: Limpa cache do dotnet/NuGet
- **Visual Studio**: Remove cache de componentes e extensões
- **VS Code**: Limpa workspace storage
- **Arquivos Temporários**: Remove arquivos da pasta %TEMP%
- **Limpeza Completa**: Executa todas as opções acima automaticamente
- **Menu Interativo**: Interface amigável com retorno ao menu após cada operação

## 📋 Pré-requisitos

- Windows 7 ou superior
- Privilégios administrativos (o script solicita automaticamente)

## 🔧 Como Usar

1. Execute o arquivo `limpar_cacheDev.bat`
2. O script verificará privilégios administrativos automaticamente
3. Escolha uma das opções do menu interativo:
   - `[1]` Node.js - Limpeza individual com progresso detalhado
   - `[2]` Python - Remove todos os caches Python
   - `[3]` NuGet (.NET) - Limpa cache .NET/NuGet
   - `[4]` Visual Studio - Remove cache VS
   - `[5]` VS Code - Limpa workspace storage
   - `[6]` Arquivos temporários - Limpa pasta TEMP
   - `[7]` TODOS - Executa limpeza completa automatizada
   - `[0]` Sair - Finaliza o programa
4. Após cada operação, pressione qualquer tecla para retornar ao menu
5. O script permanece aberto até você escolher sair

## 📝 Log de Atividades

O script gera automaticamente um arquivo de log (`limpeza_cache.log`) no mesmo diretório, registrando:
- Data e hora de início e fim das operações
- Sucessos e falhas de cada ferramenta
- Erros encontrados durante a execução
- Histórico completo de todas as sessões

## ⚠️ Observações Importantes

- **Interface Melhorada**: Menu interativo que não fecha após cada operação
- **Feedback Visual**: Progresso detalhado durante as limpezas
- **Detecção Automática**: Verifica se as ferramentas estão instaladas
- **Segurança**: Executa apenas em diretórios de cache conhecidos
- **Reversibilidade**: Caches são recriados automaticamente no próximo uso
- **Compatibilidade**: Funciona com privilégios administrativos

## 🛠️ Detalhes Técnicos

### Node.js
- Verifica instalação via `where npm`
- Executa `npm cache clean --force` com saída visível
- Compatível com instalações de usuário e sistema

### Python
- Remove `%LOCALAPPDATA%\pip\cache`
- Busca e remove recursivamente `__pycache__`, `*.pyc`, `*.pyo`
- Suporta tanto `python` quanto `py` como comando

### NuGet (.NET)
- Executa `dotnet nuget locals all --clear`
- Verifica instalação via `dotnet --version`
- Limpa todos os caches NuGet locais

### Visual Studio
- Limpa `ComponentModelCache` e `Extensions`
- Busca em todas as versões: `%LOCALAPPDATA%\Microsoft\VisualStudio\*`
- Mostra progresso para cada versão encontrada

### VS Code
- Remove `%APPDATA%\Code\User\workspaceStorage`
- Limpa dados de workspace armazenados

### Arquivos Temporários
- Limpa `%TEMP%` completamente
- Remove arquivos e pastas com feedback visual

## 🔄 Melhorias da Versão Atual

- **Menu Persistente**: Não fecha após cada operação
- **Feedback Detalhado**: Mostra exatamente o que está sendo removido
- **Tratamento de Erros**: Melhor detecção e relatório de problemas
- **Interface Limpa**: Tela limpa a cada retorno ao menu
- **Compatibilidade**: Resolve problemas com PATH administrativo

## 📄 Licença

Este projeto é de domínio público. Use livremente.

---

**Versão**: 2.0 - Menu Interativo  
**Última Atualização**: Novembro 2025