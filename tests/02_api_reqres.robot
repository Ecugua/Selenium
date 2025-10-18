*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE}    http://jsonplaceholder.typicode.com

*** Test Cases ***
List posts returns 200
    Create Session    api    ${BASE}
    ${r}=    GET On Session    api    url=/posts    expected_status=any
    Should Be Equal As Integers    ${r.status_code}    200
    ${items}=    Convert To List    ${r.json()}
    Should Be True    len(${items}) > 0

Create post returns 201
    Create Session    api    ${BASE}
    ${body}=    Create Dictionary    title=hello    body=from_robot    userId=1
    ${r}=    POST On Session    api    url=/posts    json=${body}    expected_status=any
    Log To Console    Status: ${r.status_code}
    Should Be Equal As Integers    ${r.status_code}    201
    Dictionary Should Contain Key    ${r.json()}    id
