# Biblioteca System
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Sistema Web completo de gestão de bibliotecas desenvolvido em Ruby on Rails com autenticação e controle de acesso.

## Funcionalidades

- **Gestão de Livros:** Cadastro e consulta de livros
- **Controle de Exemplares:** Gerenciamento de cópias físicas
- **Sistema de Empréstimos:** Registro de retiradas e devoluções
- **Área Administrativa:** Visualização de usuários (apenas admin)
- **Autenticação:** Sistema de login seguro

## Instalação

**Clone o Repositório**
```bash
git clone https://github.com/seu-usuario/biblioteca-system.git
cd biblioteca-system
```
**Instale as dependências**
```bash
bundle install
```
**Configure o banco de dados**
```bash
rails db:create
rails db:migrate
```
**Execute a aplicação**
```bash
rails server
```
A aplicação estará disponível em: 
```bash
http://localhost:3000
```
**Primeiro Acesso ao Sistema**
```bash
# Crie o administrador com o email e a senha desejada
rails console
User.create!(email: 'admin@biblioteca.com', password: 'senha123', admin: true)
```

## Tecnologias Usadas

- **Ruby on Rails**
- **PostgreSQL**
- **Devise (Autenticação)**
- **Pundit (Autorização)**
- **Pico.css (Estilização)**

## Licença
Este projeto está licenciado sob os termos da licença MIT. Consulte o arquivo [LICENSE](LICENSE) para mais informações.



