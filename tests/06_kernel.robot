*** Settings ***
Documentation    Kernel related tests
Resource         ../resources/kas.resource
Resource         ../resources/ssh.resource
Resource         ../resources/versions.resource
# Development mode, which the development fragment enables, also enables debugging.
# That relaxes the hardening that the expected results are measured with, so disable it.
Suite Setup      Run Keywords
...    Add Common Build Configuration
...    AND    Add Common User Configuration
...    AND    Add Sulka Configuration    SULKA_ENABLE_DEBUGGING = "0"
...    AND    Reset Sulka Image    ${FULL_CONFIG}
...    AND    Build Sulka Image    ${FULL_CONFIG}
Suite Teardown    Reset Sulka Configuration

*** Test Cases ***
Check Kernel Hardening
    ${handle}=    Launch Image With QEMU    ${FULL_CONFIG}

    Open Default SSH Connection

    ${output}=    Write Sudo SSH    sudo kernel-hardening-checker -a    ${SULKA_SERVICEUSER_OLD_PASSWORD}
    ${expected}=    Get Expected Value    kernel_hardening
    Should Contain    ${output}    ${expected}

    [Teardown]    Stop QEMU    ${handle}
