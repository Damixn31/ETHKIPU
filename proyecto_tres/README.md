# Donations Smart Contract

## Descripción del Proyecto

**Donations** es un contrato inteligente desarrollado en Solidity con fines educativos. Permite recibir donaciones en Ether de cualquier usuario y que un beneficiario específico pueda retirarlas. Este proyecto está diseñado para practicar el manejo de:

- Recepción de Ether mediante `receive()` y `fallback()`.
- Mapeo de donaciones por dirección.
- Emisión de eventos para seguimiento de transacciones.
- Control de acceso mediante errores personalizados (`revert`) para proteger funciones críticas.

El contrato incluye funciones para:

- Donar Ether (`donate`).
- Retirar Ether solo por el beneficiario (`retreat`).

Se implementan buenas prácticas como el uso de variables inmutables, eventos para la trazabilidad de acciones y manejo de errores personalizados para mayor seguridad.

---

## Funcionalidades

1. **Donaciones**
   - Cada usuario puede enviar Ether al contrato mediante la función `donate()`.
   - Se registra la cantidad total donada por cada dirección.
   - Se emite un evento `Donations_DonationsReceived` al recibir cada donación.

2. **Retiros**
   - Solo el beneficiario definido al desplegar el contrato puede retirar fondos.
   - La función `retreat(uint256 _value)` permite retirar un monto específico.
   - Se emite un evento `Donations_DonationsRetirementCompleted` al completar un retiro.
   - La función privada `_transferEth` maneja la transferencia segura de Ether, revirtiendo si falla.

3. **Recepción directa de Ether**
   - El contrato puede recibir Ether directamente a través de las funciones `receive()` y `fallback()`.

---

## Tecnologías

- **Solidity** ^0.8.30
- Compatible con IDEs como **Remix**, **Hardhat** o **Foundry**
- Red de pruebas recomendada: Sepolia o Goerli

---

## Instrucciones para clonar y ejecutar

1. Clonar el repositorio:

```bash
git clone https://github.com/Damixn31/ETHKIPU.git
cd ETHKIPU/proyecto_tres
```
