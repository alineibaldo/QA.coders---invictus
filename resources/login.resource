*** Settings ***
Documentation        Pegar Token

Library        RequestsLibrary 
Library        String
Library        Collections

*** Keywords ***
Criar Sessao
    ${headers}    Create Dictionary    accept=application/json    Content-Type=application/json
    Create Session    alias=develop    url=https://api-suits.qacoders.dev.br/api/    headers=${headers}    verify=true

Realizar Login    
    ${body}    Create Dictionary    
    ...    mail=sysadmin@qacoders.com    
    ...    password=1234@Test
    
    #Log    ${body}
    Criar Sessao
    ${resposta}    POST On Session    alias=develop    url=/Login    json=${body}
    #Log To Console    ${resposta.json()}
    #Log To Console    ${resposta.json()["token"]}
    Status Should Be    200    ${resposta}