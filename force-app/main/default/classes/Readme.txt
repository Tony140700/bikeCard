El servicio  permiten realizar operaciones CRUD sobre Case:

Crear un Case (POST)

Endpoint: /services/apexrest/case

Crea un nuevo registro de tipo Case a partir de un JSON enviado en la petición.

Valida que el usuario tenga permisos para crear registros (isCreateable).

Devuelve el registro creado y código de respuesta 201 Created

**************************************************************************************************

Consultar un Case por Id (GET)

Endpoint: /services/apexrest/case/{id}

Recupera la información de un Case específico.

Valida que el usuario tenga permisos de lectura (isAccessible).

Devuelve el registro encontrado con código 200 OK, o 404 Not Found si no existe.

**************************************************************************************************

Actualizar un Case (PATCH)

Endpoint: /services/apexrest/case/{id}

Actualiza los campos de un Case existente.

Se asigna el Id del registro a partir de la URL y se aplican los cambios enviados en el JSON.

Valida permisos de actualización a nivel de objeto y de campos (isUpdateable).

Devuelve el registro actualizado con código 200 OK, o 400 Bad Request si los datos son inválidos.

**************************************************************************************************

Eliminar un Case (DELETE)

Endpoint: /services/apexrest/case/{id}

Elimina un Case existente a partir de su Id.

Valida que el usuario tenga permisos de borrado (isDeletable).

Devuelve código 204 No Content si la eliminación es correcta, o 404 Not Found si el Case no existe.