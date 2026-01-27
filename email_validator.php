<?php

/**
 * Valida si una cadena tiene un formato de correo electrónico válido
 * 
 * @param string $email El correo electrónico a validar
 * @return bool Retorna true si es válido, false en caso contrario
 */
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
$email1 = "usuario@ejemplo.com";
$email2 = "correo-invalido";

echo "Correo: " . $email1 . "\n";
echo "Válido: " . (validateEmail($email1) ? "Sí" : "No") . "\n\n";

echo "Correo: " . $email2 . "\n";
echo "Válido: " . (validateEmail($email2) ? "Sí" : "No") . "\n";

?>