<?php
// Exemple coherent amb schema.example.sql. NO és l'API desplegada.
// Només en laboratori aïllat, amb autenticació i autorització externes
// abans de permetre mutacions. Configurar secrets fora del document root.
declare(strict_types=1);
header('Content-Type: application/json; charset=utf-8');
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
function reply(int $status, array $data): void {
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_INVALID_UTF8_SUBSTITUTE);
    exit;
}
if ($_SERVER['REQUEST_METHOD'] !== 'POST') reply(405, ['error'=>'Mètode no permès']);
// REMOTE_USER ha de provenir d'una autenticació real del servidor,
// no d'una capçalera arbitrària del client. Requereix protecció CSRF.
if (empty($_SERVER['REMOTE_USER'])) reply(401, ['error'=>'Autenticació requerida']);
session_start();
$csrf = $_SERVER['HTTP_X_CSRF_TOKEN'] ?? '';
if (!is_string($_SESSION['csrf'] ?? null) || !hash_equals($_SESSION['csrf'], $csrf)) {
    reply(403, ['error'=>'Petició no autoritzada']);
}
try {
    $data = json_decode(file_get_contents('php://input'), true, 16, JSON_THROW_ON_ERROR);
    if (!is_array($data)) reply(400, ['error'=>'JSON incorrecte']);
    $secret = getenv('NCC_DB_PASSWORD');
    if ($secret === false || $secret === '') throw new RuntimeException('Missing secret');
    $db = new mysqli('192.168.10.20','bchecker_lab',$secret,'mvp_db_example');
    $db->set_charset('utf8mb4');
    $ip = $_SERVER['REMOTE_ADDR'] ?? null;
    $s = $db->prepare('SET @client_ip = ?');
    $s->bind_param('s',$ip);
    $s->execute();
    $s->close();
    if (($data['action'] ?? '') === 'add') {
        $id = $data['register_id'] ?? '';
        $name = $data['name'] ?? '';
        if (!is_string($id) || !is_string($name) || trim($id)==='' || trim($name)==='' || strlen($id)>64 || strlen($name)>255) {
            reply(400,['error'=>'Camps obligatoris o longitud incorrecta']);
        }
        $s=$db->prepare('INSERT INTO equipaments(register_id,name) VALUES (?,?)');
        $s->bind_param('ss',$id,$name);
    } elseif (($data['action'] ?? '') === 'delete') {
        $id=filter_var($data['id_intern'] ?? null,FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]);
        if ($id===false) reply(400,['error'=>'ID incorrecte']);
        $s=$db->prepare('DELETE FROM equipaments WHERE id_intern=?');
        $s->bind_param('i',$id);
    } else reply(400,['error'=>'Acció desconeguda']);
    $s->execute();
    $changed=$s->affected_rows;
    $s->close();
    if ($changed===0) reply(404,['error'=>'Registre no trobat']);
    $logs=$db->query('SELECT id_log,accio,register_id,nom_equipament,usuari_bd,ip_origen,data_registre FROM auditoria_equipaments ORDER BY id_log DESC LIMIT 8')->fetch_all(MYSQLI_ASSOC);
    reply(200,['status'=>'ok','logs'=>$logs]);
} catch (JsonException $e) {
    reply(400,['error'=>'JSON incorrecte']);
} catch (Throwable $e) {
    error_log('NCC API: '.$e->getMessage());
    reply(500,['error'=>'Error intern']);
}
