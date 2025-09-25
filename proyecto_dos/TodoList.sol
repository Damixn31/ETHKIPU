/// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

/**
 * @title TodoList
 * @notice Contrato para organizar tareas
 * @author Damixn31
 */

contract TodoList {
  /// @notice Estructura de datos para una tarea
  struct Task {
    uint256 id;
    string description;
    uint256 createdAt;
    bool completed;
  }

  /// @notice Contador de IDs de tareas
  uint256 private taskCounter;
  /// @notice Almacenamiento  de tareas por ID
  mapping(uint256 => Task) private tasks;
  /// @notice Array de IDs para poder listar todas las tareas
  uint256[] private taskIds;
  /// @notice Evento para que se agrege una tarea
  event TaskAdded(uint256 indexed id, string descripcion, uint256 creatededAt);
  /// @notice Evento cuando un tarea se marca  como completada
  event TaskCompleted(uint256 indexed id, string descripcion);
  /// @notice Evento cuando una tarea se elimina
  event TaskDeleted(uint256 indexed id, string descripcion);

    /**
     * @notice Crea una nueva tarea
     * @param _description Descripción de la tarea
     */
    function addTask(string memory _description) external {
    require(bytes(_description).length > 0, "Description cannot be empty");

    taskCounter++;
    uint256 newId = taskCounter;

    Task memory newTask = Task({
      id: newId,
      description: _description,
      createdAt: block.timestamp,
      completed: false
    });
    tasks[newId] = newTask;
    taskIds.push(newId);
    emit TaskAdded(newId, _description, block.timestamp);
  }

  /**
   * @notice Marcar una tarea como completada
   * @param _id ID de la tarea
   */
  function completeTask(uint256 _id) external {
    require(tasks[_id].id != 0, "Task does not exist");
    require(!tasks[_id].completed, "Task already completed");

    tasks[_id].completed = true;
    emit TaskCompleted(_id, tasks[_id].description);
  }

  /**
   * @notice Elimina la tarea
   * @param _id ID de la tarea 
   */
  function deleteTask(uint256 _id) external {
    require(tasks[_id].id != 0, "Task does not exist");
    string memory desc = tasks[_id].description;
    delete tasks[_id];
    // Eliminar ID del array de TaskIds
    for (uint256 i = 0; i < taskIds.length; i++) {
      if (taskIds[i] == _id) {
          taskIds[i] = taskIds[taskIds.length - 1];
          taskIds.pop();
          break;
      }
    }
    emit TaskDeleted(_id, desc);
  }
  /**
   * @notice Obtener la información de una tarea
   * @param _id ID de la tarea
   */
  function getTask(uint256 _id) external view returns (Task memory) {
    require(tasks[_id].id != 0, "Task does not exist");
    return tasks[_id];
  }

    /**
     * @notice Devuelve todas las tareas existentes
     * @return allTasks Array de tareas
     */
  function getAllTasks() external view returns (Task[] memory allTasks) {
    allTasks = new Task[] (taskIds.length);
    for (uint256 i = 0; i < taskIds.length; i++) {
      allTasks[i] = tasks[taskIds[i]];
    }
  }

}
