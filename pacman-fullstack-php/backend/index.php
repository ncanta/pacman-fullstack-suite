<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Configuration
$dataDir = __DIR__ . '/../data';
$scoresFile = $dataDir . '/scores.csv';
$maxScores = 10;

// Ensure data directory exists
if (!is_dir($dataDir)) {
    mkdir($dataDir, 0755, true);
}

// Ensure scores file exists
if (!file_exists($scoresFile)) {
    file_put_contents($scoresFile, '');
}

// Parse request
$method = $_SERVER['REQUEST_METHOD'];
$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$path = preg_replace('/^\/[^\/]*\/backend/', '', $path); // Strip base path

// Health check endpoint
if ($path === '/api/health' && $method === 'GET') {
    echo json_encode(['status' => 'ok']);
    exit();
}

// Get scores endpoint
if ($path === '/api/scores' && $method === 'GET') {
    $scores = getScores($scoresFile);
    echo json_encode($scores);
    exit();
}

// Post score endpoint
if ($path === '/api/scores' && $method === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    
    if (!is_array($input)) {
        http_response_code(400);
        echo json_encode(['error' => 'Invalid JSON']);
        exit();
    }
    
    $name = isset($input['name']) ? trim($input['name']) : 'PLAYER';
    if (empty($name)) {
        $name = 'PLAYER';
    }
    if (strlen($name) > 20) {
        $name = substr($name, 0, 20);
    }
    
    $score = isset($input['score']) ? intval($input['score']) : 0;
    if ($score < 0) {
        http_response_code(400);
        echo json_encode(['error' => 'Invalid score']);
        exit();
    }
    
    addScore($scoresFile, $name, $score, $maxScores);
    http_response_code(201);
    echo json_encode(['saved' => true]);
    exit();
}

// Not found
http_response_code(404);
echo json_encode(['error' => 'Not found']);
exit();

/**
 * Get all scores from the CSV file
 */
function getScores($filePath) {
    $scores = [];
    
    if (!file_exists($filePath) || filesize($filePath) === 0) {
        return $scores;
    }
    
    $handle = fopen($filePath, 'r');
    if ($handle) {
        while (($line = fgets($handle)) !== false) {
            $line = trim($line);
            if (empty($line)) continue;
            
            $parts = explode('|', $line);
            if (count($parts) >= 3) {
                $scores[] = [
                    'name' => $parts[0],
                    'score' => intval($parts[1]),
                    'timestamp' => $parts[2]
                ];
            }
        }
        fclose($handle);
    }
    
    return $scores;
}

/**
 * Add a new score and keep only top scores
 */
function addScore($filePath, $name, $score, $maxScores) {
    $scores = getScores($filePath);
    
    // Add new score
    $timestamp = date('c'); // ISO 8601 format
    $scores[] = [
        'name' => $name,
        'score' => $score,
        'timestamp' => $timestamp
    ];
    
    // Sort by score descending
    usort($scores, function($a, $b) {
        return $b['score'] - $a['score'];
    });
    
    // Keep only top scores
    $scores = array_slice($scores, 0, $maxScores);
    
    // Write back to file
    $handle = fopen($filePath, 'w');
    if ($handle) {
        foreach ($scores as $entry) {
            $line = $entry['name'] . '|' . $entry['score'] . '|' . $entry['timestamp'] . "\n";
            fwrite($handle, $line);
        }
        fclose($handle);
    }
}
?>
