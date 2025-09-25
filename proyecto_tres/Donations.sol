// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/*
* @title Contrato Donations
* @notice Es un contrato con fines educativos
* @author Damixn31
*/

contract Donations {
  // VARIABLES
  //@notice variable inmutable para almacenar la dirección que debe retirar las donaciones
  address immutable i_beneficiary;
  //@notice mapping para almacenar valor danado por el usuario
  mapping(address user => uint256 value) public s_donations;

  // EVENTOS
  //@notice evento emitido cuando se realiza una nueva donación
  event Donations_DonationsReceived(address donador, uint256 value);
  //@notice evento emitido cuando se realiza un retiro
  event Donations_DonationsRetirementCompleted(address receiver, uint256 value);

  // ERRORES
  //@notice Error emitido si una transacción falla
  error Donations_FailedTransaction(bytes erro);
  //@notice Error emitido cuando una dirección diferente a la del beneficiario intenta realizar un retiro
  error Donations_NoRemovalPermitted(address caller, address beneficiary);

  // FUNCIONES
  constructor(address _beneficiary) {
    i_beneficiary = _beneficiary;
  }

  //@notice Función para recibir ether directamente
  receive() external payable{}
  fallback() external{}

  /*
   * @notice función para recibir donaciones
   * @dev Esta función debe sumar el valor donado por cada dirección a lo largo del tiempo
   * @dev Esta función debe emitir un evento informando la donación
   */
  function donate() external payable {
    s_donations[msg.sender] = s_donations[msg.sender] += msg.value;
    emit Donations_DonationsReceived(msg.sender, msg.value);
  }

  /*
   * @notice Función para retirar el importe de las donaciones
   * @notice El importe del retiro debe ser el importe de la factura enviada
   * @dev Solo el beneficiario puede realizar el retiro
   * @param _id EI ID de la factura
   * @param _value el importe de la factura
   */ 
  function retreat(uint256 _value) external {
    if(msg.sender != i_beneficiary) revert Donations_NoRemovalPermitted(msg.sender, i_beneficiary);
    emit Donations_DonationsRetirementCompleted(msg.sender, _value);
    _transferEth(_value);
  }
  /*
   * @notice Función privada para realizar la transferencia de ether
   * @param _value El valor a transferir
   * @dev Necesita revertir si falla
   */
  function _transferEth(uint256 _value) private {
    (bool success, bytes memory erro) = msg.sender.call{value: _value}("");
    if(!success) revert Donations_FailedTransaction(erro);
  }
}
